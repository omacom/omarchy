#!/bin/bash

set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export HOME="$work/home" PATH="$work/bin:$ROOT/bin:$PATH"
mkdir -p "$HOME" "$work/bin"

cat >"$work/bin/lsblk" <<'SH'
#!/bin/bash
if [[ $1 == "-nro" ]]; then
  echo 'part sda1 ext4 /media/My\x20USB\x20Drive'
  echo 'part sda2 vfat /boot'
fi
SH
chmod +x "$work/bin/lsblk"
info=$(omarchy-drive-info /dev/sda)
[[ $info == "/dev/sda [ext4(/media/My USB Drive), vfat(/boot)]" ]] || fail "display spaces in mount paths" "$info"
pass "drive info displays spaces in mount paths"
