set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "usage: sudo $0 <host> <device>" >&2
  echo "  e.g. sudo $0 pc /dev/nvme0n1" >&2
  exit 1
fi

host=$1
device=$2
repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)

if [ "$(id -u)" -ne 0 ]; then
  echo "error: run as root (sudo $0 "$host" "$device")" >&2
  exit 1
fi

if [ ! -b "$device" ]; then
  echo "error: $device is not a block device" >&2
  exit 1
fi

echo "Installing nixosConfigurations.$host to $device (this erases the disk)"
exec nix --extra-experimental-features "nix-command flakes" run 'github:nix-community/disko/v1.13.0#disko-install' -- \
  --flake "$repo#$host" \
  --disk main "$device" \
  --write-efi-boot-entries
