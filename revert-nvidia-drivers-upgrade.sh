#!/bin/bash -eu

grep "$(date '+%Y-%m-%d')" /var/log/pacman.log | grep '\[ALPM\] upgrade'

while [[ -z "$VERS" ]]; do
  read -rp "Enter the version number to revert to: " VERS
done

curl -fsSLO "https://archive.archlinux.org/packages/n/nvidia-utils-${VERS}-x86_64.pkg.tar.zst"
curl -fsSLO "https://archive.archlinux.org/packages/n/nvidia-open-dkms-${VERS}-x86_64.pkg.tar.zst"
curl -fsSLO "https://archive.archlinux.org/packages/n/lib32-nvidia-utils-${VERS}-x86_64.pkg.tar.zst"
curl -fsSLO "https://archive.archlinux.org/packages/n/opencl-nvidia-${VERS}-x86_64.pkg.tar.zst"

sudo pacman -U ./nvidia-utils-${VERS}-x86_64.pkg.tar.zst ./nvidia-open-dkms-${VERS}-x86_64.pkg.tar.zst ./lib32-nvidia-utils-${VERS}-x86_64.pkg.tar.zst ./opencl-nvidia-${VERS}-x86_64.pkg.tar.zst

rm -f nvidia-utils-${VERS}-x86_64.pkg.tar.zst nvidia-open-dkms-${VERS}-x86_64.pkg.tar.zst lib32-nvidia-utils-${VERS}-x86_64.pkg.tar.zst opencl-nvidia-${VERS}-x86_64.pkg.tar.zst
