#!/bin/bash
INPUT_BAR="▁▂▃▄▅▆▇█"
BARS=10

CAVA_CONFIG=$(mktemp /tmp/cava_waybar_XXXXXX.ini)
trap "rm -f $CAVA_CONFIG" EXIT

cat > "$CAVA_CONFIG" << EOF
[general]
bars = $BARS
bar_width = 2
bar_spacing = 1
framerate = 60

[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 7
EOF

cava -p "$CAVA_CONFIG" | while IFS= read -r line; do
    output=""
    for (( i=0; i<${#line}; i++ )); do
        char="${line:$i:1}"
        if [[ "$char" =~ [0-9] ]]; then
            idx=$((char))
            output+="${INPUT_BAR:$idx:1}"
        fi
    done
    echo "$output"
done
