+++
title = "Media Player"
description = "The Media Player of MerlOS: it tells you whether the film reaches your screen as it was made and, if not, why. Built on mpv."
slug = "media-player"
weight = 5
[extra]
id = "mediaplayer"
repo = "merlon-mpv"
headline = "Films, the way they were made"
short = "It tells you whether the film reaches your screen as it is and, if not, why and how to fix it. Built on mpv."
more = "Get to know the Media Player"
lead = "Any player shows you the film. This one also tells you whether you are seeing it as it was made and, if not, why and what you can do. Built on mpv."
note = "It does not come in the MerlOS image yet: it is installed apart."
shot = "player-fidelity"
frame = "window"
alt = "A film with the Fidelity panel open, which explains what is changing it"
credit = "The pictures and the subtitles are from Sintel and Big Buck Bunny, © Blender Foundation, under the CC BY 3.0 licence."

[[extra.blocks]]
id = "fidelity"
kind = "flow"
nav = "Fidelity"
title = "The path of a film to your eyes"
text = "At each step the picture may change. The Fidelity panel goes over all of them and tells you in which one, and why."
items = [
  ["folder", "File", "Its size, its colour and its frames per second."],
  ["flash", "Decoding", "On the graphics card or on the processor, and whether any frame is lost."],
  ["sparkle", "Processing", "Whether it is scaled, or its brightness adapted."],
  ["window", "Desktop", "Whether the night light or the colour profile touch it."],
  ["desktop", "Screen", "Its HDR, and whether its rhythm matches that of the film."],
]

[[extra.blocks]]
id = "verdict"
kind = "features"
look = "cards"
title = "And the verdict, in one word"
items = [
  ["checkmark", "Faithful", "Nothing changes the picture more than your screen makes necessary."],
  ["options", "Adapted", "There is a conversion, such as an HDR film on a screen without HDR."],
  ["alert", "Degraded", "Quality is being lost without need. If it can be fixed, the button is there."],
]
notes = ["The player answers for the signal it hands over, not for what the panel of your screen does with it. For that you need a colorimeter."]

[[extra.blocks]]
id = "use"
kind = "rows"
nav = "Using it"
frame = "window"
title = "Quick, and out of the way"
items = [
  ["player-palette", "Everything one key away", "Press Ctrl + K and type what you want to do. It finds any action and shows you its shortcut."],
  ["player-subtitles", "Subtitles as you like them", "Those with the same name load by themselves. Choose their size and their height, correct the delay or show two at a time."],
  ["player-figures", "The figures, on the film", "Ctrl + J tells what is being decoded, on what, and at what rhythm. For the curious and for those who distrust."],
  ["player-home", "Carry on where you left off", "What you were watching and the videos in your folders, with their picture and ready to continue."],
]

[[extra.blocks]]
id = "features"
kind = "features"
look = "grid"
nav = "Features"
title = "What it brings"
items = [
  ["video", "HDR untouched", "On an HDR screen the film goes out as it is. On any other it is adapted scene by scene."],
  ["timer", "Each frame on time", "And if any is late, it counts it and tells you."],
  ["play", "Look before you jump", "A picture of each moment as you move along the seek bar."],
  ["speaker_2", "Sound to your receiver", "Dolby and DTS can go out untouched. Written, but not tested with a real receiver yet."],
  ["folder_people", "Your network folders", "Open films from a shared Windows folder or over SSH."],
  ["code", "All of mpv, if you want it", "Any of its options fits in the settings file, shaders included."],
]

