+++
title = "Task Manager"
description = "The Task Manager of MerlOS: what each app uses, what opens when you sign in and what is slowing you down, laid out as in Windows 11."
slug = "task-manager"
weight = 4
[extra]
id = "taskmanager"
repo = "merlon-taskmanager"
headline = "Find out what slows you down"
short = "What each app uses, at a glance. Press Ctrl + Shift + Esc and there it is."
more = "Get to know the Task Manager"
lead = "Press Ctrl + Shift + Esc and you have the answer: which app is using the processor, the memory, the disk, the network or the graphics card, and what you can do about it."
shot = "tasks-processes"
frame = "window"
alt = "The Processes page, with the processor, the memory, the disk, the network and the graphics card that each app uses"
facts = [["7", "pages, those of Windows 11"], ["28", "columns to choose from in Details"], ["30 days", "of history for each app"]]

[[extra.blocks]]
id = "slow"
kind = "flow"
nav = "Step by step"
title = "Is the computer slow? In four steps"
items = [
  ["processes", "You look", "Sort the apps by what they use. The busiest cells have a stronger colour."],
  ["pause", "You hold it still", "Keep Ctrl pressed and the list stops moving."],
  ["efficiency", "You slow it down", "Efficiency mode holds back the app without closing it."],
  ["checkmark", "Or you end it", "The whole app, with everything it had opened."],
]

[[extra.blocks]]
id = "performance"
kind = "rows"
nav = "Performance"
frame = "window"
title = "The last minute, drawn"
items = [
  ["tasks-cpu", "Every part, with its graph", "Processor, memory, disks and network, each with its details. The graphics card too, for now only if it is NVIDIA."],
  ["tasks-memory", "Where the memory goes", "How much is in use, how much is cache and how much is really left."],
]

[[extra.blocks]]
id = "startup"
kind = "rows"
nav = "Startup"
frame = "window"
title = "Sign in sooner"
items = [
  ["tasks-startup", "What each app costs you", "How much work the apps that open by themselves give the computer, and how long they take to be ready. Turn off the one you do not need."],
  ["tasks-details", "And if you want to see it all", "Every process, one by one: its priority, its cores, its command and up to 28 columns."],
]

[[extra.blocks]]
id = "pages"
kind = "features"
look = "grid"
nav = "Pages"
title = "What is on each page"
items = [
  ["processes", "Processes", "Apps and background processes, with what they use."],
  ["performance", "Performance", "One-minute graphs and the details of the hardware."],
  ["history", "App history", "Processor time and network use over the last 30 days."],
  ["startup", "Startup apps", "What opens when you sign in, and its impact."],
  ["people", "Users", "What each signed-in person is using."],
  ["details", "Details", "Every process, with its priority and its affinity."],
  ["services", "Services", "Those of the system and your own: start, stop and restart."],
]

[[extra.blocks]]
id = "windows"
kind = "table"
nav = "Differences"
title = "Where it differs from Windows"
text = "It looks the same, but underneath it is Linux. We would rather tell you."
words = true
head = ["What", "Here"]
[[extra.blocks.tables]]
rows = [
  ["Efficiency mode", "Applies to the whole app, and lasts until you close it"],
  ["Startup time", "A column that Windows does not have: how long each app takes to be ready"],
  ["Network history", "It is only counted while the Task Manager is open"],
  ["Graphics card", "It is shown from the start; in Windows you have to add it"],
  ["Disconnect a user", "Locks their session, which stays open"],
]

[[extra.blocks]]
id = "limits"
kind = "limits"
nav = "Limits"
title = "What it does not do yet"
items = [
  "The graphs of the graphics card are only for NVIDIA. AMD and Intel are pending.",
  "Some things are written but not tested: signing out another user, changing services of the system and raising the priority of a process.",
  "The impact of the startup apps is seen the next time you sign in after installing it.",
]

[[extra.blocks]]
id = "install"
kind = "install"
nav = "Try it"
title = "Try it"
text = "MerlOS already includes it. On another distribution with Plasma 6 you need Podman, and it is installed only for your account:"
code = """
git clone https://github.com/merl-os/merlon-taskmanager.git && cd merlon-taskmanager
scripts/dev.sh image      # once: prepares the container
scripts/dev.sh install    # and uninstall, to remove it"""
link = "All the steps, in its repository"
url = "https://github.com/merl-os/merlon-taskmanager#install"
+++
