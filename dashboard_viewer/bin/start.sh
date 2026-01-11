#!/bin/sh

# (c) 2026 Johannes Löhnert, loehnert.kde@gmx.de
# Use under MIT License.

# kill any existing instance (ignore errors)
pkill -f dashboard_viewer.sh 2>/dev/null

# start the real script
/bin/sh /mnt/us/extensions/dashboard_viewer/bin/dashboard_viewer.sh >> /mnt/us/dashboard_viewer.log 2>&1 &
