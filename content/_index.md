+++
title = "MerlOS"
[extra]
description = "A secure, immutable and familiar Linux distribution, made with a lot of AI and in plain sight."
locale = "en_US"
other_lang = "Español"
other_path = "/es/"
nav = [["#vision", "The idea"], ["#protection", "Security"], ["#apps", "Apps"], ["#updates", "Updates"], ["#status", "Status"]]

headline = "The way the Linux desktop should be"
lead = "Secure on the inside, familiar on the outside. MerlOS is an immutable system with the look of Windows 11 and your apps under lock and key. Free software, and vibe coded."
cta = "See it on GitHub"
cta2 = "What is still missing"
warning = "It is at an early stage: there is no installer yet, and it is not ready for a computer you depend on."
hero_alt = "The MerlOS desktop with Settings, Task Manager and Media Player open"

vision_title = "A clear idea of how it should be"
vision_text = "Linux has the best security pieces there are, but they usually come loose, for people who know how to put them together. MerlOS joins them in a desktop that anyone recognises."
vision_points = [
  ["shield_lock", "Secure", "Several layers of protection, and a single app that tells you which ones are on and what is missing."],
  ["taskbar", "Familiar", "Start, the taskbar and Settings are where you have always seen them."],
  ["cube", "Hard to break", "The system is not modified: it is replaced whole. If an update goes wrong, you go back to the previous one."],
]

protection_title = "Security, in layers"
protection_text = "If one fails, the next one is still there. Some come switched on and others are up to you."
protection_groups = [
  { name = "From the first start", layers = [
    ["cube", "Immutable system", "The files of the system are read-only while you use it."],
    ["checkmark", "Signed images", "Your computer only accepts updates signed by MerlOS."],
    ["window_shield", "Firewall and SELinux", "What comes from outside is filtered, and each service stays in its place."],
    ["laptop", "Hardened kernel", "It closes doors that a desktop does not need and that attacks often use."],
    ["pulse", "EDR on watch", "It looks out live for stolen passwords, hidden programs and those that sneak into the startup."],
  ] },
  { name = "Whenever you want", layers = [
    ["lock_closed", "Encrypted vaults", "The data of each app, encrypted in its own vault. It locks itself when you stop using it."],
    ["globe_shield", "Encrypted DNS with filters", "Ads, trackers and dangerous sites are blocked before they load."],
    ["person_key", "VPN", "The whole computer through an encrypted tunnel, with exceptions for the apps you choose."],
    ["options", "Outbound firewall", "Decide which app can connect, and where to."],
    ["search_settings", "auditd and Tetragon", "The EDR goes down to the kernel: auditd keeps a record and Tetragon, with eBPF, can stop the attack."],
  ] },
]
protection_note = "Filtered DNS, the VPN, the outbound firewall, auditd and Tetragon already work with Security, but they do not come ready in the image yet: today they have to be set up once."

ai_title = "Vibe coded, and proud of it"
ai_text = "We use AI heavily: it writes most of our code. The idea, the judgement and the decisions are ours. It is what lets a small project aim for a whole desktop."
ai_points = [
  ["shield_checkmark", "Tested before it is published", "Each image is installed, started and used in a virtual machine. If anything fails, it does not go out."],
  ["code", "All in plain sight", "The code, the tests and the changes are public. You can read them, question them and improve them."],
  ["document_search", "Measured, not promised", "We publish how we measure, and also what is missing or what we have not been able to test."],
]

desktop_title = "Everything where you expect it"
desktop_text = "Merlon is the desktop of MerlOS. The Start menu, the taskbar, quick settings, notifications and Settings are laid out as in Windows 11, so there is little to learn again. Underneath is KDE Plasma, with all its options."
desktop_alt = "The Start menu open in the middle of the screen, above the taskbar"
desktop_points = [
  ["One look for the apps", "The same buttons, menus and lists in KDE and Qt apps, in light and dark. GTK apps keep their own."],
  ["A Start menu that searches", "Type to find apps, settings and documents. What you use most stays pinned."],
  ["Quick settings", "Wi-Fi, Bluetooth, volume, brightness, night light and dark mode, one click away next to the clock."],
]

