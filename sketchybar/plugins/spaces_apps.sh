#!/bin/bash

# Get all spaces
spaces=$(yabai -m query --spaces | jq -r '.[].index')

# Start building the label
label=""

for space in $spaces; do
    # Get windows in this space
    windows=$(yabai -m query --windows --space $space | jq -r '.[].app' | tr '\n' ' ')
    
    # Get focused space indicator
    focused=$(yabai -m query --spaces --space $space | jq -r '.focused')
    if [ "$focused" = "1" ]; then
        label+="[$space: $windows] "
    else
        label+="$space:$windows "
    fi
done

# Set SketchyBar label
sketchybar --set $NAME label="$label"

