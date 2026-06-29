#!/bin/bash
FLAG="/tmp/cava_active"
if [ ! -f "$FLAG" ]; then
    title=$(hyprctl activewindow -j 2>/dev/null | jq -r '.title // empty' 2>/dev/null)
    echo "[ ${title:-Desktop} ]"
    exit 0
fi
~/.config/waybar/scripts/cava_wrapper.sh | while IFS= read -r line; do
    echo "[ $line ]"
done
