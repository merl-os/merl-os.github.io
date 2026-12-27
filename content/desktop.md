+++
title = "The desktop"
description = "Merlon, the desktop of MerlOS: the look of Windows 11 on KDE Plasma, with its taskbar, its Start menu and tidy icons next to the clock."
slug = "desktop"
weight = 1
[extra]
id = "desktop"
repo = "merlon-theme"
headline = "You already know how to use it"
lead = "Merlon gives KDE Plasma the look and the order of Windows 11: the taskbar, the Start menu, the windows and even the icons next to the clock. Underneath, all of Plasma is still there."
shot = "desktop"
frame = "screen"
alt = "The Merlon desktop with Settings, Task Manager and Media Player open"

[[extra.blocks]]
id = "taskbar"
kind = "gallery"
nav = "Taskbar"
title = "The taskbar, piece by piece"
text = "Start and your apps in the middle; the state of the computer on the right. Everything opens above its button."
items = [
  ["desktop-search", "Start", "Your pinned apps and, as soon as you type, apps, settings and documents."],
  ["desktop-quick", "Quick settings", "Network, Bluetooth, energy saver, night light, dark mode and volume. The arrow shows what to choose from without leaving the panel."],
  ["desktop-taskbar", "Your open apps", "Each window, in miniature over its button. A line underneath tells which ones are open and which one you are using."],
  ["desktop-notifications", "Notifications and calendar", "What you have missed and the month, together, a click on the clock away."],
]

[[extra.blocks]]
id = "tray"
kind = "rows"
nav = "Icons next to the clock"
frame = "screen"
title = "At last, tidy icons next to the clock"
text = "On Linux each app draws its icon in its own way: some huge, some tiny, some invisible on a light bar. We have made this area again."
items = [
  ["desktop-tray", "Behind the arrow, with their name", "Only what you choose stays in sight, plus whatever needs your attention. The rest waits behind the arrow, and you no longer have to guess what each icon is."],
]

[[extra.blocks]]
id = "icons"
kind = "flow"
text = "This is what happens to each icon before you see it:"
items = [
  ["window", "The app hands it over", "In the size and the colour that it likes."],
  ["search_settings", "We look for it", "If the one it asks for does not exist, we use the one of the app."],
  ["top_speed", "We measure it", "Solid ones shrink and tiny ones grow, until they all weigh the same."],
  ["color", "We tint it", "If it has a single colour, it takes that of the bar, light or dark."],
  ["taskbar", "It gets its place", "In sight, or behind the arrow with its name."],
]

[[extra.blocks]]
id = "theme"
kind = "themes"
nav = "Theme"
title = "One theme, in light and dark"
text = "You change everything at once, and if you like, dark comes by itself at night."
shot = "desktop-windows"
names = ["Merlon Light", "Merlon Dark"]

[[extra.blocks]]
id = "parts"
kind = "features"
look = "grid"
title = "Down to the last button"
text = "A theme usually changes the colours. This one changes every piece you touch."
items = [
  ["options", "Controls", "Buttons, fields, switches, menus, tabs and lists, the same in KDE and Qt apps."],
  ["window_header_horizontal", "Windows", "Rounded corners, their shadow and the three buttons where you look for them."],
  ["sparkle", "Icons", "Those of Microsoft's Fluent, which are free, and folders of our own, each with its colour."],
  ["text_font", "Letters", "Selawik, the free sister of the one in Windows, smoothed to be read well on any screen."],
  ["weather_moon", "Night", "Background, windows and apps go dark together, and the night light softens the screen."],
  ["person_key", "Ctrl + Alt + Del", "Sleep, restart, shut down, sign out… and the Task Manager, as you remember it."],
]

[[extra.blocks]]
id = "size"
kind = "table"
nav = "Your way"
title = "And if you want it another way"
text = "In Settings → Personalization → Taskbar, and what you see changes right away."
words = true
head = ["What", "What you can choose"]
notes = ["All the options of Plasma are still there: several bars, widgets, virtual desktops, other themes."]
[[extra.blocks.tables]]
rows = [
  ["Size of the bar", "Small, medium or large, with its icons to match"],
  ["Space between icons", "Together, normal or apart"],
  ["Icons next to the clock", "Three sizes"],
  ["Which ones are in sight", "One by one, or all of them always"],
]

[[extra.blocks]]
id = "limits"
kind = "limits"
nav = "Limits"
title = "What it does not do yet"
items = [
  "GTK apps keep their own look.",
  "Apps that draw themselves, and some Flatpak ones, do not change either.",
  "It is made for Plasma 6.8: each new version of Plasma has to be checked.",
]

[[extra.blocks]]
id = "install"
kind = "install"
nav = "Try it"
title = "Try it"
text = "MerlOS brings it from the first start. On another distribution with Plasma 6.8 you need the desktop package of Settings and the theme:"
code = """
git clone https://github.com/merl-os/merlon-theme.git && cd merlon-theme
scripts/dev.sh image      # once: prepares the container
scripts/dev.sh install    # only for your account
scripts/dev.sh apply light"""
link = "All the steps, in its repository"
url = "https://github.com/merl-os/merlon-theme#install-it-in-your-account"
+++
