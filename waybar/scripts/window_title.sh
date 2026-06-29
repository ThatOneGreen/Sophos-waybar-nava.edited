#!/bin/bash
title=$(hyprctl activewindow -j 2>/dev/null | jq -r '.title // empty' 2>/dev/null)
if [ -z "$title" ]; then
    echo "Desktop"
else
    echo "$title"
fi
