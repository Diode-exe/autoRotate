#!/bin/sh
# Auto-rotate script for ThinkPad (Debian 13)

# 1. Force the script to find the X11 security cookie
export DISPLAY=:0
export XAUTHORITY=/home/rohan/.Xauthority

# 2. Define the ThinkPad device names (from your xinput list)
FINGER="Wacom Pen and multitouch sensor Finger touch"
STYLUS="Wacom Pen and multitouch sensor Pen stylus"
ERASER="Wacom Pen and multitouch sensor Pen eraser"
DISPLAY_NAME="eDP-1"

# 3. Mapping function
map_inputs() {
    xinput map-to-output "$FINGER" "$DISPLAY_NAME"
    xinput map-to-output "$STYLUS" "$DISPLAY_NAME"
    xinput map-to-output "$ERASER" "$DISPLAY_NAME"
}

# 4. Monitor and react
monitor-sensor | while read -r line; do
    case "$line" in
        *orientation\ changed:\ normal*)
            xrandr --output "$DISPLAY_NAME" --rotate normal
            map_inputs ;;
        *orientation\ changed:\ left-up*)
            xrandr --output "$DISPLAY_NAME" --rotate left
            map_inputs ;;
        *orientation\ changed:\ right-up*)
            xrandr --output "$DISPLAY_NAME" --rotate right
            map_inputs ;;
        *orientation\ changed:\ bottom-up*)
            xrandr --output "$DISPLAY_NAME" --rotate inverted
            map_inputs ;;
    esac
done