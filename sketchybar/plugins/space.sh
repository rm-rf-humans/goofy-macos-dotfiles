#!/bin/sh

# The $SELECTED variable is available for space components and indicates if
# the space invoking this script (with name: $NAME) is currently selected:
# https://felixkratz.github.io/SketchyBar/config/components#space----associate-mission-control-spaces-with-an-item

# Instead of a filled rectangle, draw a thin underline for the selected space
if [ "$SELECTED" = "on" ] || [ "$SELECTED" = "true" ] || [ "$SELECTED" = "1" ]; then
  sketchybar --set "$NAME" background.drawing=on \
                         background.color=0xffffffff \
                         background.height=2 \
                         background.y_offset=-10 \
                         background.corner_radius=0 \
                         background.border_width=0
else
  sketchybar --set "$NAME" background.drawing=off
fi
