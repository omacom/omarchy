#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if [[ -z ${DISK_TMP_SANDBOX:-} ]]; then
  if unshare --user --map-root-user --mount true 2>/dev/null; then
    DISK_TMP_SANDBOX=1 exec unshare --user --map-root-user --mount bash "$0"
  fi
  skip "no unprivileged user namespace; skipping omarchy disk tmp"
  exit 0
fi

test_tmp=$(mktemp -d)
scratch_node=$test_tmp/omarchytest0
cleanup() {
  # Drop every bind before removing the tree: the binds pin real directories
  # (/etc, the device node), and removing through them would hit the real files.
  umount /usr/local/bin 2>/dev/null || true
  umount /etc 2>/dev/null || true
  umount /run 2>/dev/null || true
  umount "$scratch_node" 2>/dev/null || true
  rm -rf "$test_tmp"
}
trap cleanup EXIT
mkdir -p "$test_tmp"/{etc,mockbin,top-root,top-scratch}

# The command pins PATH to the system directories when root, and /usr/local/bin
# comes first in that list: binding the mocks there shadows only them, and
# every other tool keeps resolving to the real /usr/bin.
cat > "$test_tmp/mockbin/findmnt" <<'SH'
#!/bin/bash
case "$*" in
  "-no SOURCE /") echo '/dev/mapper/root[/@]' ;;
  "-no FSTYPE /") echo "btrfs" ;;
  "-no UUID /") echo "root-uuid-1111" ;;
  *) exit 1 ;;
esac
SH

cat > "$test_tmp/mockbin/blkid" <<'SH'
#!/bin/bash
# blkid -o value -s TYPE|UUID DEVICE, answered from the devices fixture:
# one "path type uuid topdir" line per device.
key=$4 dev=$5
while read -r path type uuid topdir; do
  [[ $path == $dev ]] || continue
  case $key in
    TYPE) echo "$type" ;;
    UUID) echo "$uuid" ;;
  esac
  exit 0
done < "$TEST_TMP/devices"
exit 2
SH

cat > "$test_tmp/mockbin/mount" <<'SH'
#!/bin/bash
# mount -o subvolid=5 DEVICE TOP: bind the fixture's top-level directory.
dev=$3 top=$4
topdir=$(awk -v d="$dev" '$1 == d { print $4 }' "$TEST_TMP/devices")
[[ -n $topdir ]] || exit 1
exec /usr/bin/mount --bind "$topdir" "$top"
SH

cat > "$test_tmp/mockbin/btrfs" <<'SH'
#!/bin/bash
# btrfs [-q] subvolume show|create|delete PATH, against the fixture dirs.
[[ $1 == "-q" ]] && shift
case "$1 $2" in
  "subvolume show") [[ -e ${@: -1}/.subvol ]] ;;
  "subvolume create") mkdir -p "${@: -1}" && : > "${@: -1}/.subvol" ;;
  "subvolume delete") rm -r "${@: -1}" ;;
  *) exit 1 ;;
esac
SH
chmod +x "$test_tmp/mockbin"/{findmnt,blkid,mount,btrfs}

# A disposable /etc (fstab) and /run (the top-level mount point).
mount --bind "$test_tmp/etc" /etc
mount -t tmpfs tmpfs /run

# A block device node for the explicit-DEVICE invocations; [[ -b ]] stats it,
# and blkid/mount above are mocks, so no real device is ever touched.
source_dev=$(find /dev -type b -print -quit 2>/dev/null || true)
have_device=0
if [[ -n $source_dev ]]; then
  : > "$scratch_node"
  if mount --bind "$source_dev" "$scratch_node" 2>/dev/null && [[ -b $scratch_node ]]; then
    have_device=1
  fi
fi

# The mocks go over /usr/local/bin last so the setup above used the real tools.
mount --bind "$test_tmp/mockbin" /usr/local/bin

root_line='UUID=root-uuid-1111 / btrfs rw,noatime,compress=zstd:1,subvol=/@ 0 0'
apply_tmp_entry=$'UUID=root-uuid-1111\t/tmp\tbtrfs\trw,compress=zstd:1,relatime,nosuid,nodev,subvol=/@tmp\t0\t0'
root_options='rw,noatime,compress=zstd:1,ssd,discard=async,space_cache=v2,subvol=/@tmp,nosuid,nodev'
scratch_options='rw,noatime,nosuid,nodev,nofail,x-systemd.before=local-fs.target,x-systemd.device-timeout=10s,subvol=/@tmp'

write_devices() {
  local scratch_type=${1:-btrfs}
  printf '/dev/mapper/root btrfs root-uuid-1111 %s\n' "$test_tmp/top-root" > "$test_tmp/devices"
  printf '%s %s scratch-uuid-2222 %s\n' "$scratch_node" "$scratch_type" "$test_tmp/top-scratch" >> "$test_tmp/devices"
}

reset_fixture() {
  find "$test_tmp/etc" -mindepth 1 -delete
  rm -rf "$test_tmp/top-root" "$test_tmp/top-scratch"
  mkdir -p "$test_tmp/top-root" "$test_tmp/top-scratch"
  printf '%s\n' "$root_line" > "$test_tmp/etc/fstab"
  write_devices
}

