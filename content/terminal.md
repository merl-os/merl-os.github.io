+++
title = "Terminal"
description = "The Terminal of MerlOS: the engine of Konsole with its tabs in the title bar, panes, and colours that follow your theme."
slug = "terminal"
weight = 6
[extra]
id = "terminal"
repo = "merlon-terminal"
headline = "The usual commands, better placed"
short = "The tabs in the title bar, the screen split into as many panes as you want, and colours that follow your theme. Underneath is Konsole."
more = "Get to know the Terminal"
lead = "We have not made another terminal: this one uses the engine of Konsole, proven for decades, and puts around it the window you know from Windows 11."
shot = "terminal-tabs"
frame = "window"
alt = "The Terminal with three tabs in its title bar"

[[extra.blocks]]
id = "panes"
kind = "rows"
nav = "Panes"
frame = "window"
title = "Several things in sight"
items = [
  ["terminal-panes", "Split it as many times as you want", "To the right or down, inside the same tab. Move from one to another with Alt and an arrow."],
]

[[extra.blocks]]
id = "parts"
kind = "features"
look = "grid"
nav = "What it has"
title = "What you notice as you use it"
items = [
  ["tab_desktop", "Tabs you can order", "Drag them, duplicate them from their menu or close them with the middle button. A new one opens in the folder you were in."],
  ["weather_moon", "It changes with the theme", "Light or dark, also with the window already open."],
  ["alert", "It asks before closing", "If a program is still running, it tells you which one."],
  ["window_console", "The settings of Konsole", "Your profiles, your font and your colours work here as they are."],
  ["window_header_horizontal", "One bar less", "The tabs and the buttons of the window share a line, and the rest is for what you write."],
  ["code", "Also from other programs", "It opens in a folder, with a profile, or running a command."],
]

[[extra.blocks]]
id = "keys"
kind = "keys"
nav = "Keys"
title = "Without taking your hands off the keyboard"

[[extra.blocks.groups]]
name = "Tabs and windows"
items = [
  ["Ctrl+Shift+T", "New tab"],
  ["Ctrl+Shift+N", "New window"],
  ["Ctrl+Shift+W", "Close the pane or the tab"],
  ["Ctrl+Tab", "Next tab"],
  ["Ctrl+Alt+1…9", "Go to a tab; 9 is the last one"],
]
[[extra.blocks.groups]]
name = "Panes and text"
items = [
  ["Alt+Shift+＋", "Split to the right"],
  ["Alt+Shift+−", "Split down"],
  ["Alt+← ↑ ↓ →", "Go to another pane"],
  ["Ctrl+Shift+C", "Copy; with V, paste"],
  ["Ctrl+Shift+F", "Find"],
  ["F11", "Full screen"],
]

[[extra.blocks]]
id = "limits"
kind = "limits"
nav = "Limits"
title = "What it does not do yet"
items = [
  "A tab cannot be dragged out to another window.",
  "It has no command palette, and its keys cannot be changed.",
  "Its settings are those of Konsole, in its own window.",
]

[[extra.blocks]]
id = "install"
kind = "install"
nav = "Try it"
title = "Try it"
text = "It will come with the next MerlOS image. On another distribution with Plasma 6 you need Podman and Konsole, and it is installed only for your account:"
code = """
git clone https://github.com/merl-os/merlon-terminal.git && cd merlon-terminal
scripts/dev.sh image      # once: prepares the container
scripts/dev.sh install    # and uninstall, to remove it"""
link = "All the steps, in its repository"
url = "https://github.com/merl-os/merlon-terminal#install"
+++
