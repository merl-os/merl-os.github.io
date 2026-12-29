+++
title = "The desktop"
description = "Merlon, the desktop of MerlOS: the look of Windows 11 on KDE Plasma, with its taskbar, its Start menu, tidy icons next to the clock and folders to share."
slug = "desktop"
weight = 1
[extra]
id = "desktop"
repo = "merlon-theme"
headline = "You already know how to use it"
lead = "Merlon gives KDE Plasma the look and the order of Windows 11: the taskbar, the Start menu, the windows and even the icons next to the clock. Underneath, all of Plasma is still there."
shot = "desktop"
frame = "screen"
alt = "The Merlon desktop with Settings, the Store and the Terminal open"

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
  ["desktop-clipboard", "What you have copied", "The text, the pictures and the files on the clipboard, to use them again or clear them. Passwords are only named, never shown."],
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
id = "files"
kind = "rows"
nav = "Files"
frame = "window"
title = "Your files, as in Explorer"
items = [
  ["files", "Dolphin, in its best clothes", "The file manager of KDE, with one bar for the usual actions, the names and the details in columns, and your places on the left."],
  ["files-share", "Share a folder without setting anything up", "Right-click it, choose the name that the others will see and who can open it: a person, a group or everybody with an account. They use the password of their account in this computer."],
]

[[extra.blocks]]
id = "share"
kind = "features"
look = "cards"
items = [
  ["router", "Only at home", "The door opens only in the networks that you allow. In a café, nobody sees your folders."],
  ["shield_lock", "Only that folder", "Hidden folders, those of the system and your whole personal folder cannot be shared, not even by mistake."],
  ["code", "Also with sharectl", "The same from the terminal: who can enter, who is inside now and which networks are allowed."],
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
id = "wallpapers"
kind = "wallpapers"
nav = "Wallpapers"
title = "Wallpapers of our own"
text = "Thirteen designs made in 3D for MerlOS, with a light and a dark version of each one. Ribbons is the one you see from the first start, and five of them also have the logo woven into the drawing, such as DNA with the M."
items = ["ribbons", "cascade", "aurora", "dna", "dna-logo", "silk", "layers", "facets", "mosaic", "arches", "battlements", "blocks", "plumage", "emblem"]
names = ["Ribbons", "Cascade", "Aurora", "DNA", "DNA with the M", "Silk", "Layers", "Facets", "Mosaic", "Arches", "Battlements", "Blocks", "Plumage", "Emblem"]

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
  ["Clipboard", "With its icon on the bar, or without it"],
  ["Show desktop", "The thin line in the corner, or nothing"],
]

[[extra.blocks]]
id = "limits"
kind = "limits"
nav = "Limits"
title = "What it does not do yet"
items = [
  "GTK apps keep their own look.",
  "Shared folders have not been tested yet from a real Windows computer.",
  "Whoever is given access to a shared folder has to sign in once in this computer before opening it from another.",
  "Apps that draw themselves, and some Flatpak ones, do not change either.",
  "It is made for Plasma 6.8: each new version of Plasma has to be checked.",
]

[[extra.blocks]]
id = "install"
kind = "install"
nav = "Try it"
title = "Try it"
text = "MerlOS brings it from the first start. Shared folders, the clipboard icon and the new wallpapers will come with the next image. On another distribution with Plasma 6.8 you need the desktop package of Settings and the theme:"
code = """
git clone https://github.com/merl-os/merlon-theme.git && cd merlon-theme
scripts/dev.sh image      # once: prepares the container
scripts/dev.sh install    # only for your account
scripts/dev.sh apply light"""
link = "All the steps, in its repository"
url = "https://github.com/merl-os/merlon-theme#install-it-in-your-account"
+++
