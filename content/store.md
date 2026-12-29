+++
title = "Store"
description = "The Store of MerlOS: the applications of Flathub and FlatPark and the packages of the system, with what each one can reach on your computer."
slug = "store"
weight = 3
[extra]
id = "store"
repo = "merlon-store"
headline = "Find it, know what it does, install it"
short = "Thousands of applications for Linux in one place. Before you install one, you see what it can reach on your computer, and you can change it afterwards."
more = "Get to know the Store"
lead = "It has the look of the Microsoft Store and the applications of Linux: those of Flathub and FlatPark and, apart, the packages of the system. There is no account to create."
shot = "store-home"
frame = "window"
alt = "The Home page of the Store, with a recommended application and the most popular ones"
facts = [["2", "sources of applications, together"], ["0", "accounts to create"], ["1", "notification a day, if there is something new"]]

[[extra.blocks]]
id = "find"
kind = "rows"
nav = "Choosing"
frame = "window"
title = "Know what you are installing"
items = [
  ["store-app", "The whole page, before you decide", "Pictures, what it does, its rating, what is new and how much has to be downloaded. And where it comes from: “Verified” only appears if Flathub has checked who is behind it."],
]

[[extra.blocks]]
id = "permissions"
kind = "rows"
nav = "Permissions"
frame = "window"
title = "You decide what it can touch"
items = [
  ["store-permissions", "Permissions that you can read", "The network, your files, the sound, the devices. Each one with a switch, and with everything else under “Advanced”. What you change is marked, and you can leave it as it came."],
]

[[extra.blocks]]
id = "ways"
kind = "features"
look = "cards"
nav = "Where they come from"
title = "Three places, each in its own way"
text = "What is in several sources is shown once, and its page lets you choose."
items = [
  ["globe_search", "Flathub", "The great catalogue of applications for Linux. Each one goes in its own sandbox, apart from the system."],
  ["puzzle_piece", "FlatPark", "Applications that are missing there, downloaded from whoever makes them. Flathub has not reviewed them, and the Store says where they come from."],
  ["cube", "Packages of the system", "For what has to go inside the system. You choose several, they are applied together, and they are used after restarting."],
]

[[extra.blocks]]
id = "more"
kind = "features"
look = "grid"
nav = "And more"
title = "Made to be used without thinking"
items = [
  ["history", "Your library", "What is installed, what is being downloaded and what has a new version. A notification says so once a day, also with the Store closed."],
  ["search", "Search as you type", "By name or by what it does, and accents do not matter."],
  ["person", "Only for your account", "Installing does not ask for the password, and does not touch the applications of anybody else."],
  ["arrow_download", "It finishes what it starts", "If you close the window in the middle of a download, the download ends all the same."],
  ["shield_lock", "What you do stays here", "It asks for whole lists. What you search for and what you install is not sent."],
  ["link", "From the web too", "The “Install” buttons of flathub.org open it."],
]

[[extra.blocks]]
id = "limits"
kind = "limits"
nav = "Limits"
title = "What it does not do yet"
items = [
  "Changing the packages of the system is only tested with a stand-in, not with a real change.",
  "Installing for all the accounts of the computer has not been tested.",
  "You can read ratings, but not write reviews.",
  "Firmware is still installed from Discover.",
]

[[extra.blocks]]
id = "install"
kind = "install"
nav = "Try it"
title = "Try it"
text = "It will come with the next MerlOS image. On another distribution with Plasma 6 you need Podman, and it is installed only for your account:"
code = """
git clone https://github.com/merl-os/merlon-store.git && cd merlon-store
scripts/dev.sh image      # once: prepares the container
scripts/dev.sh install    # and uninstall, to remove it"""
link = "All the steps, in its repository"
url = "https://github.com/merl-os/merlon-store#install"
+++
