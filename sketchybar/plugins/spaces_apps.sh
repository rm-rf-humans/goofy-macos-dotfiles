#!/bin/bash

# Map app names to sketchybar-app-font ligatures
app_icon() {
  case "$1" in
    "Safari") echo ":safari:";;
    "Google Chrome"|"Chromium"|"Arc") echo ":google_chrome:";;
    "LibreWolf") echo ":firefox:";;
    "Microsoft Edge"|"Edge") echo ":microsoft_edge:";;
    "Terminal"|"WezTerm"|"Alacritty"|"iTerm"|"iTerm2") echo ":terminal:";;
    "Kitty"|"kitty") echo ":terminal:";;
    "Code"|"Visual Studio Code"|"VSCodium") echo ":code:";;
    "Xcode") echo ":xcode:";;
    "Finder") echo ":finder:";;
    "Messages") echo ":messages:";;
    "Slack") echo ":slack:";;
    "Discord"|"Vesktop") echo ":discord:";;
    "Mail"|"Spark"|"Outlook") echo ":mail:";;
    "Calendar"|"Fantastical") echo ":calendar:";;
    "Notes"|"Apple Notes") echo ":notes:";;
    "Reminders") echo ":reminders:";;
    "Music"|"Spotify") echo ":music:";;
    "WhatsApp"|"‎WhatsApp") echo ":whats_app:";;
    # Some releases of sketchybar-app-font miss :cursor:, use :code: as a custom fallback
    "Cursor") echo ":code:";;
    "Photos") echo ":photos:";;
    "Preview") echo ":pdf:";;
    "System Settings"|"System Preferences") echo ":gear:";;
    *) echo ":default:";;
  esac
}

# Iterate spaces and set labels for space.N with icons of running apps
spaces=$(yabai -m query --spaces | jq -r '.[].index')

for space in $spaces; do
  # Skip spaces that have no corresponding SketchyBar item (e.g., indexes beyond configured items)
  if ! sketchybar --query space.$space >/dev/null 2>&1; then
    continue
  fi
  # Collect apps on the space (unique, keep order of appearance)
  apps=$(yabai -m query --windows --space $space | jq -r '.[].app' | awk '!seen[$0]++')

  icons=""
  while IFS= read -r app; do
    [ -z "$app" ] && continue
    icons+="$(app_icon "$app") "
  done <<< "$apps"

  icons=$(echo "$icons" | sed 's/[[:space:]]*$//')

  # Set only icons as label next to the numeric icon
  sketchybar --set space.$space label="$icons"
done

