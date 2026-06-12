#!/bin/bash

SYMLINK_NAME="intel-igpu"
RULE_PATH="/etc/udev/rules.d/$SYMLINK_NAME-dev-path.rules"
GPU_ID=$(lspci -d ::0300 | awk '/Intel/ {print $1; exit}')
UDEV_RULE="$(cat <<EOF
KERNEL=="card*", \
KERNELS=="0000:$GPU_ID", \
SUBSYSTEM=="drm", \
SUBSYSTEMS=="pci", \
SYMLINK+="dri/$SYMLINK_NAME"
EOF
)"

echo "$UDEV_RULE" | sudo tee "$RULE_PATH"