+++
title = "Settings"
description = "Settings of MerlOS: every setting of KDE Plasma, sorted as in Windows 11, with a search that understands both names."
slug = "settings"
weight = 2
[extra]
id = "settings"
repo = "merlon-control-panel"
headline = "Your whole computer, in one place"
short = "Every setting of Plasma, sorted as in Windows 11. You stop searching and start finding."
more = "Get to know Settings"
lead = "Plasma can change almost anything, but its settings are spread over several programs. Here they are together, with the order and the names of Windows 11."
shot = "settings-home"
frame = "window"
alt = "The Home page of Settings, with the name of the computer, the network and the most used settings"
facts = [["10", "sections, those of Windows 11"], ["~100", "pages of settings"], ["1", "page for all the updates"]]

[[extra.blocks]]
id = "find"
kind = "rows"
nav = "Finding"
frame = "window"
title = "Finding is the first thing"
items = [
  ["settings-search", "A search that understands you", "Type what you want to change. It finds each setting by its Windows name or by its Plasma name."],
  ["settings-sections", "Each thing in its section", "A short list, and a line that tells what is inside. Settings for hardware that you do not have stay out of the way."],
]

[[extra.blocks]]
id = "sections"
kind = "features"
look = "grid"
nav = "Sections"
title = "What is in each section"
items = [
  ["laptop", "System", "Display, sound, notifications, power, night light, windows and virtual desktops."],
  ["bluetooth", "Bluetooth & devices", "Mouse, keyboard, touchpad, printers, pens and game controllers."],
  ["wifi_1", "Network & internet", "Wi-Fi, Ethernet, VPN and proxy."],
  ["paint_brush", "Personalization", "Background, colours, themes, taskbar, fonts, icons and lock screen."],
  ["apps_settings", "Apps", "Default apps, what opens at sign-in and the file manager."],
  ["person", "Accounts", "Users, online accounts and the sign-in screen."],
  ["clock", "Time & language", "Clock, region, language and spelling."],
  ["accessibility", "Accessibility", "Visual and keyboard aids, and the on-screen keyboard."],
  ["shield_lock", "Privacy & security", "Permissions of the apps, passwords, recent files and search."],
  ["arrow_sync", "Software update", "The system, the apps and the firmware."],
]

[[extra.blocks]]
id = "change"
kind = "rows"
nav = "Changing"
frame = "window"
title = "Changing it, without fear"
items = [
  ["settings-display", "Done on the inside too", "The same cards and switches on every page. Almost every change is saved right away, and the others say so with an Apply button."],
  ["settings-themes", "A new look in one go", "Choose a theme and the windows, the colours, the icons and the background change with it. If you like, dark mode comes by itself at night."],
  ["settings-taskbar", "The taskbar, your way", "Larger or more compact, with the icons close together or apart. And next to the clock, only what you want to see: the clipboard and the corner that shows the desktop can be taken away too."],
]

[[extra.blocks]]
id = "update"
kind = "flow"
nav = "Updates"
title = "Updating, on a single page"
text = "The system is an image that is replaced whole, and the apps go apart. Here you see both, and what is left to do."
items = [
  ["arrow_sync", "It checks", "The system, the apps and the firmware, together."],
  ["cube", "It prepares", "The new system is downloaded without touching the one you are using."],
  ["flash", "You restart", "When it suits you. That is when you change to the new one."],
  ["history", "You go back", "If something goes wrong, the previous version is still on the disk."],
]

[[extra.blocks]]
id = "limits"
kind = "limits"
nav = "Limits"
title = "What it does not do yet"
items = [
  "The page of the backgrounds keeps the dark grid of Plasma, even in the light theme.",
  "Firmware is offered here, but it is installed from Discover.",
  "Modules made only for phones or for X11 are left out.",
]

[[extra.blocks]]
id = "install"
kind = "install"
nav = "Try it"
title = "Try it"
text = "MerlOS already includes it. On another distribution with Plasma 6 you need Podman, and it is installed only for your account:"
code = """
git clone https://github.com/merl-os/merlon-control-panel.git && cd merlon-control-panel
scripts/dev.sh image      # once: prepares the container
scripts/dev.sh install    # and uninstall, to remove it"""
link = "All the steps, in its repository"
url = "https://github.com/merl-os/merlon-control-panel#install"
+++
