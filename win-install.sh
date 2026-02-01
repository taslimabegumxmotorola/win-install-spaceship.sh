#!/bin/bash
set -e
URL="https://pub-9a673eab24524f43a0e6774c2e3ec306.r2.dev/Windows2022.gz"
DISK="/dev/vda"

curl -L "$URL" | gunzip | dd of="$DISK" bs=4M status=progress oflag=direct conv=fsync
sync
reboot -f
