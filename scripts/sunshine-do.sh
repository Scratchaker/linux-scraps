#!/usr/bin/env bash

# Set capture method to 'XDG Portal' in Sunshine config > Advanced > Force a Specific Capture Method

# Unlock
LOCK_TO_SDDM=${LOCK_TO_SDDM:-0}
if [ "$LOCK_TO_SDDM" == "0" ]; then
  loginctl unlock-session
else
  SID=$(loginctl show-user "$USER" -p Display --value)
  loginctl activate "$SID"
  loginctl unlock-session "$SID"
fi

# Get client resolution
WIDTH="${SUNSHINE_CLIENT_WIDTH:-1920}"
HEIGHT="${SUNSHINE_CLIENT_HEIGHT:-1080}"
FPS="${SUNSHINE_CLIENT_FPS%.*}"
FPS="${FPS:-60}"
FPS_MHZ=$(( FPS * 1000 ))
RES="${WIDTH}x${HEIGHT}"

# Enable virtual output
echo "Enabling virtual output..."
krfb-virtualmonitor --resolution "$RES" --name "sunshine-vmon" --password "sunshinepass" --port 5905 &
echo $! > /tmp/sunshine-vmon.pid
kscreen-doctor output.Virtual-sunshine-vmon.addCustomMode.${WIDTH}.${HEIGHT}.${FPS_MHZ}.full
kscreen-doctor output.Virtual-sunshine-vmon.enable output.Virtual-sunshine-vmon.mode.${RES}@${FPS} output.Virtual-sunshine-vmon.priority.1

# Disable physical outputs
echo "Disabling physical outputs..."
mapfile -t PHYS < <(kscreen-doctor -j | jq -r '.outputs[] | select(.connected and (.name | startswith("Virtual-") | not)) | .name')
ARGS=()
for o in "${PHYS[@]}"; do ARGS+=("output.${o}.disable"); done
kscreen-doctor "${ARGS[@]}"
