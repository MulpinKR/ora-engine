# i3lock blurred screen script
#!/bin/bash

# Take a screenshot
scrot /tmp/screen_locked.png

# Blur the screenshot
convert /tmp/screen_locked.png -blur 0x8 /tmp/screen_locked_blur.png

# Lock the screen with the blurred image
i3lock -i /tmp/screen_locked_blur.png -c 1a1b26 -t -e

# Remove the temporary files
rm /tmp/screen_locked.png /tmp/screen_locked_blur.png
