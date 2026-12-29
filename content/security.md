+++
title = "Security"
description = "Security, the protection centre of MerlOS: it checks the computer, encrypts the data of your apps, filters the network and watches for threats."
slug = "security"
weight = 7
[extra]
id = "security"
repo = "merlon-defender"
headline = "Know that you are protected"
short = "It goes over the whole computer, explains each point in plain words and tells you how to fix it. The vaults, the network and the watch are managed from here."
more = "Get to know Security"
lead = "Linux has excellent protections, each with its own program and its own commands. Security joins them in one window, tells you which ones are on and explains what is missing in plain words."
note = "The pictures show an example computer with every protection turned on."
shot = "security-home"
frame = "window"
alt = "The Home page of Security: the computer is protected, and every area is in green"
facts = [["6", "shields that check the computer"], ["7", "rules that watch live"], ["256 bits", "in the key of each vault"], ["5", "distributions where it works"]]

[[extra.blocks]]
id = "areas"
kind = "features"
look = "grid"
nav = "What it checks"
title = "Six shields, one answer"
text = "Each one checks a part of the computer. If something is missing, you see what it is, why it matters and the button that fixes it."
items = [
  ["globe_shield", "Network and DNS", "That your queries are encrypted and do not leak to your provider."],
  ["options", "Firewalls", "What comes in and what goes out."],
  ["laptop", "Hardware and firmware", "Secure Boot, the lockdown of the kernel and the signed modules."],
  ["lock_closed", "Vaults", "That the data of your apps is encrypted and locks itself."],
  ["window_shield", "Isolation", "What each app and each browser can see of your computer."],
  ["arrow_sync", "System and updates", "SELinux, the settings of the kernel and pending updates."],
]

[[extra.blocks]]
id = "network"
kind = "flow"
nav = "Network"
title = "What happens when an app goes online"
text = "Three filters, one after the other. Each one stops what the previous one cannot see."
items = [
  ["window", "An app asks for a site", "Your browser, a game or something you have just installed."],
  ["globe_shield", "DNS with filters", "Is it advertising, a tracker or a dangerous site? It does not even load."],
  ["options", "Outbound firewall", "Do you let this app connect there? You decide, and it remembers."],
  ["person_key", "VPN", "It goes out through an encrypted tunnel, unless you have left the app outside."],
  ["globe_search", "The Internet", "And afterwards you can see who talked to whom."],
]
notes = ["The assistant of the first start sets up the filter and the firewall, and the VPN if you ask for it. It will come with the next image."]

[[extra.blocks]]
id = "control"
kind = "rows"
frame = "window"
items = [
  ["security-vpn", "A VPN with exceptions", "The whole computer through the tunnel, except for the apps and the addresses you choose: your bank, a game or the television at home."],
  ["security-firewall", "You decide who goes out", "It asks you when an app connects to somewhere new. And here you see what each one has tried and what the firewall did, to make a rule with a click."],
  ["security-rules", "Rules that anyone can read", "What is allowed and what is blocked, app by app. Search them, change them or turn them off, without another program."],
]

[[extra.blocks]]
id = "vaults"
kind = "rows"
nav = "Vaults"
frame = "window"
title = "Your apps, under lock and key"
items = [
  ["security-vaults", "A vault for each one", "Firefox, Signal or your mail keep their data encrypted. You see which vaults are open and who is using them."],
]

[[extra.blocks]]
id = "vault-steps"
kind = "flow"
items = [
  ["play", "You open the app", "As always, from Start."],
  ["person_key", "You give your password", "Only one, for all the vaults. Each has its own 256-bit key."],
  ["folder", "The vault opens", "The app finds its data as usual."],
  ["lock_closed", "It locks itself", "A few seconds after you close the app."],
]

[[extra.blocks]]
id = "watch"
kind = "rows"
nav = "Real-time protection"
frame = "window"
title = "A guard that explains what it sees"
items = [
  ["security-edr", "Seven things that should not happen", "A program that reads the data of another, touches your passwords, runs without leaving a trace, changes your terminal, sneaks into the startup, looks for your keys or hides data in its DNS queries."],
]

[[extra.blocks]]
id = "layers"
kind = "features"
look = "cards"
title = "As deep as you want"
text = "The first layer is always there. The other two go down to the kernel, and you choose them."
items = [
  ["pulse", "1 · Live", "Watches your session without administrator rights, and warns you with what happened and what to do."],
  ["document_search", "2 · auditd", "The kernel itself writes down each access to what matters. Good for knowing what happened."],
  ["shield_lock", "3 · Tetragon", "With eBPF, it sees each program from inside the kernel. It can warn or stop it on the spot."],
]
notes = ["The assistant of the first start turns on the three of them, unless you say otherwise. Tetragon starts by warning only. It will come with the next image."]

[[extra.blocks]]
id = "more"
kind = "features"
look = "grid"
nav = "And more"
title = "The small things that also protect"
items = [
  ["window_shield", "Open it isolated", "Not sure about a file? Right-click, and it opens with no network and no access to your things."],
  ["pulse", "Who talks to whom", "Which sites each app connects to, and whether it does so through the VPN."],
  ["globe_shield", "Filters that suit you", "Seven DNS providers and seven filter levels, with a pause for when you need it."],
  ["alert", "Alerts, only when needed", "A shield next to the clock changes if something needs your attention."],
  ["clipboard", "A clipboard that forgets", "What you copy is cleared after 30 seconds, after the time you choose, or never."],
  ["history", "Privacy in the small things", "It turns off the Bluetooth you are not using, and programs that crash do not leave a copy of their memory on the disk."],
  ["checkmark", "Fixed from here", "What has a remedy has a button. What you decide to leave off is not mentioned again."],
  ["code", "Also from the terminal", "Everything the window does, with commands, and reports in Markdown or JSON."],
]

[[extra.blocks]]
id = "limits"
kind = "limits"
nav = "Limits"
title = "What you should know"
items = [
  "It is under active development, and no outside team has audited it.",
  "No program protects from everything: it reduces what can go wrong and tells you when something does.",
  "Its changes to the network, the firewall and the kernel are real. Outside MerlOS, look first at what it would do with --dry-run.",
  "Make a recovery copy of the wallet: without it, if you forget the password, nobody can open your vaults.",
]

[[extra.blocks]]
id = "install"
kind = "install"
nav = "Try it"
title = "Try it"
text = "MerlOS already includes it. It also works on Fedora Kinoite and Silverblue, Fedora Workstation, Ubuntu, CachyOS and Bluefin Dakota:"
code = """
git clone https://github.com/merl-os/merlon-defender.git && cd merlon-defender
./scripts/dev-container.sh build    # once: prepares the container
./install.sh --dry-run              # shows what it would do, without changing anything
./install.sh"""
link = "All the steps, in its repository"
url = "https://github.com/merl-os/merlon-defender#install"
+++
