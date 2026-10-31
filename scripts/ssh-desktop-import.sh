#!/bin/echo Source this file

# Source this file in an ssh session to get the gui session env vars.

# Import variables from a running session
for proc in plasmashell kwin_wayland kwin_x11 gnome-shell xfce4-session sway Xorg; do
  pid=$(pgrep -u "$(id -u)" -x "$proc" | head -n1)
  if [ -n "$pid" ] && [ -r "/proc/$pid/environ" ]; then
    echo "${proc} found with pid: ${pid}"
    for var in DISPLAY WAYLAND_DISPLAY XAUTHORITY DBUS_SESSION_BUS_ADDRESS XDG_SESSION_TYPE XDG_CURRENT_DESKTOP XDG_RUNTIME_DIR; do
      val=$(tr '\0' '\n' < "/proc/$pid/environ" | sed -n "s/^$var=//p" | head -n1)
      echo "Exporting ${var}=${val}"
      [ -n "$val" ] && export "$var=$val"
    done
    echo "Done"
    break
  fi
done
