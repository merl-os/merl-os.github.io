#!/usr/bin/env bash
# Takes the screenshots of the site: puts the packages of the sibling repositories on top of this system, in a
# throwaway Plasma session with a made-up account and computer, and uses the applications there.
# Nothing in it is real data of whoever runs it, and nothing inside reaches the real settings.
#
#   scripts/shots.sh <folder> [en-light|en-dark|es-light|es-dark…]     with ONLY=security, only those of Security
#
# It needs the packages of merlon-control-panel, merlon-theme, merlon-taskmanager and merlon-defender (scripts/dev.sh rpm,
# or scripts/dev-container.sh rpm), and merlon-mpv and the interface of Security built (SECURITY_UI=<checkout>, if it is
# not in merlon-defender). The films are trailers of the Blender Foundation (CC BY 3.0), downloaded the first time.
# Afterwards, scripts/images.sh <folder> puts the pictures in the site.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ "${1:-}" != "--inside" ]]; then
  OUT="$(mkdir -p "$1" && cd "$1" && pwd)"
  shift
  (($#)) || set -- en-light en-dark es-light es-dark
  SECURITY="${SECURITY:-${ROOT}/../merlon-defender}"
  SECURITY_UI="${SECURITY_UI:-${SECURITY}}"
  system="${ROOT}/build/system"
  rm -rf "${system}" && mkdir -p "${system}"/{usr/bin,usr/lib,etc}
  for package in "${ROOT}"/../merlon-{control-panel,theme,taskmanager}/build/rpm/RPMS/*/*.rpm "${SECURITY}"/target/rpm/aegis-*.rpm; do
    [[ "${package}" == *debug* ]] || rpm2cpio "${package}" | (cd "${system}" && cpio -idm --quiet && cat >/dev/null) # cpio stops before the end
  done
  cp "${SECURITY_UI}/ui/build/bin/aegis-ui" "${system}/usr/bin/"
  cp -r "${SECURITY_UI}/ui/build/locale/." "${system}/usr/share/locale/"
  films="${ROOT}/build/films"
  mkdir -p "${films}/shown"
  film() { [[ -s "${films}/$1" ]] || curl -sSfL -o "${films}/$1" "https://download.blender.org/$2"; }
  film sintel.mp4 durian/trailer/sintel_trailer-1080p.mp4
  film bunny.mov peach/trailer/trailer_1080p.mov
  # Without the titles of the beginning or the black bars. Nothing is encoded again.
  ffmpeg -v fatal -y -ss 22 -i "${films}/sintel.mp4" -map 0:v -map 0:a -c copy -bsf:v h264_metadata=crop_top=132:crop_bottom=136 "${films}/shown/Sintel (2010).mp4"
  ffmpeg -v fatal -y -i "${films}/bunny.mov" -map 0:v -map 0:a -c copy "${films}/shown/Big Buck Bunny (2008).mp4"
  # What this script uses inside. Copied, because each folder shared with the session would be one more disk in it.
  mkdir -p "${system}/usr/libexec/shots"
  cp -r "${BASH_SOURCE[0]}" "${ROOT}/scripts/fakenetwork.py" "${films}/shown" "${ROOT}"/../merlon-mpv/build/tools/{poke,dbus-daemon} "${system}/usr/libexec/shots/"
  # The player as it was last built, with its own libraries.
  mkdir -p "${system}/usr/libexec/mediaplayer/bin"
  cp "${ROOT}/../merlon-mpv/build/bin/mediaplayer" "${system}/usr/libexec/mediaplayer/bin/"
  cp -r "${ROOT}/../merlon-mpv/build/runtime" "${system}/usr/libexec/mediaplayer/"
  cp -r "${ROOT}/../merlon-mpv/build/locale" "${system}/usr/libexec/mediaplayer/"
  ln -sf ../libexec/mediaplayer/bin/mediaplayer "${system}/usr/bin/mediaplayer"
  # Security with everything turned on: it writes the files itself, as when it sets a computer up.
  protected="${system}/usr/libexec/shots/protected"
  cp -r "${ROOT}/scripts/protected" "${protected}"
  mkdir -p "${protected}"/{bin,root/{usr/lib,etc,run,var/home/demo}}
  cp /usr/lib/os-release "${protected}/root/usr/lib/"
  ln -s ../usr/lib/os-release "${protected}/root/etc/os-release"
  touch "${protected}/root/run/ostree-booted"
  for program in systemctl resolvectl chronyc busctl firewall-cmd pgrep mokutil getenforce flatpak rpm-ostree journalctl; do
    ln -s ../tool "${protected}/bin/${program}"
  done
  for id in 0 "${UID}"; do # the part of the system, and that of the account
    bwrap --ro-bind / / --dev /dev --proc /proc --tmpfs /tmp --bind "${protected}/root" /tmp/root --ro-bind "${SECURITY_CTL:-${system}/usr/bin/aegisctl}" /tmp/aegisctl \
      --tmpfs /run --tmpfs /var/home --dir /var/home/demo --unshare-all --uid "${id}" --gid "${id}" --die-with-parent \
      --clearenv --setenv PATH /usr/bin --setenv HOME /var/home/demo --setenv USER demo \
      /tmp/aegisctl bootstrap --container-mode --root /tmp/root --user demo >/dev/null
  done
  rm "${protected}/root/var/home/demo/.config/containers/systemd/"* # a program of whoever wrote Security
  mkdir -p "${protected}"/root/etc/{aegis/tetragon,audit/rules.d}
  rules() { # rules <kind>: those of the sensors, as Security writes them for the made-up account
    bwrap --ro-bind / / --dev /dev --proc /proc --tmpfs /tmp --ro-bind "${SECURITY_CTL:-${system}/usr/bin/aegisctl}" /tmp/aegisctl \
      --tmpfs /run --tmpfs /var/home --dir /var/home/demo --unshare-all --die-with-parent \
      --clearenv --setenv PATH /usr/bin --setenv HOME /var/home/demo --setenv USER demo /tmp/aegisctl edr "render-$1"
  }
  rules tetragon >"${protected}/root/etc/aegis/tetragon/aegis-vault-edr.yaml"
  rules auditd >"${protected}/root/etc/audit/rules.d/99-aegis-edr.rules"
  for folder in "${protected}"/root/etc/*/; do mkdir -p "${system}/etc/$(basename "${folder}")"; done
  echo merlos >"${system}/etc/hostname"
  # The account and the name that are seen. The rest of the list of accounts stays.
  sed -E "s|^[^:]+:x:${UID}:([0-9]+):[^:]*:[^:]*:|demo:x:${UID}:\1:Demo:/var/home/demo:|" /etc/passwd >"${system}/etc/passwd"
  sed -E 's|^NAME=.*|NAME="MerlOS"|; s|^PRETTY_NAME=.*|PRETTY_NAME="MerlOS 45"|; s|^VERSION=.*|VERSION="45"|' /usr/lib/os-release >"${system}/usr/lib/os-release"
  gpu=()
  for device in /dev/dri /dev/nvidia*; do
    [[ -e "${device}" ]] && gpu+=(--dev-bind "${device}" "${device}")
  done
  # The rules, lists and keys of this computer.
  private=()
  for folder in /run/aegis-edr /etc/{opensnitchd,blocky,wireguard,aegis,kernel,NetworkManager} /var/log /var/lib/{AccountsService,flatpak,blocky,aegis} /sys/devices/virtual/dmi; do
    [[ -d "${folder}" ]] && private+=(--tmpfs "${folder}")
  done
  session() { # session <language>-<theme>
    mkdir -p "${OUT}/$1"
    local language=en_US.UTF-8
    [[ "$1" == es-* ]] && language=es_ES.UTF-8
    timeout 150 bwrap --ro-bind / / \
      --overlay-src /etc --overlay-src "${system}/etc" --ro-overlay /etc \
      --overlay-src /usr --overlay-src "${system}/usr" --ro-overlay /usr \
      --dev /dev "${gpu[@]}" --proc /proc --tmpfs /tmp --tmpfs /run/user --dir "/run/user/${UID}" --tmpfs /run/dbus \
      --tmpfs /var/home --dir /var/home/demo "${private[@]}" \
      --unshare-pid --unshare-net --unshare-ipc --unshare-uts --hostname merlos --die-with-parent --new-session \
      --clearenv --setenv PATH /usr/bin --setenv LANG "${language}" --setenv USER demo --setenv HOME /var/home/demo \
      --setenv XDG_RUNTIME_DIR "/run/user/${UID}" --setenv XDG_CONFIG_DIRS /etc/xdg:/usr/share/kde-settings/kde-profile/default/xdg \
      /usr/libexec/shots/shots.sh --inside "${1#*-}" "${ONLY:-all}" 3>"${OUT}/$1/all.tar" >"${OUT}/$1/session.log" 2>&1 || echo "FAIL: $1 (${OUT}/$1/session.log)"
    tar -xf "${OUT}/$1/all.tar" -C "${OUT}/$1" && rm "${OUT}/$1/all.tar"
  }
  # Two at once: with this many programs in each one, four make the graphics driver fail.
  for name in "$@"; do
    while (($(jobs -rp | wc -l) >= 2)); do wait -n || true; done
    session "${name}" &
  done
  wait
  exit 0
fi

theme="$2" only="$3"
ulimit -c 0
export KDE_DEBUG=1
chmod 700 "${XDG_RUNTIME_DIR}"
mkdir -p /tmp/out && cd /tmp/out
mkdir -p "${HOME}"/{.config,Documents,Pictures,Music,Downloads,Desktop,Videos}
tools=/usr/libexec/shots
ln -s "${tools}"/shown/* "${HOME}/Videos/"
printf 'XDG_%s_DIR="$HOME/%s"\n' DESKTOP Desktop DOCUMENTS Documents PICTURES Pictures MUSIC Music DOWNLOAD Downloads VIDEOS Videos >"${HOME}/.config/user-dirs.dirs"
printf '[General]\nLastSeenVersion=99.0.0\n' >"${HOME}/.config/plasma-welcomerc"
export XDG_CURRENT_DESKTOP=KDE XDG_SESSION_TYPE=wayland KDE_FULL_SESSION=true KDE_SESSION_VERSION=6 QT_FORCE_STDERR_LOGGING=1
DBUS_SESSION_BUS_ADDRESS="$(QT_QPA_PLATFORM=offscreen "${tools}/dbus-daemon" --session --fork --print-address --address="unix:path=${XDG_RUNTIME_DIR}/bus")"
DBUS_SYSTEM_BUS_ADDRESS="$("${tools}/dbus-daemon" --session --fork --print-address --address=unix:path=/tmp/system-bus)"
export DBUS_SESSION_BUS_ADDRESS DBUS_SYSTEM_BUS_ADDRESS
python3 -I "${tools}/fakenetwork.py" >/tmp/out/network.log 2>&1 &

# startplasma leaves the environment and the values of the global theme, as when you really sign in; instead of
# KWin it finds something that only writes down the environment.
mkdir -p /tmp/fake-bin
printf '#!/bin/sh\nenv | grep -E "^(XDG_CONFIG_DIRS|QSG_)" >/tmp/session-env\nexit 1\n' >/tmp/fake-bin/kwin_wayland_wrapper
chmod +x /tmp/fake-bin/kwin_wayland_wrapper
kwriteconfig6 --file kdeglobals --group KDE --key LookAndFeelPackage "org.aerro.${theme}"
env -u KDE_FULL_SESSION PATH="/tmp/fake-bin:${PATH}" timeout 5 startplasma-wayland >/tmp/startplasma.log 2>&1 || true
while IFS= read -r line; do export "${line?}"; done < <(cat /tmp/session-env || cat /tmp/startplasma.log >&2)

export WAYLAND_DISPLAY=wayland-demo QT_QPA_PLATFORM=wayland
env -u WAYLAND_DISPLAY -u QT_QPA_PLATFORM KWIN_SCREENSHOT_NO_PERMISSION_CHECKS=1 KWIN_WAYLAND_NO_PERMISSION_CHECKS=1 \
  kwin_wayland --virtual --width 2880 --height 1620 --no-lockscreen --socket "${WAYLAND_DISPLAY}" >/tmp/out/kwin.log 2>&1 &
wait_for() { for _ in {1..80}; do "$@" >/dev/null 2>&1 && return; sleep 0.1; done; return 1; }
wait_for test -S "${XDG_RUNTIME_DIR}/${WAYLAND_DISPLAY}"
gdbus call --session --dest org.freedesktop.DBus --object-path /org/freedesktop/DBus --method org.freedesktop.DBus.UpdateActivationEnvironment \
  "{'WAYLAND_DISPLAY': '${WAYLAND_DISPLAY}', 'QT_QPA_PLATFORM': 'wayland'}" >/dev/null
KSCREEN_BACKEND_INPROCESS=1 kscreen-doctor output.1.scale.1.5 >/dev/null 2>&1
export LIBGL_ALWAYS_SOFTWARE=1 # for the interfaces; KWin and the player use the graphics card
kbuildsycoca6 >/dev/null 2>&1 || true

poke="${tools}/poke"
screen() { timeout 12 spectacle -b -n -f -o "/tmp/out/$1.png" 2>/dev/null; }
window() { timeout 12 spectacle -b -n -a -S -o "/tmp/out/$1.png" 2>/dev/null; } # the active one, without its shadow
script() { gdbus call --session --dest org.kde.plasmashell --object-path /PlasmaShell --method org.kde.PlasmaShell.evaluateScript "$1"; }
start_menu() { gdbus call --session --dest org.kde.plasmashell --object-path /PlasmaShell --method org.kde.PlasmaShell.activateLauncherMenu >/dev/null; }
app() { # app <name of the picture> <seconds> <command…>
  "${@:3}" >>/tmp/out/apps.log 2>&1 &
  local pid=$!
  sleep "$2"
  window "$1"
  kill "${pid}" && wait "${pid}" || true
}

security() {
  python3 -I "${tools}/protected/blocky.py" &
  local page blocky=$!
  app security-home 5 "${tools}/protected/run" aegis-ui
  for page in edr vaults; do app "security-${page}" 4 "${tools}/protected/run" aegis-ui --page "${page}"; done
  kill "${blocky}" && wait "${blocky}" || true
}
finish() { tar -cf - -C /tmp/out . >&3; }
if [[ "${only}" == security ]]; then
  security
  finish
  exit
fi

/usr/libexec/kactivitymanagerd >/dev/null 2>&1 &
plasmashell --no-respawn >/tmp/out/plasmashell.log 2>&1 &
wait_for script 'print(panels().length)'
for program in "dolphin ${HOME}" kwrite plasma-systemmonitor konsole kfind khelpcenter kcharselect mediaplayer; do ${program} >/dev/null 2>&1 & done
sleep 4
taskmanager processes >>/tmp/out/apps.log 2>&1 & # stays open until the end, so that its graphs have something to tell
sleep 6
window tasks-processes
killall mediaplayer

app settings-home 4 plasmacenter
app settings-themes 4 plasmacenter kcm_lookandfeel
app settings-taskbar 3 plasmacenter taskbar
security

play() { # always from the same place: it would go on where it was left
  rm -rf "${HOME}"/.{config,cache,local/share,local/state}/mediaplayer
  env -u LIBGL_ALWAYS_SOFTWARE mediaplayer -o ao=null -o start=10.2 "${HOME}/Videos/Sintel (2010).mp4" >>/tmp/out/apps.log 2>&1 &
  sleep 3
  "${poke}" key space wait 300
}
play
"${poke}" key ctrl+4 wait 1500
window player-fidelity
"${poke}" key ctrl+4 wait 500 key ctrl+k wait 1000
window player-palette
killall mediaplayer
sleep 1.5
app player-home 4 mediaplayer

# Alone, it gets the keyboard back.
killall dolphin kwrite plasma-systemmonitor konsole kfind khelpcenter kcharselect || true
for page in memory cpu; do
  taskmanager "performance/${page}" >>/tmp/out/apps.log 2>&1
  sleep 3
  window "tasks-${page}"
done

plasmacenter >/dev/null 2>&1 &
sleep 3
play
cat >/tmp/place.js <<'JS'
const places = {plasmacenter: [90, 60, 1080, 760], taskmanager: [1110, 40, 740, 560], mediaplayer: [830, 500, 1010, 427]};
for (const w of workspace.stackingOrder) {
    const place = places[w.resourceClass.replace(/^.*[.]/, "")];
    if (place) {
        w.frameGeometry = {x: place[0], y: place[1], width: place[2], height: place[3]};
    }
}
JS
for time in first second; do # the player answers the first one with the size of the film
  gdbus call --session --dest org.kde.KWin --object-path /Scripting --method org.kde.kwin.Scripting.loadScript /tmp/place.js "${time}" >/dev/null
  gdbus call --session --dest org.kde.KWin --object-path /Scripting --method org.kde.kwin.Scripting.start >/dev/null
  sleep 1.5
done
screen desktop
killall mediaplayer plasmacenter taskmanager || true
sleep 1
start_menu
sleep 2
screen start
finish
