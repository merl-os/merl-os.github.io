#!/usr/bin/env python3
"""Answers on the throwaway system bus of scripts/shots.sh what the service that shares folders would, for a folder that is
already shared with some made-up people. It changes nothing."""

import json
import os
import sys

import dbus
import dbus.mainloop.glib
import dbus.service
from gi.repository import GLib

NAME = "org.plasmacenter.Sharing"

if os.environ.get("USER") != "demo":
    sys.exit("Only inside scripts/shots.sh")

name, family, network = sys.argv[1:]  # of the shared folder, of the group and of the network


class Sharing(dbus.service.Object):
    @dbus.service.method(NAME)
    def Prepare(self):
        pass

    @dbus.service.method(NAME, in_signature="s", out_signature="s")
    def Info(self, path):
        def person(user, full, me=False):
            return {"name": user, "fullName": full, "me": me, "state": "ready"}

        access = {"maria": "write", "@" + family: "read"}
        return json.dumps({
            "path": path, "refusal": "", "suggestedName": name, "computer": "merlos",
            "share": {"name": name, "path": path, "owner": "demo", "access": access},
            "people": [person("demo", "Demo", True), person("maria", "María"), person("lucia", "Lucía")],
            "groups": [{"name": family, "members": ["maria", "lucia"]}],
            "networks": [{"id": "1", "name": network, "cable": False, "router": "", "connected": True, "allowed": True}],
        })


dbus.mainloop.glib.DBusGMainLoop(set_as_default=True)
bus = dbus.SystemBus()
owner = dbus.service.BusName(NAME, bus)
sharing = Sharing(bus, "/org/plasmacenter/Sharing")
print("ready", flush=True)
GLib.MainLoop().run()
