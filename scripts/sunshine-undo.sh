#!/usr/bin/env bash

# Enable physical outputs
echo "Enabling physical outputs..."
mapfile -t PHYS < <(kscreen-doctor -j | jq -r '.outputs[] | select(.connected and (.name | startswith("Virtual-") | not)) | .name')
ARGS=()
for o in "${PHYS[@]}"; do ARGS+=("output.${o}.enable"); done
kscreen-doctor "${ARGS[@]}"

# Disable virtual output
echo "Disabling virtual output..."
if [ -f /tmp/sunshine-vmon.pid ]; then
  while IFS= read -r pid; do
    [ -n "$pid" ] && kill "$pid" 2>/dev/null || true
  done < /tmp/sunshine-vmon.pid
  rm -f /tmp/sunshine-vmon.pid
fi

# Restart audio server
echo "Restarting audio.."
systemctl --user restart pipewire pipewire-pulse wireplumber

# Lock
LOCK_TO_SDDM=${LOCK_TO_SDDM:-0}
if [ "$LOCK_TO_SDDM" == "0" ]; then
  loginctl lock-session
else
  qdbus6 org.freedesktop.ScreenSaver /ScreenSaver Lock && busctl --system call org.freedesktop.DisplayManager "${XDG_SEAT_PATH:-/org/freedesktop/DisplayManager/Seat0}" org.freedesktop.DisplayManager.Seat SwitchToGreeter
fi
