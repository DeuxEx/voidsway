#!/bin/sh

# set background vars
set $background /usr/share/backgrounds/sway/Gemini_Generated_Image_6vsro96vsro96vsr.jpeg
set $background_locked /usr/share/backgrounds/sway/Gemini_Generated_Image_6vsro96vsro96vsr-locked.jpeg


pkill -x swayidle
sleep 0.2
exec swayidle -w \
    timeout 300 'swaylock -i "$background" -s fill; /usr/local/bin/restart-bars.sh' \
    timeout 330 'swaymsg "output * power off"' \
    resume 'swaymsg "output * power on"' \
    before-sleep 'pgrep -x swaylock || swaylock -f -i "$background_locked" -s fill'