apps_title = "Apps made for this desktop"
apps_text = "Four apps with one design, light or dark like your theme. They also work on other distributions with Plasma 6."
code = "See the code"
apps = [
  { id = "settings", name = "Settings", title = "Your whole computer, in one place", text = "Every setting of Plasma, sorted as in Windows 11. You stop searching and start finding.", repo = "merlon-control-panel", shot = "settings-home", alt = "The Home page of Settings, with the name of the computer, the network and the most used settings", rows = [
    ["settings-themes", "A new look in one go", "Choose a theme and the windows, the colours, the icons and the background change with it. If you like, dark mode comes by itself at night."],
    ["settings-taskbar", "The taskbar, your way", "Larger or more compact, with the icons close together or apart. And next to the clock, only what you want to see."],
  ], points = [
    ["search_settings", "A search that understands you", "It finds each setting by its Windows name or by its Plasma name."],
    ["arrow_sync", "One page for updates", "The system, the apps and the firmware, together."],
    ["flash", "No OK button", "Almost every change is saved right away. The others tell you."],
    ["laptop", "Only what you have", "Settings for hardware that is not connected stay out of the way."],
    ["grid", "Nothing is missing", "All the desktop settings of Plasma are there, the advanced ones too."],
    ["sparkle", "Finished on the inside", "The same cards and switches on every page, not only on the front one."],
  ] },
  { id = "taskmanager", name = "Task Manager", title = "Find out what slows you down", text = "What each app is using, at a glance. Press Ctrl + Shift + Esc and there it is.", repo = "merlon-taskmanager", shot = "tasks-processes", alt = "The Processes page, with the processor, memory, disk, network and graphics card use of each app", rows = [
    ["tasks-cpu", "The last minute, drawn", "Processor, memory, disks and network, each with its graph and its figures. The graphics card too, for now only if it is from NVIDIA."],
    ["tasks-memory", "Where the memory goes", "How much is in use, how much is cache and how much is really left."],
  ], points = [
    ["startup", "A lighter startup", "See what each app that opens by itself costs your computer, and turn off the ones you do not need."],
    ["efficiency", "Efficiency mode", "Slow down the app that uses too much, without having to close it."],
    ["history", "A month of memory", "The processor time of each app over the last 30 days."],
    ["details", "Down to the last detail", "Every process, with 28 columns to choose from, its priority and its cores."],
    ["services", "Services", "Start, stop or restart those of the system and your own."],
    ["pause", "Hold still", "Keep Ctrl pressed and the list stops moving."],
  ] },
  { id = "mediaplayer", name = "Media Player", title = "Films, the way they were made", text = "It tells you whether the film gets to your screen as it is and, if not, why and how to fix it. Built on mpv.", note = "It does not come in the MerlOS image yet: it is installed separately.", repo = "merlon-mpv", shot = "player-fidelity", alt = "A film with the Fidelity panel open, which explains what changes it", rows = [
    ["player-palette", "Everything one key away", "Press Ctrl + K and type what you want to do. It finds any action and shows you its shortcut."],
    ["player-home", "Go on where you left off", "What you were watching and the videos in your folders, with their picture and ready to continue."],
  ], points = [
    ["video", "HDR, untouched", "On an HDR screen the film goes out as it is. On any other it is adapted scene by scene."],
    ["timer", "Every frame on time", "And if one is late, it counts it and tells you."],
    ["subtitles", "Subtitles as you like them", "They load by themselves. Choose their size and height, correct the delay or show two at a time."],
    ["play", "Look before you jump", "A picture of each moment as you move along the seek bar."],
    ["keyboard", "The keys of MPC-HC", "The usual ones, and you can change them all."],
    ["folder_people", "Your network folders", "Open films from a shared Windows folder or over SSH."],
  ], credit = "The pictures are from Sintel and Big Buck Bunny, © Blender Foundation, under the CC BY 3.0 licence." },
  { id = "security", name = "Security", title = "Know that you are protected", text = "It goes over the whole computer, explains each point in plain words and tells you how to fix it. The vaults, the network and the watch are managed from here.", note = "The pictures show an example computer with every protection turned on.", repo = "merlon-defender", shot = "security-home", alt = "The Home page of Security: the computer is protected, and every area is in green", rows = [
    ["security-edr", "A guard that explains what it sees", "It warns you if a program touches your passwords, runs without leaving a trace or sneaks into the startup. Each alert says what happened and what you can do."],
    ["security-vaults", "Your apps, under lock and key", "Firefox, Signal or your mail keep their data encrypted in a vault. You see which ones are open and who is using them, and they close on their own when you finish."],
  ], points = [
    ["lock_closed", "One password for all", "Each vault has its own 256-bit key. You only remember one password."],
    ["window_shield", "Open it isolated", "Not sure about a file? Right-click, and it opens with no network and no access to your things."],
    ["pulse", "Who talks to whom", "Which sites each app connects to, and whether it does so through the VPN."],
    ["globe_shield", "Filters that suit you", "Seven DNS providers and seven filter levels, with a pause for when you need it."],
    ["alert", "Alerts, only when needed", "A shield next to the clock changes if something needs your attention."],
    ["history", "Privacy in the small things", "It clears the clipboard after a while and turns off the Bluetooth you are not using."],
  ] },
]

