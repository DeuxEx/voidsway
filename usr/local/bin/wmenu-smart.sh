#!/bin/sh
OUT=$(swaymsg -t get_outputs | awk '/"name":/ {gsub(/[",]/, "", $2); n=$2} /"active": true/ {a=n} /"focused": true/ {f=n; exit} END {print (f != "" ? f : a)}')
exec wmenu-run -f "JetBrainsMono Nerd Font 14" ${OUT:+-o "$OUT"} "$@"
