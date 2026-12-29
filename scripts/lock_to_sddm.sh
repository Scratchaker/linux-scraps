#!/usr/bin/env bash

if kscreen-doctor -o 2>/dev/null | grep -qE '\b(WL|X11|Virtual)-[0-9]+'; then
    echo "Nested or virtual session, Skipping lock..."
    exit 1
fi

busctl --system call org.freedesktop.DisplayManager "${XDG_SEAT_PATH:-/org/freedesktop/DisplayManager/Seat0}" org.freedesktop.DisplayManager.Seat SwitchToGreeter
sleep 1
loginctl lock-session
