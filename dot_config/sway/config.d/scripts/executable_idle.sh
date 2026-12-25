#!/bin/sh
pkill -x swayidle
sleep 0.5
exec swayidle -w \
    timeout 260 'swaymsg "output * dpms off"' \
    resume 'swaymsg "output * dpms on"' \
    timeout 360 'swaylock -f' \
    before-sleep 'swaylock -f'