run_disk_tmp() {
  local status=0
  out=$(TEST_TMP=$test_tmp "$ROOT/bin/omarchy-disk-tmp" "$@" 2>&1) || status=$?
  return $status
}

fstab_tmp_line() {
  awk '$1 !~ /^#/ && $2 == "/tmp" { print }' "$test_tmp/etc/fstab"
}

expected_tmp_line() {
  printf 'UUID=%s\t/tmp\tbtrfs\t%s\t0\t0' "$1" "$2"
}

# A /tmp entry that is not omarchy's own @tmp entry is the user's own setup.
reset_fixture
printf '%s\ntmpfs /tmp tmpfs size=4G 0 0\n' "$root_line" > "$test_tmp/etc/fstab"
before=$(cat "$test_tmp/etc/fstab")
run_disk_tmp || fail "a foreign /tmp entry exits cleanly" "$out"
[[ $out == *"already has an fstab entry"* ]] || fail "a foreign /tmp entry says nothing to do" "$out"
[[ $(cat "$test_tmp/etc/fstab") == "$before" && ! -e $test_tmp/top-root/@tmp ]] ||
  fail "a foreign /tmp entry changes nothing" "$(cat "$test_tmp/etc/fstab")"
pass "a foreign /tmp fstab entry is left alone"

# omarchy's own entry already on the requested device: idempotent no-op.
reset_fixture
printf '%s\n%s\n' "$root_line" "$apply_tmp_entry" > "$test_tmp/etc/fstab"
before=$(cat "$test_tmp/etc/fstab")
run_disk_tmp || fail "an entry already on the root disk exits cleanly" "$out"
[[ $out == *"already mounts @tmp from /dev/mapper/root"* ]] || fail "the no-op names the device" "$out"
[[ $(cat "$test_tmp/etc/fstab") == "$before" && ! -e $test_tmp/top-root/@tmp ]] ||
  fail "an entry already on the requested device changes nothing" "$(cat "$test_tmp/etc/fstab")"
pass "omarchy's own entry on the requested device is a no-op"

