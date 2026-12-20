#!/bin/sh
# Starts D-Bus, which Avahi needs, then Avahi in the foreground. Stale PID
# files from a previous run (the /run volumes outlive the container) would
# stop both from starting.
set -e
rm -f /run/dbus/dbus.pid /run/avahi-daemon/pid
dbus-uuidgen --ensure
dbus-daemon --system
exec avahi-daemon --no-rlimits
