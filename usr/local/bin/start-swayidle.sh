#!/bin/sh
pkill -x swayidle
sleep 0.2
exec swayidle -w \
    timeout 300 'swaylock -i "$BACKGROUND" -s fill; /usr/local/bin/restart-bars.sh' \
    timeout 330 'swaymsg "output * power off"' \
    resume 'swaymsg "output * power on"' \
    before-sleep 'pgrep -x swaylock || swaylock -f -i "$BACKGROUND_LOCKED" -s fill'
