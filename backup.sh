#!/bin/bash

# Each inner array is a pair: [ "source_path", "destination_path" ]
variable='[
    ["/etc/sway/*",                     "etc/sway/"],
    ["/etc/xdg/swayimg/init.lua",       "etc/xdg/swayimg/init.lua"],
    ["/etc/xdg/waybar/*",               "etc/xdg/waybar/"],
    ["/usr/share/backgrounds/sway/*",	"bg-pictures/"],
    ["/etc/waybar/*",                   "etc/waybar/"],
    ["/etc/runit/ctrlaltdel",           "etc/runit/"],
    ["/etc/xdg/kitty/*",                "etc/xdg/kitty/"],
    ["/etc/ironbar/*",                  "etc/ironbar/"],
    ["/usr/local/bin/*.sh",             "usr/local/bin/"]
]'


# Enable nullglob so unmatched wildcards don't cause errors
shopt -s nullglob

echo "$variable" | jq -c '.[]' | while IFS= read -r pair; do
    src=$(echo "$pair" | jq -r '.[0]')
    dest=$(echo "$pair" | jq -r '.[1]')

    # Expand the wildcard into a temporary array (unquoted $src allows globbing)
    files=( $src )

    # Check if any files actually matched
    if [ ${#files[@]} -eq 0 ]; then
        echo "Warning: No files matched '$src'"
        continue
    fi

    # Create destination directory if it doesn't exist yet
    mkdir -p "$dest"

    echo "Copying '${files[@]}' -> '$dest'"
    # Copy the expanded array (quoted to protect spaces in filenames)
    cp -r "${files[@]}" "$dest"
done

