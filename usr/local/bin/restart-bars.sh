#!/bin/sh
pkill -9 -x swaybar
pkill -9 -x waybar
sleep 0.3
waybar -c /etc/waybar/config-top -s /etc/waybar/style-top.css &
waybar -c /etc/waybar/config -s /etc/waybar/style.css &
