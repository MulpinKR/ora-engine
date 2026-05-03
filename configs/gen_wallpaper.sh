#!/bin/bash
# Generate a nice gradient wallpaper for the rice
# Requires: imagemagick

convert -size 1920x1080 \
    gradient:"#1a1b26"-"#24283b" \
    -fill "#d65d0e" -draw "rectangle 0,900 1920,1080" \
    -fill "#fe8019" -draw "rectangle 0,900 10,1080" \
    ~/.config/i3/wallpaper.png

echo "Wallpaper generated at ~/.config/i3/wallpaper.png"