[[extra.blocks]]
id = "speed"
kind = "table"
nav = "Compared"
title = "Your film, in a second"
text = "How long each player takes from opening it until the film moves, and what it uses while you watch. VLC starts sooner; in 4K, Merlon takes the least memory."
head = ["Player", "Moves in", "Memory", "Processor"]
notes = [
  "Measured on 25 December 2026 on a single computer: Ryzen 9 5900X, RTX 2080 Ti and Fedora 45, with the packages of Fedora. Medians of five rounds. The processor, in % of one core. With another graphics card the order may change: AMD and Intel are still to be tested.",
  "¹ With the complete FFmpeg of RPM Fusion; with the one that its package loads it does not open these films.",
  "² With the graphics card turned on (--hwdec=auto), which is not the default.",
]
link = "How it was measured, with all the figures"
url = "https://github.com/merl-os/merlon-mpv/blob/main/docs/comparison.md"
[[extra.blocks.tables]]
name = "4K HDR film"
rows = [
    ["VLC 3.0.24", "0.65 s", "1189 MiB", "77%"],
    ["Merlon 0.1.0", "1.05 s", "326 MiB", "5.5%"],
    ["Dragon 26.12", "1.32 s", "690 MiB", "14.5%"],
    ["Haruna 1.9 ¹", "1.58 s", "562 MiB", "5%"],
    ["mpv 0.41 ²", "1.61 s", "337 MiB", "3%"],
    ["Showtime 50.1", "1.85 s", "657 MiB", "84%"],
    ["mpv 0.41", "1.94 s", "1198 MiB", "59%"],
    ["Celluloid 0.30", "2.05 s", "1596 MiB", "100%"],
]
[[extra.blocks.tables]]
name = "1080p film"
rows = [
    ["VLC 3.0.24", "0.99 s", "389 MiB", "31%"],
    ["Merlon 0.1.0", "1.02 s", "285 MiB", "4%"],
    ["Dragon 26.12", "1.29 s", "471 MiB", "4%"],
    ["Haruna 1.9 ¹", "1.53 s", "463 MiB", "4%"],
    ["mpv 0.41 ²", "1.53 s", "277 MiB", "2%"],
    ["mpv 0.41", "1.61 s", "405 MiB", "10%"],
    ["Celluloid 0.30", "1.64 s", "611 MiB", "27%"],
    ["Showtime 50.1", "1.72 s", "423 MiB", "29%"],
]

[[extra.blocks]]
id = "keys"
kind = "keys"
nav = "Shortcuts"
title = "The keys of MPC-HC"
text = "The usual ones, and all of them can be changed. These are the ones you will use most."
[[extra.blocks.groups]]
name = "Moving"
items = [["Space", "Play or pause"], ["→", "Jump forward; with Shift, a little, and with Ctrl + Shift, a lot"], ["Ctrl+→", "Next frame"], ["Ctrl+G", "Go to a time"], ["[", "Start of the part to repeat; ] marks its end"]]
[[extra.blocks.groups]]
name = "Seeing and hearing"
items = [["F", "Full screen"], ["S", "Next subtitle"], ["F1", "Subtitles earlier; F2, later"], ["A", "Next audio track"], ["F5", "Save a picture of the film"]]
[[extra.blocks.groups]]
name = "Panels"
items = [["Ctrl+K", "Search for any action"], ["Ctrl+4", "Fidelity"], ["Ctrl+5", "Picture"], ["Ctrl+6", "Subtitles"], ["Ctrl+J", "Figures on the film"]]

[[extra.blocks]]
id = "limits"
kind = "limits"
nav = "Limits"
title = "What it does not do yet"
items = [
  "It has only been tested with an NVIDIA card. AMD and Intel are pending.",
  "It does not change the HDR or the refresh rate of the screen by itself: it tells you, and opens the page where it is done.",
  "It has no disc menus, and does not look for subtitles on the Internet.",
  "It needs Wayland and Plasma 6.",
]

[[extra.blocks]]
id = "install"
kind = "install"
nav = "Try it"
title = "Try it"
text = "You need Podman. It is installed only for your account, and brings what it needs to play the usual formats:"
code = """
git clone https://github.com/merl-os/merlon-mpv.git && cd merlon-mpv
scripts/dev.sh image      # once: prepares the container
scripts/dev.sh install    # and uninstall, to remove it"""
link = "All the steps, in its repository"
url = "https://github.com/merl-os/merlon-mpv#install"
+++
