#!/bin/bash
STATE_FILE="$HOME/.config/i3/.kb_layout"
LAYOUTS=("us" "ru" "ua")
VARIANTS=("" "winkeys" "")

if [ -f "$STATE_FILE" ]; then
    CURRENT_IDX=$(cat "$STATE_FILE")
else
    CURRENT_IDX=0
fi

NEXT_IDX=$(( (CURRENT_IDX + 1) % ${#LAYOUTS[@]} ))
NEXT_LAYOUT="${LAYOUTS[$NEXT_IDX]}"
NEXT_VARIANT="${VARIANTS[$NEXT_IDX]}"

if [ -z "$NEXT_VARIANT" ]; then
    setxkbmap "$NEXT_LAYOUT"
else
    setxkbmap -layout "$NEXT_LAYOUT" -variant "$NEXT_VARIANT"
fi

echo "$NEXT_IDX" > "$STATE_FILE"

case "$NEXT_LAYOUT" in
    us) notify-send -t 1500 "Keyboard" "🇺🇸 US" -i input-keyboard ;;
    ru) notify-send -t 1500 "Keyboard" "🇷🇺 RU" -i input-keyboard ;;
    ua) notify-send -t 1500 "Keyboard" "🇺🇦 UA" -i input-keyboard ;;
esac
