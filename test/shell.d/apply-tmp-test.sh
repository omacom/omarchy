#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if [[ -z ${APPLY_TMP_SANDBOX:-} ]]; then
  if unshare --user --map-root-user --mount true 2>/dev/null; then
    APPLY_TMP_SANDBOX=1 exec unshare --user --map-root-user --mount bash "$0"
  fi
  skip "no unprivileged user namespace; skipping /tmp on disk"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp"/{bin,etc/tmpfiles.d,etc/systemd/system}
touch "$test_tmp/etc/fstab"

# The real command, writing to a disposable /etc and /run. Only the btrfs
# volume is replaced, by a directory.
cat >"$test_tmp/bin/findmnt" <<'SH'
#!/bin/bash
echo '/dev/mapper/root[/@]'
SH
cat >"$test_tmp/bin/mount" <<'SH'
#!/bin/bash
[[ $* == "-t btrfs -o subvolid=5 /dev/mapper/root /run/omarchy-apply-tmp" ]]
SH
cat >"$test_tmp/bin/umount" <<'SH'
#!/bin/bash
stat -c %a "$1/@tmp" >"$TEST_TMP/mode"
rmdir "$1/@tmp"
SH
cat >"$test_tmp/bin/btrfs" <<'SH'
#!/bin/bash
mkdir "${@: -1}"
SH
chmod +x "$test_tmp"/bin/*
mount --bind "$test_tmp/etc" /etc
mount -t tmpfs tmpfs /run

apply() {
  TEST_TMP=$test_tmp PATH="$test_tmp/bin:$PATH" "$ROOT/bin/omarchy-apply-tmp"
}

unchanged() {
  local before
  before=$(</etc/fstab)
  [[ -z $(apply) && $(</etc/fstab) == "$before" ]] || fail "$1" "$(</etc/fstab)"
  pass "$1"
}

root_line='UUID=abc / btrfs rw,noatime,subvolid=256,compress=zstd:1,subvol=/@ 0 0'

printf '%s\ntmpfs /tmp tmpfs size=4G 0 0\n' "$root_line" >/etc/fstab
unchanged "a /tmp already in fstab is left alone"

echo 'UUID=abc / ext4 rw 0 1' >/etc/fstab
unchanged "a root that isn't btrfs is left alone"

echo "$root_line" >/etc/fstab
ln -s /dev/null /etc/systemd/system/tmp.mount
unchanged "a masked tmp.mount is left alone"
rm /etc/systemd/system/tmp.mount

[[ -n $(apply) ]] || fail "/tmp moves to disk"
[[ $(tail -n1 /etc/fstab) == $'UUID=abc\t/tmp\tbtrfs\trw,noatime,compress=zstd:1,nosuid,nodev,subvol=/@tmp\t0\t0' ]] ||
  fail "fstab mounts @tmp with the root's options" "$(</etc/fstab)"
[[ $(<"$test_tmp/mode") == 1777 ]] || fail "@tmp is world-writable and sticky"
pass "/tmp moves to disk with the root's options"
unchanged "a second run changes nothing"

# systemd-tmpfiles itself, on a copy of the root with the rule it now reads.
root=$test_tmp/root
mkdir -p "$root/tmp/build" "$root/tmp/new"
touch "$root/tmp/build/file"
systemd-tmpfiles --root="$root" --clean /etc/tmpfiles.d/tmp.conf 2>/dev/null
[[ -e $root/tmp/build/file ]] || fail "cleaning keeps recent temp files"
systemd-tmpfiles --root="$root" --create --remove --boot /etc/tmpfiles.d/tmp.conf 2>/dev/null
[[ -d $root/tmp && -z $(ls -A "$root/tmp") ]] || fail "booting empties /tmp" "$(ls -A "$root/tmp")"
pass "booting empties /tmp"
