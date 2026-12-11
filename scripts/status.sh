#!/usr/bin/env bash
set -euo pipefail
adb="${ADB:-adb}"
"$adb" shell 'getprop ro.board.platform; getprop ro.boot.product.hardware.sku; uname -r'