# The migration/fresh-install entry on the root disk must not stop an explicit
# scratch disk: the entry moves, and the scratch subvolume is created.
if (( have_device )); then
  reset_fixture
  printf '%s\n%s\n' "$root_line" "$apply_tmp_entry" > "$test_tmp/etc/fstab"
  run_disk_tmp "$scratch_node" || fail "moving omarchy's entry to a scratch disk succeeds" "$out"
  [[ $(fstab_tmp_line) == "$(expected_tmp_line scratch-uuid-2222 "$scratch_options")" ]] ||
    fail "the moved entry points at the scratch disk" "$(fstab_tmp_line)"
  [[ $(grep -c $'\t/tmp\t' "$test_tmp/etc/fstab") == 1 ]] || fail "the move leaves a single /tmp entry" "$(cat "$test_tmp/etc/fstab")"
  grep -qF "$root_line" "$test_tmp/etc/fstab" || fail "the move keeps the root entry" "$(cat "$test_tmp/etc/fstab")"
  [[ -e $test_tmp/top-scratch/@tmp/.subvol ]] || fail "the scratch @tmp subvolume is created"
  [[ $(getfattr --only-values -n user.omarchy.tmp "$test_tmp/top-scratch/@tmp" 2>/dev/null) == "1" ]] ||
    fail "the scratch @tmp carries omarchy's tag"
  [[ $(stat -c %a "$test_tmp/top-scratch/@tmp") == 1777 ]] || fail "the scratch @tmp is mode 1777"
  [[ $out == *"previous @tmp on UUID=root-uuid-1111"* ]] || fail "the move mentions the previous subvolume" "$out"
  pass "omarchy's own entry moves to an explicit scratch disk"

  before=$(cat "$test_tmp/etc/fstab")
  run_disk_tmp "$scratch_node" || fail "re-running the move exits cleanly" "$out"
  [[ $out == *"already mounts @tmp from $scratch_node"* && $(cat "$test_tmp/etc/fstab") == "$before" ]] ||
    fail "re-running the move is a no-op" "$out"
  pass "a moved entry is idempotent on re-run"

  # A fresh machine with no /tmp entry at all: create on the scratch disk.
  reset_fixture
  run_disk_tmp "$scratch_node" || fail "creating on a scratch disk succeeds" "$out"
  [[ $(fstab_tmp_line) == "$(expected_tmp_line scratch-uuid-2222 "$scratch_options")" ]] ||
    fail "the new entry points at the scratch disk" "$(fstab_tmp_line)"
  [[ -e $test_tmp/top-scratch/@tmp/.subvol &&
    $(getfattr --only-values -n user.omarchy.tmp "$test_tmp/top-scratch/@tmp" 2>/dev/null) == "1" &&
    $(stat -c %a "$test_tmp/top-scratch/@tmp") == 1777 ]] || fail "a fresh scratch @tmp is created, tagged and 1777"
  pass "a scratch disk with no entry gets a tagged @tmp and an entry"

  # An interrupted creation (here: a failed ownership tag) must not publish an
  # untagged @tmp: the name stays free and a retry succeeds.
  reset_fixture
  printf '#!/bin/bash\nexit 28\n' > "$test_tmp/mockbin/setfattr"
  chmod +x "$test_tmp/mockbin/setfattr"
  before=$(cat "$test_tmp/etc/fstab")
  if run_disk_tmp "$scratch_node"; then fail "a failed tag must stop the setup"; fi
  [[ ! -e $test_tmp/top-scratch/@tmp && $(cat "$test_tmp/etc/fstab") == "$before" ]] ||
    fail "a failed tag must leave @tmp free for retry" "$(ls -A "$test_tmp/top-scratch")"
  [[ -z $(ls -A "$test_tmp/top-scratch") ]] || fail "a failed tag cleans up its staging dir" "$(ls -A "$test_tmp/top-scratch")"
  rm "$test_tmp/mockbin/setfattr"
  run_disk_tmp "$scratch_node" || fail "retrying after a failed tag succeeds" "$out"
  [[ $(getfattr --only-values -n user.omarchy.tmp "$test_tmp/top-scratch/@tmp" 2>/dev/null) == "1" &&
    $(stat -c %a "$test_tmp/top-scratch/@tmp") == 1777 ]] || fail "the retry installs a tagged 1777 subvolume"
  [[ $(fstab_tmp_line) == "$(expected_tmp_line scratch-uuid-2222 "$scratch_options")" ]] ||
    fail "the retry writes the entry" "$(fstab_tmp_line)"
  pass "a failed ownership tag leaves @tmp free for retry"

  # An existing @tmp without omarchy's tag may belong to another installation.
  reset_fixture
  mkdir -p "$test_tmp/top-scratch/@tmp"
  : > "$test_tmp/top-scratch/@tmp/.subvol"
  : > "$test_tmp/top-scratch/@tmp/foreign-file"
  before=$(cat "$test_tmp/etc/fstab")
  if run_disk_tmp "$scratch_node"; then fail "an untagged @tmp is refused"; fi
  [[ $out == *"user.omarchy.tmp"* ]] || fail "the refusal explains the tag" "$out"
  [[ $(cat "$test_tmp/etc/fstab") == "$before" && -e $test_tmp/top-scratch/@tmp/foreign-file ]] ||
    fail "a refused @tmp leaves fstab and the subvolume untouched"
  pass "an untagged existing @tmp is refused, not adopted"

  # An existing tagged @tmp is omarchy's own: adopt it, don't recreate it.
  reset_fixture
  mkdir -p "$test_tmp/top-scratch/@tmp"
  : > "$test_tmp/top-scratch/@tmp/.subvol"
  : > "$test_tmp/top-scratch/@tmp/keepme"
  setfattr -n user.omarchy.tmp -v 1 "$test_tmp/top-scratch/@tmp"
  run_disk_tmp "$scratch_node" || fail "adopting a tagged @tmp succeeds" "$out"
  [[ -e $test_tmp/top-scratch/@tmp/keepme ]] || fail "a tagged @tmp is adopted, not recreated"
  [[ $(stat -c %a "$test_tmp/top-scratch/@tmp") == 1777 ]] || fail "an adopted @tmp is mode 1777"
  [[ $(fstab_tmp_line) == "$(expected_tmp_line scratch-uuid-2222 "$scratch_options")" ]] ||
    fail "adoption still writes the entry" "$(fstab_tmp_line)"
  pass "a tagged existing @tmp is adopted as-is"

  # Device validation still happens before anything is written.
  reset_fixture
  write_devices ext4
  if run_disk_tmp "$scratch_node"; then fail "a non-btrfs device is refused"; fi
  [[ $out == *"is not btrfs"* ]] || fail "the refusal names the filesystem" "$out"
  [[ ! -e $test_tmp/top-scratch/@tmp && -z $(fstab_tmp_line) ]] || fail "a refused device changes nothing"
  pass "a non-btrfs device is refused"

  : > "$test_tmp/not-a-device"
  if run_disk_tmp "$test_tmp/not-a-device"; then fail "a non-block-device is refused"; fi
  [[ $out == *"is not a block device"* ]] || fail "the refusal names the device" "$out"
  pass "a non-block-device argument is refused"
else
  skip "no block device node to bind; skipping explicit-DEVICE cases"
fi

# The default invocation creates on the root disk when no entry exists.
reset_fixture
run_disk_tmp || fail "creating on the root disk succeeds" "$out"
[[ $(fstab_tmp_line) == "$(expected_tmp_line root-uuid-1111 "$root_options")" ]] ||
  fail "the default entry points at the root disk" "$(fstab_tmp_line)"
[[ -e $test_tmp/top-root/@tmp/.subvol &&
  $(getfattr --only-values -n user.omarchy.tmp "$test_tmp/top-root/@tmp" 2>/dev/null) == "1" &&
  $(stat -c %a "$test_tmp/top-root/@tmp") == 1777 ]] || fail "a fresh root @tmp is created, tagged and 1777"
pass "the default invocation creates a tagged @tmp on the root disk"
