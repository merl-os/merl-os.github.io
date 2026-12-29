#!/usr/bin/env python3
"""Writes what the firewall has let through and stopped, and its rules, as the watcher of Security leaves them, with
made-up programs and addresses. It stays open: Security only believes a watcher that is running."""

import json
import os
import signal
import time

now = int(time.time())


def rule(name, action, path, **others):
    return dict(name=name, enabled=True, action=action, duration="always", path=path, flatpak=None, address=None, port=None, protocol=None,
                precedence=False, service=False, more=False, whole=True) | others


rules = [
    rule("allow-always-firefox", "allow", "/usr/lib64/firefox/firefox"),
    rule("allow-always-kmail", "allow", "/usr/bin/kmail", address="mail.example.org", port="993", protocol="tcp"),
    rule("deny-always-curl", "deny", "/usr/bin/curl", address="telemetry.example.com"),
    rule("allow-always-kdeconnectd", "allow", "/usr/bin/kdeconnectd", enabled=False),
    rule("allow-always-appstore", "allow", "/usr/bin/appstore"),
    rule("allow-always-chronyd", "allow", "/usr/sbin/chronyd", service=True),
]


def seen(name, path, host, address, outcome, by, count, ago, port=443, protocol="tcp"):
    return dict(program={"kind": "program", "name": name, "icon": None, "from": None}, path=path, flatpak=None, host=host, address=address, port=port,
                protocol=protocol, user=1000, process=4211, outcome=outcome, rule=by, count=count, first=now - ago - 900, last=now - ago)


log = [
    seen("Firefox", "/usr/lib64/firefox/firefox", "www.wikipedia.org", "192.0.2.24", "allowed", rules[0]["name"], 38, 20),
    seen("curl", "/usr/bin/curl", "telemetry.example.com", "198.51.100.8", "blocked", rules[2]["name"], 12, 95),
    seen("KMail", "/usr/bin/kmail", "mail.example.org", "192.0.2.40", "allowed", rules[1]["name"], 6, 240, 993),
    seen("steam", "/usr/bin/steam", "cdn.example.net", "203.0.113.9", "held", "deny-18s-steam", 3, 300),
    seen("chronyd", "/usr/sbin/chronyd", "time.example.org", "203.0.113.123", "allowed", rules[5]["name"], 9, 610, 123, "udp"),
]
folder = os.environ["XDG_RUNTIME_DIR"] + "/aegis"
os.makedirs(folder, exist_ok=True)
with open(folder + "/firewall-log.json", "w") as out:
    json.dump({"since": now - 5400, "connections": log, "messages": []}, out)
with open("/proc/self/comm", "w") as out:
    out.write("aegis-watchd")
with open(folder + "/firewall.json", "w") as out:
    json.dump({"monitor": os.getpid(), "rules": rules}, out)
signal.pause()
