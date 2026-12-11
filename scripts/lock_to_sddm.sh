#!/usr/bin/env bash

qdbus6 org.freedesktop.ScreenSaver /ScreenSaver Lock && busctl --system call org.freedesktop.DisplayManager "${XDG_SEAT_PATH:-/org/freedesktop/DisplayManager/Seat0}" org.freedesktop.DisplayManager.Seat SwitchToGreeter

