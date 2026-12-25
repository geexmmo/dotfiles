#!/bin/sh
# Secondary-screen waybar (right monitor; no media controls)
pidfile="${XDG_RUNTIME_DIR:-/tmp}/waybar-right.pid"
if [ -f "$pidfile" ]; then
    kill "$(cat "$pidfile")" 2>/dev/null || true
fi
if swaymsg -t get_outputs 2>/dev/null | jq -e 'any(.[]; .name=="DP-1" or .name=="DP-3")' >/dev/null 2>&1; then
    setsid waybar -b bar-1 -c "$HOME/.config/waybar/config-right.jsonc" -s "$HOME/.config/waybar/style.css" >/dev/null 2>&1 &
    echo $! > "$pidfile"
fi
