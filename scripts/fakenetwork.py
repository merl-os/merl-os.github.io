#!/usr/bin/env python3
"""Says on the throwaway system bus of scripts/shots.sh that there is a network, as NetworkManager would."""

import os
import sys

import dbus
import dbus.mainloop.glib
import dbus.service
from gi.repository import GLib

NAME = "org.freedesktop.NetworkManager"
CONNECTED, FULL = dbus.UInt32(70), dbus.UInt32(4)

if os.environ.get("USER") != "demo":
    sys.exit("Only inside scripts/shots.sh")


class Network(dbus.service.Object):
    values = {"State": CONNECTED, "Connectivity": FULL, "Metered": dbus.UInt32(4), "NetworkingEnabled": True, "Version": "1.56.0"}

    @dbus.service.method(dbus.PROPERTIES_IFACE, in_signature="s", out_signature="a{sv}")
    def GetAll(self, _interface):
        return self.values

    @dbus.service.method(dbus.PROPERTIES_IFACE, in_signature="ss", out_signature="v")
    def Get(self, _interface, name):
        return self.values[name]

    @dbus.service.method(NAME, out_signature="u")
    def state(self):
        return CONNECTED

    @dbus.service.method(NAME, out_signature="ao")
    def GetDevices(self):
        return dbus.Array([], signature="o")


dbus.mainloop.glib.DBusGMainLoop(set_as_default=True)
bus = dbus.SystemBus()
name = dbus.service.BusName(NAME, bus)
network = Network(bus, "/org/freedesktop/NetworkManager")
print("ready", flush=True)
GLib.MainLoop().run()
