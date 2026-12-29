#!/usr/bin/env bash
# Takes the screenshots of the site: puts the packages of the sibling repositories on top of this system, in a
# throwaway Plasma session with a made-up account and computer, and uses the applications there.
# Nothing in it is real data of whoever runs it, and nothing inside reaches the real settings.
#
#   scripts/shots.sh <folder> [en-light|en-dark|es-light|es-dark…]
#
# ONLY="settings tasks" takes only those of these parts: desktop, settings, store, terminal, setup, files, tasks, player and security.
#
# It needs the packages of merlon-control-panel, merlon-theme, merlon-taskmanager and merlon-defender (scripts/dev.sh rpm,
# or scripts/dev-container.sh rpm), and merlon-mpv and the interface of Security built (SECURITY_UI=<checkout>, if it is
# not in merlon-defender). The films are trailers of the Blender Foundation (CC BY 3.0), downloaded the first time.
# PACKAGES=<folder> takes the packages from there, as when somebody is building them again.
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
  packages=("${ROOT}"/../merlon-{control-panel,theme,taskmanager}/build/rpm/RPMS/*/*.rpm "${SECURITY}"/target/rpm/aegis-*.rpm)
  [[ -z "${PACKAGES:-}" ]] || packages=("${PACKAGES}"/*.rpm)
  for package in "${packages[@]}"; do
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
  cp -r "${BASH_SOURCE[0]}" "${ROOT}"/scripts/fake{network,sharing,tray}.py "${ROOT}"/../merlon-control-panel/distro/tools/{fakedevices.py,fakesound.sh} "${films}/shown" "${ROOT}"/../merlon-mpv/build/tools/{poke,dbus-daemon} "${system}/usr/libexec/shots/"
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
  mkdir -p "${protected}"/root/etc/{aegis/tetragon,audit/rules.d,opensnitchd/rules}
  touch "${protected}"/root/etc/opensnitchd/rules/{allow-always-{firefox,kmail,kdeconnectd,appstore,chronyd},deny-always-curl}.json # what is in them, in firewall.py
  mkdir -p "${system}/usr/bin"
  for program in opensnitchd wgcf; do ln -sf true "${system}/usr/bin/${program}"; done # the assistant only asks about what is installed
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
  private+=(--tmpfs /etc/xdg/autostart)
  for file in /etc/xdg/autostart/{org.kde.kdeconnect.daemon,org.kde.discover.notifier}.desktop; do
    [[ -e "${file}" ]] && private+=(--ro-bind "${file}" "${file}")
  done
  session() { # session <language>-<theme>
    mkdir -p "${OUT}/$1"
    local language=en_US.UTF-8
    [[ "$1" == es-* ]] && language=es_ES.UTF-8
    timeout 300 bwrap --ro-bind / / \
      --overlay-src /etc --overlay-src "${system}/etc" --ro-overlay /etc \
      --overlay-src /usr --overlay-src "${system}/usr" --ro-overlay /usr \
      --dev /dev "${gpu[@]}" --proc /proc --tmpfs /tmp --tmpfs /run/user --dir "/run/user/${UID}" --tmpfs /run/dbus \
      --tmpfs /var/home --dir /var/home/demo "${private[@]}" \
      --unshare-pid --unshare-net --unshare-ipc --unshare-uts --hostname merlos --die-with-parent --new-session \
      --clearenv --setenv PATH /usr/bin --setenv PLASMACENTER_SANDBOX 1 --setenv LANG "${language}" --setenv USER demo --setenv HOME /var/home/demo \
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
# Two lines of the film, by the Blender Foundation (CC BY 3.0), to see the subtitles.
subtitle() { printf '1\n00:00:05,000 --> 00:00:25,000\n%s\n' "$2" >"${HOME}/Videos/Sintel (2010).$1.srt"; }
subtitle en "This blade has a dark past."
subtitle es "Esta espada tiene un oscuro pasado."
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

es() { [[ "${LANG}" == es* ]] && echo "$1" || echo "$2"; } # es <in Spanish> <in English>
part() { [[ "${only}" == all || " ${only} " == *" $1 "* ]]; }
finish() { tar -cf - -C /tmp/out . >&3; }
# For what does not fit in a window. The screen has 1920 × 1080 points, and one and a half pixels in each.
piece() { # piece <name> <width> <height> <from the left> <from the top>: of the screen
  screen whole
  magick /tmp/out/whole.png -crop "$(($2 * 3 / 2))x$(($3 * 3 / 2))+$(($4 * 3 / 2))+$(($5 * 3 / 2))" +repage "/tmp/out/$1.png"
  rm /tmp/out/whole.png
}

place() { # place <class> <x> <y> <width> <height>…: puts each window in its place
  {
    echo 'const places = {'
    while (($#)); do echo "\"$1\": [$2, $3, $4, $5],"; shift 5; done
    cat <<'JS'
};
for (const w of workspace.stackingOrder) {
    const place = places[w.resourceClass.replace(/^.*[.]/, "")];
    if (place) {
        w.noBorder = w.noBorder || w.resourceClass.includes("merlos"); // it has none in the first boot
        w.frameGeometry = {x: place[0], y: place[1], width: place[2], height: place[3]};
    }
}
JS
  } >/tmp/place.js
  for _ in first second; do # the player answers the first one with the size of the film
    gdbus call --session --dest org.kde.KWin --object-path /Scripting --method org.kde.kwin.Scripting.loadScript /tmp/place.js "place$((++placed))" >/dev/null
    gdbus call --session --dest org.kde.KWin --object-path /Scripting --method org.kde.kwin.Scripting.start >/dev/null
    sleep 1.5
  done
}
placed=0

firewall() { # what the firewall has done, and its rules, as the watcher of Security leaves them
  python3 -I "${tools}/protected/firewall.py" &
  wait_for test -e "${XDG_RUNTIME_DIR}/aegis/firewall.json"
}
security() {
  python3 -I "${tools}/protected/blocky.py" &
  local page blocky=$!
  firewall
  app security-home 5 "${tools}/protected/run" aegis-ui
  for page in edr vaults vpn; do app "security-${page}" 4 "${tools}/protected/run" aegis-ui --page "${page}"; done
  app security-firewall 4 "${tools}/protected/run" aegis-ui --page opensnitch/connections
  app security-rules 4 "${tools}/protected/run" aegis-ui --page opensnitch/rules
  kill "${blocky}" && wait "${blocky}" || true
}
if part security; then security; fi
if [[ "${only}" == security ]]; then
  finish
  exit
fi

if part desktop; then
  python3 -I "${tools}/fakedevices.py" >/tmp/out/devices.log 2>&1 &
  "${tools}/fakesound.sh" >/tmp/out/sound.log 2>&1 &
  wait_for grep -q ready /tmp/out/sound.log || true
  pactl set-sink-volume speakers 45%
fi
/usr/libexec/kactivitymanagerd >/dev/null 2>&1 &
# The clipboard asks systemd whether somebody is going to clear it.
mkdir -p /tmp/watched && ln -sf "${tools}/protected/tool" /tmp/watched/systemctl
PATH="/tmp/watched:${PATH}" plasmashell --no-respawn >/tmp/out/plasmashell.log 2>&1 &
wait_for script 'print(panels().length)'

if part settings; then
  app settings-home 4 plasmacenter
  app settings-themes 4 plasmacenter kcm_lookandfeel
  app settings-taskbar 3 plasmacenter taskbar
  app settings-sections 3 plasmacenter personalization
  app settings-display 4 plasmacenter kcm_kscreen
  plasmacenter >>/tmp/out/apps.log 2>&1 &
  sleep 3
  place plasmacenter 90 60 1080 760
  "${poke}" move 230 214 click wait 500 type "$(es raton mouse)" wait 1200
  window settings-search
  kill $! && wait $! || true
fi

if part store; then
  # The real catalogues: it needs the network.
  if ! flatpak info --user org.mozilla.firefox >/dev/null 2>&1; then # an application, to see what it can reach
    flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo &&
      flatpak install --user -y --noninteractive flathub org.mozilla.firefox >>/tmp/out/apps.log 2>&1 || true
  fi
  appstore >>/tmp/out/apps.log 2>&1 &
  sleep "${STORE_WAIT:-45}"
  place appstore 120 40 1240 860
  "${poke}" move 281 400 click wait 800 move 347 400 click wait 1500 move 1500 1000 wait 300 # the fifth recommended one: after the first dot, which is wide, it is always there
  window store-home
  "${poke}" move 1500 1000 wait 200
  for page in app/org.kde.krita permissions/org.mozilla.firefox; do
    appstore "${page}" >>/tmp/out/apps.log 2>&1
    sleep 9
    window "store-${page%/*}"
  done
  killall appstore || true
  sleep 1
fi

terminal() { # terminal: with three tabs, the last one with something to see
  local project="${HOME}/$(es proyectos projects)/$(es receta recipe)"
  if [[ ! -d "${project}" ]]; then
    mkdir -p "${project}"/{src,docs}
    (
      cd "${project}"
      git init -q -b main . && git config user.name Demo && git config user.email demo@example.com
      echo "# $(es "Pan de pueblo" "Country bread")" >README.md
      printf '#!/bin/sh\necho 1\n' >run.sh && chmod +x run.sh
      git add . && git commit -qm "$(es "Primera versión" "First version")"
      echo "- 500 g" >>README.md && echo x >"$(es notas notes).txt" && git add README.md
    )
    printf 'PS1="\\[\\e[1;32m\\]demo@merlos\\[\\e[0m\\]:\\[\\e[1;34m\\]\\w\\[\\e[0m\\]\\$ "\nalias ls="ls --color=auto" ll="ls -l"\n' >"${HOME}/.bashrc"
  fi
  SHELL=/bin/bash merlonterminal --workdir "${HOME}/Downloads" >>/tmp/out/apps.log 2>&1 &
  sleep 3
  "${poke}" key ctrl+shift+t wait 900 type cd wait 200 key enter wait 300 key ctrl+shift+t wait 900
  "${poke}" type cd wait 200 key enter wait 300 type "cd $(es proyectos projects)" wait 200 key enter wait 300 type "cd $(es receta recipe)" wait 200 key enter wait 300 type clear wait 100 key enter wait 300
  "${poke}" type ll wait 200 key enter wait 500 type "git status" wait 200 key enter wait 700
}
if part terminal; then
  terminal
  place merlonterminal 200 120 1000 620
  window terminal-tabs
  "${poke}" key alt+shift+equal wait 900 type "git log" wait 200 key enter wait 700 key alt+shift+minus wait 900 type "ls" wait 200 key enter wait 700
  window terminal-panes
  killall merlonterminal || true
  sleep 1
fi

if part setup; then
  # In a window as big as the screen it is seen, as in the first boot. Nothing is changed.
  for page in language avatar look protection; do
    /usr/libexec/merlos-setup --windowed --page "${page}" >>/tmp/out/apps.log 2>&1 &
    sleep 3
    place merlos-setup 0 0 1440 810
    window "setup-${page}"
    kill $! && wait $! || true
  done
fi

if part files; then
  # The file manager, and the window that shares a folder.
  mkdir -p "${HOME}"/Documents/{"$(es Facturas Invoices)","$(es Viajes Trips)","$(es Trabajo Work)","$(es Recetas Recipes)"} "${HOME}/Pictures/$(es Vacaciones Holidays)"
  for name in "$(es Informe Report)" "$(es Presupuesto Budget)" "$(es Notas Notes)" "$(es "Lista de la compra" "Shopping list")"; do echo "${name}" >"${HOME}/Documents/${name}.txt"; done
  cp -r /etc/skel/.local "${HOME}/" 2>/dev/null || true
  dolphin "${HOME}/Documents" >/dev/null 2>&1 &
  sleep 4
  place dolphin 200 120 1080 640
  window files
  killall dolphin || true
  python3 -I "${tools}/fakesharing.py" "$(es Vacaciones Holidays)" "$(es familia family)" "$(es Casa Home)" >/tmp/out/sharing.log 2>&1 &
  wait_for grep -q ready /tmp/out/sharing.log
  app files-share 4 plasmacenter-sharing "${HOME}/Pictures/$(es Vacaciones Holidays)"
fi

if part tasks; then
  # What opens when you sign in, and what it costs, as Security measures it.
  mkdir -p "${HOME}/.config/autostart" "${HOME}/.local/state/aegis"
  for program in org.kde.konsole org.kde.discover org.kde.kwrite org.kde.dolphin mediaplayer; do
    cp "/usr/share/applications/${program}.desktop" "${HOME}/.config/autostart/" 2>/dev/null || true
  done
  cat >"${HOME}/.local/state/aegis/startup.json" <<JSON
{"version": 1, "apps": {
  "org.kde.kdeconnect.daemon": {"measured": $(date +%s), "cpu_ms": 350, "disk_bytes": 800000, "ready_ms": 700},
  "org.kde.discover.notifier": {"measured": $(date +%s), "cpu_ms": 260, "disk_bytes": 200000, "ready_ms": 500},
  "org.kde.konsole": {"measured": $(date +%s), "cpu_ms": 420, "disk_bytes": 900000, "ready_ms": 900},
  "org.kde.discover": {"measured": $(date +%s), "cpu_ms": 3900, "disk_bytes": 61000000, "ready_ms": 6200},
  "org.kde.kwrite": {"measured": $(date +%s), "cpu_ms": 210, "disk_bytes": 120000, "ready_ms": 600},
  "org.kde.dolphin": {"measured": $(date +%s), "cpu_ms": 640, "disk_bytes": 1700000, "ready_ms": 1100}}}
JSON
fi
if part tasks; then
  for program in "dolphin ${HOME}" kwrite plasma-systemmonitor konsole kfind khelpcenter kcharselect mediaplayer; do ${program} >/dev/null 2>&1 & done
  sleep 4
  taskmanager processes >>/tmp/out/apps.log 2>&1 & # stays open until the end, so that its graphs have something to tell
  sleep 6
  window tasks-processes
  killall mediaplayer || true
  for page in startup details; do
    taskmanager "${page}" >>/tmp/out/apps.log 2>&1
    sleep 2.5
    window "tasks-${page}"
  done
fi

play() { # always from the same place: it would go on where it was left
  rm -rf "${HOME}"/.{config,cache,local/share,local/state}/mediaplayer
  env -u LIBGL_ALWAYS_SOFTWARE mediaplayer -o ao=null -o start=10.2 "${HOME}/Videos/Sintel (2010).mp4" >>/tmp/out/apps.log 2>&1 &
  sleep 3
  "${poke}" key space wait 300
}
if part player; then
  play
  "${poke}" key ctrl+4 wait 1500
  window player-fidelity
  "${poke}" key ctrl+4 wait 500 key ctrl+k wait 1000
  window player-palette
  "${poke}" key esc wait 400 key ctrl+6 wait 1200
  window player-subtitles
  "${poke}" key ctrl+6 wait 400 key ctrl+j wait 1200
  window player-figures
  killall mediaplayer
  sleep 1.5
  app player-home 4 mediaplayer
fi

if part tasks; then
  # Alone, it gets the keyboard back.
  killall dolphin kwrite plasma-systemmonitor konsole kfind khelpcenter kcharselect || true
  for page in memory cpu; do
    taskmanager "performance/${page}" >>/tmp/out/apps.log 2>&1
    sleep 3
    window "tasks-${page}"
  done
fi
if ! part desktop; then
  finish
  exit
fi

plasmacenter >/dev/null 2>&1 &
sleep 3
appstore app/org.kde.krita >/dev/null 2>&1 &
sleep 14
terminal
place plasmacenter 60 40 1080 760 appstore 790 90 1070 740 merlonterminal 420 470 900 500
screen desktop
# The window of an application over its button in the taskbar.
place plasmacenter 90 20 1000 680 appstore 760 20 1070 680 merlonterminal 700 200 900 500
"${poke}" move 960 1054 wait 300 move 1010 1054 wait 1800
piece desktop-taskbar 800 330 560 750
"${poke}" wait 300 move 960 320 wait 200 move 960 300 wait 500
killall merlonterminal plasmacenter appstore || true
sleep 1

start_menu
sleep 2
screen start
"${poke}" type "$(es pant disp)" wait 2000
piece desktop-search 800 900 470 180
start_menu
sleep 1

# The three pieces next to the clock. Only what has a shortcut can be opened from here.
widget() { script "print(panels()[0].widgets().find(w => w.type === 'org.plasmacenter.$1').id)" | grep -oE '[0-9]+'; }
press() { gdbus call --session --dest org.kde.kglobalaccel --object-path /component/plasmashell --method org.kde.kglobalaccel.Component.invokeShortcut "activate widget $(widget "$1")" >/dev/null; }
key=6
for piece in quicksettings tray clipboard; do script "panels()[0].widgets().find(w => w.type === 'org.plasmacenter.${piece}').globalShortcut = 'Meta+F$((++key))';" >/dev/null; done
tray() { python3 -I "${tools}/faketray.py" "$@" >>/tmp/out/apps.log 2>&1 & }
tray "$(es Mensajería Messaging)" disc
tray "$(es "Archivos en la nube" "Cloud files")" cloud
tray "$(es "Uso de la red" "Network use")" bars
tray "$(es Música Music)" note
sleep 2.5
press tray
sleep 1.5
piece desktop-tray 560 340 1360 740
press tray
sleep 0.7
press quicksettings
sleep 2
piece desktop-quick 560 460 1360 620
press quicksettings
sleep 0.7
printf '%s' "$(es "Reunión el jueves a las 10:30 en la sala grande. Llevar el portátil y las cifras del trimestre." "Meeting on Thursday at 10:30 in the big room. Bring the laptop and the figures of the quarter.")" | wl-copy
sleep 1
press clipboard
sleep 1.5
piece desktop-clipboard 560 460 1360 620
press clipboard
sleep 0.7
notify() { notify-send -h string:desktop-entry:"$1" -a "$2" -i "$3" "${@:4}"; }
notify org.kde.dolphin Dolphin folder "$(es "Copia terminada" "Copy finished")" "$(es "128 archivos copiados en Documentos." "128 files have been copied to Documents.")"
notify appstore "$(es Tienda Store)" system-software-update "$(es "Hay 3 actualizaciones" "There are 3 updates")" "$(es "Puedes instalarlas desde la Tienda." "You can install them from the Store.")" -A "a=$(es Ver See)" -A "b=$(es "Más tarde" Later)" >/dev/null &
sleep 1.5
press notifications
sleep 2
piece desktop-notifications 560 840 1360 240
press notifications
sleep 0.7

# The same controls in applications of KDE.
mkdir -p "${HOME}"/Documents/{"$(es Facturas Invoices)","$(es Viajes Trips)"}
for name in "$(es Informe Report)" "$(es Presupuesto Budget)" "$(es Notas Notes)"; do echo "${name}" >"${HOME}/Documents/${name}.txt"; done
printf '%s\n\n' "$(es "Lista para el viaje" "List for the trip")" "$(es "- Billetes y reserva del hotel" "- Tickets and hotel booking")" "$(es "- Cargador y auriculares" "- Charger and headphones")" "$(es "- Copia de las fotos" "- A copy of the photos")" >"${HOME}/Documents/$(es Notas Notes).txt"
"${poke}" wait 300 move 960 40 wait 200 move 960 20 wait 300
dolphin "${HOME}/Documents" >/dev/null 2>&1 &
sleep 2.5
kwrite "${HOME}/Documents/$(es Notas Notes).txt" >/dev/null 2>&1 &
sleep 4
place dolphin 140 90 1080 680 kwrite 940 380 820 540
screen desktop-windows
killall dolphin kwrite || true
sleep 0.5
gdbus call --session --dest org.kde.LogoutPrompt --object-path /LogoutPrompt --method org.kde.LogoutPrompt.promptAll >/dev/null || true
sleep 2.5
screen desktop-logout
finish
