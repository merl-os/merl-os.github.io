+++
title = "MerlOS"
sort_by = "weight"
[extra]
description = "A secure, immutable and familiar Linux distribution, made with a lot of AI and in plain sight."
locale = "en_US"
other_lang = "Español"
other_path = "/es/"
nav = [["#vision", "The idea"], ["#map", "How it fits together"], ["#protection", "Security"], ["#updates", "Updates"], ["#status", "Status"]]

menu = "Explore"
menu_home = "The distribution, as a whole"
index = "On this page"
install = "Try it"
others_title = "The rest of MerlOS"
others_home = "The distribution"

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

map_title = "How it all fits together"
map_text = "MerlOS is a set of layers, and each one rests on the one below. What we make is on top; what has been proven for decades is underneath."
map = [
  ["Merlon, the desktop", "The theme, the taskbar, the Start menu and the icons next to the clock"],
  ["KDE Plasma", "The windows, the settings and most of the everyday apps"],
  ["Fedora Kinoite", "The system in a single image: signed, read-only and replaced whole"],
  ["Linux and GNU", "The kernel that talks to the hardware, and its tools"],
]
map_security = "It watches over every layer, from the apps down to the kernel, and tells you in one place whether everything is all right."
map_ours = "What we make"
map_theirs = "What we build on"

protection_link = "How Security does it"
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

desktop_link = "The desktop, piece by piece"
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
apps_note = "The pictures of Security show an example computer with every protection turned on. Those of the player are from Sintel and Big Buck Bunny, © Blender Foundation, under the CC BY 3.0 licence."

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
