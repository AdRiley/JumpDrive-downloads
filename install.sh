#!/bin/sh
# Installs JumpDrive on a Raspberry Pi. It keeps itself up to date after that.
set -e
from="https://raw.githubusercontent.com/AdRiley/JumpDrive-downloads/main"
from="${JUMPDRIVE_DOWNLOADS:-$from}"
folder="$(mktemp -d)"
trap 'rm -rf "$folder"' EXIT
echo "Downloading JumpDrive. This can take a minute."
for file in engine-6b1d9928d.tar.gz game-33.tar.gz; do
	curl -fsSL "$from/$file" -o "$folder/$file"
	tar -C "$folder" -xzf "$folder/$file"
done
sh "$folder/JumpDrive/install.sh"
