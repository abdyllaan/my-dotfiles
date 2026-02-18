#!/usr/bin/env bash

choice=$(printf "l  Lock\ne  Logout\nr  Reboot\ns  Suspend\np  Shutdown" |
  wofi --dmenu \
    --hide-search \
    --prompt "" \
    --width 360 \
    --height 260 \
    --cache-file /dev/null \
    --style ~/.config/wofi/everblush.css)

case "$choice" in
l*) swaylock ;;
e*) swaymsg exit ;;
r*) systemctl reboot ;;
s*) systemctl suspend ;;
p*) systemctl poweroff ;;
*) exit 0 ;;
esac