player_title = "Your film, in a second"
player_text = "How long each player takes from opening it until the film moves, and what it uses while you watch. VLC starts sooner; in 4K, Merlon takes the least memory."
player_head = ["Player", "Moves in", "Memory", "Processor"]
player_tables = [
  { name = "4K HDR film", rows = [
    ["VLC 3.0.24", "0.65 s", "1189 MiB", "77%"],
    ["Merlon 0.1.0", "1.05 s", "326 MiB", "5.5%"],
    ["Dragon 26.12", "1.32 s", "690 MiB", "14.5%"],
    ["Haruna 1.9 ¹", "1.58 s", "562 MiB", "5%"],
    ["mpv 0.41 ²", "1.61 s", "337 MiB", "3%"],
    ["Showtime 50.1", "1.85 s", "657 MiB", "84%"],
    ["mpv 0.41", "1.94 s", "1198 MiB", "59%"],
    ["Celluloid 0.30", "2.05 s", "1596 MiB", "100%"],
  ] },
  { name = "1080p film", rows = [
    ["VLC 3.0.24", "0.99 s", "389 MiB", "31%"],
    ["Merlon 0.1.0", "1.02 s", "285 MiB", "4%"],
    ["Dragon 26.12", "1.29 s", "471 MiB", "4%"],
    ["Haruna 1.9 ¹", "1.53 s", "463 MiB", "4%"],
    ["mpv 0.41 ²", "1.53 s", "277 MiB", "2%"],
    ["mpv 0.41", "1.61 s", "405 MiB", "10%"],
    ["Celluloid 0.30", "1.64 s", "611 MiB", "27%"],
    ["Showtime 50.1", "1.72 s", "423 MiB", "29%"],
  ] },
]
player_notes = [
  "Measured on 25 December 2026 on a single computer: Ryzen 9 5900X, RTX 2080 Ti and Fedora 45, with the packages of Fedora. Medians of five rounds. The processor, in % of one core. With another graphics card the order may change: AMD and Intel are still to be tested.",
  "¹ With the complete FFmpeg of RPM Fusion; with the one that its package loads it does not open these films.",
  "² With the graphics card turned on (--hwdec=auto), which is not the default.",
]
player_link = "How it was measured, with all the figures"
player_url = "https://github.com/merl-os/merlon-mpv/blob/main/docs/comparison.md"

updates_title = "An update that goes wrong can be undone"
updates_text = "The system is a single image and is replaced whole. The previous one stays on the disk."
updates_steps = [
  ["It is built", "With the latest Fedora base and the Merlon apps."],
  ["It is tested", "It is installed on a virtual machine, booted and used. If something fails, it is not released."],
  ["It is signed", "Your computer only accepts images with the signature of MerlOS."],
  ["You restart", "It downloads by itself and is used at the next start. If you do not like it, go back."],
]

giants_title = "On the shoulders of giants"
giants_text = "Almost everything that makes MerlOS work was made by others, over decades, and given to everyone. We add a layer on top. Thank you."
giants = [
  ["Fedora® Kinoite", "https://fedoraproject.org/atomic-desktops/kinoite/", "The base of the system: its packages, its security and the way it updates as an image."],
  ["KDE Plasma", "https://kde.org/plasma-desktop/", "The desktop that Merlon dresses, its windows, its settings and many of its apps."],
  ["GNU", "https://www.gnu.org/", "The tools and libraries underneath, and the idea that software should be free."],
  ["Linux", "https://www.kernel.org/", "The kernel that talks to the computer and on which everything else runs."],
]
giants_design = "The design follows that of Windows 11, by Microsoft: when someone has already done it well, it is worth learning from. Its Fluent icons and its Selawik font are free; the logo, the wallpapers and the rest are our own."
remix = "MerlOS is a Fedora Remix: it contains modified Fedora software along with software that is not from Fedora. It is not provided or supported by the Fedora Project."
remix_link = "Get the official, unmodified Fedora at fedoraproject.org"

status_title = "Where we are"
status_text = "Every version is built and tested whole, but it is still a project for those who like to try things."
done_title = "Working"
done = ["Desktop, Settings, Task Manager and Security", "Signed images, tested before they are released", "Automatic updates, with a way back"]
todo_title = "Missing"
todo = ["Filtered DNS, VPN, outbound firewall, auditd and Tetragon ready from the start", "An installer", "Testing the update from the previous version", "The Media Player in the image", "Comparing the Media Player on AMD and Intel graphics"]
status_cta = "Build it yourself, or help"

footer = "Free software under the GPL-3.0-or-later licence."
independent = "MerlOS is an independent project. This site is not affiliated with or endorsed by the Fedora Project, Red Hat, KDE or Microsoft."
marks = "Fedora and Fedora Remix are trademarks or registered trademarks of Red Hat, Inc., or its subsidiaries in the United States and other countries. KDE is a registered trademark of KDE e.V. Linux is the registered trademark of Linus Torvalds. Windows is a trademark of the Microsoft group of companies."
+++
