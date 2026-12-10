#!/bin/sh
pkill -x swaybar
pkill -x waybar

# Wait until waybar has actually exited
while pgrep -x waybar >/dev/null; do sleep 0.1; done

nohup waybar -c /etc/waybar/config-top -s /etc/waybar/style-top.css >/dev/null 2>&1 &
sleep 0.2
nohup waybar -c /etc/waybar/config -s /etc/waybar/style.css >/dev/null 2>&1 &
