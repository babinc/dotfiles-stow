#!/usr/bin/env bash

# Terminate already running bar instances
killall -q polybar

# Wait until the processes have been shut down
while pgrep -u $UID -x polybar >/dev/null; do sleep 1; done

# Launch Polybar using the config location
polybar --config=/home/carman/.config/polybar/config.ini main 2>&1 | tee -a /tmp/polybar-carman.log & disown

echo "Polybar launched..."
