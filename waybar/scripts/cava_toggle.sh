#!/bin/bash
FLAG="/tmp/cava_active"
if [ -f "$FLAG" ]; then
    rm "$FLAG"
    pkill -f "cava_waybar" 2>/dev/null || true
else
    touch "$FLAG"
fi
