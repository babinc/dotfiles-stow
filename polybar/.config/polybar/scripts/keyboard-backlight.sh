#!/bin/bash
# Get keyboard backlight percentage

current=$(cat /sys/class/leds/smc::kbd_backlight/brightness 2>/dev/null || echo 0)
max=$(cat /sys/class/leds/smc::kbd_backlight/max_brightness 2>/dev/null || echo 255)

if [ "$max" -gt 0 ]; then
    percentage=$((current * 100 / max))
    echo "${percentage}%"
else
    echo "0%"
fi
