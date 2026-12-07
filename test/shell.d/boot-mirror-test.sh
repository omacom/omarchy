#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

fake_bin="$test_tmp/bin"
mkdir -p "$fake_bin" "$test_tmp/disk/by-partuuid" "$test_tmp/primary" "$test_tmp/mirrors"
calls="$test_tmp/calls.log"
: >"$calls"
printf 'boot image\n' >"$test_tmp/primary/omarchy.efi"

primary_dev="$test_tmp/primary-dev"
mirror_dev="$test_tmp/mirror-dev"
other_dev="$test_tmp/other-dev"
touch "$primary_dev" "$mirror_dev" "$other_dev"
ln -s "$mirror_dev" "$test_tmp/disk/by-partuuid/abcd-1234"

cat >"$fake_bin/findmnt" <<STUB
#!/bin/bash
if [[ \$* == *"-no TARGET -S"* ]]; then
  echo "$test_tmp/primary"
elif [[ \$* == *"-no SOURCE --mountpoint"* ]]; then
  echo "\${MOUNTED_SOURCE:-$(readlink -f "$mirror_dev")}"
fi
exit 0
STUB

cat >"$fake_bin/lsblk" <<STUB
#!/bin/bash
case "\$*" in
  *"-dno PARTUUID $(readlink -f "$primary_dev")") echo PRIM-0001 ;;
  *"-dno PARTUUID $(readlink -f "$mirror_dev")") echo abcd-1234 ;;
  *"-dno PARTUUID"*) echo "" ;;
  *"-dno FSTYPE $(readlink -f "$mirror_dev")") echo vfat ;;
  *"-dnro SIZE,MODEL"*) echo "100G Disk" ;;
  *) exit 0 ;;
esac
STUB

cat >"$fake_bin/mount" <<'STUB'
#!/bin/bash
printf 'mount %s\n' "$*" >>"$TEST_LOG"
exit 0
STUB

cat >"$fake_bin/umount" <<'STUB'
#!/bin/bash
printf 'umount %s\n' "$*" >>"$TEST_LOG"
exit 0
STUB

cat >"$fake_bin/sync" <<'STUB'
#!/bin/bash
printf 'sync %s\n' "$*" >>"$TEST_LOG"
exit 0
STUB

cat >"$fake_bin/sudo" <<'STUB'
#!/bin/bash
exec "$@"
STUB
chmod +x "$fake_bin"/*

run() {
  TEST_LOG="$calls" PATH="$fake_bin:$PATH" OMARCHY_BOOT_MIRROR_TEST=1 \
    OMARCHY_BOOT_MIRRORS_CONF="$test_tmp/boot-mirrors.conf" \
    OMARCHY_BOOT_MIRROR_ROOT="$test_tmp/mirrors" \
    OMARCHY_BOOT_DISK_BY="$test_tmp/disk" \
    OMARCHY_BOOT_PRIMARY_ESP="$primary_dev" \
    bash "$ROOT/bin/omarchy-boot-mirror" "$@"
}

run add abcd-1234 >"$test_tmp/out" 2>&1 || fail "add records a mirror" "$(<"$test_tmp/out")"
grep -qx 'PARTUUID=abcd-1234' "$test_tmp/boot-mirrors.conf" || fail "add records a mirror" "$(cat "$test_tmp/boot-mirrors.conf")"
pass "add records a mirror"

run add abcd-1234 >"$test_tmp/out" 2>&1 && fail "adding the same mirror twice is refused"
pass "adding the same mirror twice is refused"

run list >"$test_tmp/out" 2>&1 || fail "list prints the mirrors"
cat "$test_tmp/out" >&2; grep -q "mirror abcd-1234" "$test_tmp/out" || fail "list prints the mirrors" "$(<"$test_tmp/out")"
pass "list prints the mirrors"

mkdir -p "$test_tmp/mirrors/abcd-1234"
printf 'stale\n' >"$test_tmp/mirrors/abcd-1234/stale.efi"
: >"$calls"
run sync >"$test_tmp/out" 2>&1 || fail "sync mirrors the primary ESP" "$(<"$test_tmp/out")"
[[ -f $test_tmp/mirrors/abcd-1234/omarchy.efi ]] || fail "the boot files are copied" "$(find "$test_tmp/mirrors/abcd-1234" -type f)"
[[ ! -e $test_tmp/mirrors/abcd-1234/stale.efi ]] || fail "the stale boot files are removed"
grep -q '^mount -t vfat' "$calls" || fail "the mirror is mounted while it is updated" "$(cat "$calls")"
grep -q '^umount ' "$calls" || fail "the mirror is unmounted afterwards" "$(cat "$calls")"
pass "sync mirrors the primary ESP"

# A mount that turns out to be another device never loses its files.
printf 'keep me\n' >"$test_tmp/mirrors/abcd-1234/keep.efi"
if MOUNTED_SOURCE="$other_dev" run sync >"$test_tmp/out" 2>&1; then
  fail "a mount from another device is refused"
fi
[[ -f $test_tmp/mirrors/abcd-1234/keep.efi ]] || fail "nothing is deleted on the wrong device"
pass "a mount from another device is refused"

run remove abcd-1234 >"$test_tmp/out" 2>&1 || fail "remove drops a mirror" "$(<"$test_tmp/out")"
! grep -q 'PARTUUID=abcd-1234' "$test_tmp/boot-mirrors.conf" || fail "remove drops a mirror" "$(cat "$test_tmp/boot-mirrors.conf")"
pass "remove drops a mirror"
