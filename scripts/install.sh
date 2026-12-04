#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "usage: sudo $0 <host>" >&2
  echo "  e.g. sudo $0 pc" >&2
  exit 1
fi

host=$1
repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)

if [ "$(id -u)" -ne 0 ]; then
  echo "error: run as root (sudo $0 "$host")" >&2
  exit 1
fi

echo "Partitioning and mounting the target disk at /mnt (this erases the disk)"
nix --extra-experimental-features "nix-command flakes" run 'github:nix-community/disko/v1.13.0#disko' -- \
  --mode destroy,format,mount \
  --yes-wipe-all-disks \
  --flake "$repo#$host"

echo "Installing nixosConfigurations.$host"
nixos-install \
  --flake "$repo#$host" \
  --root /mnt \
  --no-root-passwd \
  --no-channel-copy
