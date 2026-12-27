#!/bin/sh
killall ironbar 2>/dev/null

CFG="/tmp/ironbar-runtime.yaml"
echo "monitors:" > "$CFG"

for mon in $(swaymsg -t get_outputs | jq -r '.[] | select(.active) | .name'); do
  echo "  \"$mon\":" >> "$CFG"
  sed 's/^/    /' /etc/ironbar/bars.yaml >> "$CFG"
done

IRONBAR_CSS=/etc/ironbar/style.css ironbar --config "$CFG" &
