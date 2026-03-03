# autoRotate

An auto rotate script for ThinkPads

## Usage

1. Navigate to path/to/autoRotate
2. Run `sudo ./auto-rotate.sh` for terminal output or `sudo ./auto-rotate.sh &` to run in the background
3. To stop the script, run `sudo pkill -f auto-rotate.sh`

## Requirements

- `xrandr` for screen rotation
- `iio-sensor-proxy` for detecting device orientation

## Tested on

- ThinkPad X390 with XFCE and Debian 12
