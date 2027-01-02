#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

hook="$ROOT/default/initcpio/hooks/omarchy-snapshot-overlay"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

cat >"$test_tmp/fstab" <<'EOF'
# Static information about the filesystems.
# UUID=1111 / btrfs rw,subvol=/@ 0 0
UUID=1111	/	btrfs	rw,relatime,compress=zstd:3,ssd,space_cache=v2,subvol=/@	0 0
UUID=1111	/home	btrfs	rw,relatime,compress=zstd:3,subvol=/@home	0 0
UUID=2222	/boot	vfat	rw,relatime,fmask=0022	0 2
EOF

cat >"$test_tmp/expected" <<'EOF'
# Static information about the filesystems.
# UUID=1111 / btrfs rw,subvol=/@ 0 0
omarchy-snapshot / overlay rw 0 0
UUID=1111	/home	btrfs	rw,relatime,compress=zstd:3,subvol=/@home	0 0
UUID=2222	/boot	vfat	rw,relatime,fmask=0022	0 2
EOF

# A snapshot boot's / is the overlay, so systemd-remount-fs must not hand it
# the btrfs options of the fstab root line: the overlay refuses them.
actual=$(bash -c '. "$1"; omarchy_snapshot_fstab "$2"' _ "$hook" "$test_tmp/fstab" 2>&1) ||
  fail "snapshot overlay rewrites the fstab root line" "$actual"
[[ $actual == "$(<"$test_tmp/expected")" ]] ||
  fail "snapshot overlay rewrites the fstab root line" "$actual"
pass "snapshot overlay rewrites the fstab root line"

# The initramfs runs the hook under busybox ash, with busybox's awk.
busybox=/usr/lib/initcpio/busybox
if [[ -x $busybox ]]; then
  mkdir -p "$test_tmp/bb"
  ln -s "$busybox" "$test_tmp/bb/awk"
  actual=$(PATH="$test_tmp/bb" "$busybox" ash -c '. "$1"; omarchy_snapshot_fstab "$2"' _ "$hook" "$test_tmp/fstab" 2>&1) ||
    fail "snapshot overlay rewrites the fstab root line under busybox" "$actual"
  [[ $actual == "$(<"$test_tmp/expected")" ]] ||
    fail "snapshot overlay rewrites the fstab root line under busybox" "$actual"
  pass "snapshot overlay rewrites the fstab root line under busybox"
else
  skip "$busybox not found; skipping the snapshot overlay fstab rewrite under busybox"
fi
