#!/usr/bin/env bash

busctl --system call org.freedesktop.DisplayManager "${XDG_SEAT_PATH:-/org/freedesktop/DisplayManager/Seat0}" org.freedesktop.DisplayManager.Seat SwitchToGreeter
sleep 1
loginctl lock-session
