#!/bin/bash

SCRIPT_PATH=$(pwd)

bash $SCRIPT_PATH/hypr/.config/hypr/scripts/intel-udev.sh
bash $SCRIPT_PATH/hypr/.config/hypr/scripts/nvidia-udev.sh

sudo udevadm control --reload-rules
sudo udevadm trigger