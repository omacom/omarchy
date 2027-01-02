#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if [[ -z ${FINISH_SANDBOX:-} ]]; then
  if unshare --user --map-root-user --mount true 2>/dev/null; then
    FINISH_SANDBOX=1 exec unshare --user --map-root-user --mount bash "$0"
  fi
  skip "no unprivileged user namespace; skipping factory reset finish"
  exit 0
fi

test_tmp=$(mktemp -d)
snapshots_bound=0
scratch_node=$test_tmp/omarchytest0
cleanup() {
  # Drop every bind before removing the tree: the binds pin real directories
  # (/etc, /var/lib, /.snapshots, the device node), and removing through them
  # would hit the real files. The degraded scrub below only ever sees these
  # fixtures.
  umount /run/omarchy-system-factory-reset-finish-top 2>/dev/null || true
  umount /run/omarchy-system-factory-reset-finish-scratch-top 2>/dev/null || true
  umount /etc 2>/dev/null || true
  umount /var/lib 2>/dev/null || true
  if (( snapshots_bound )); then umount /.snapshots 2>/dev/null || true; fi
  umount "$scratch_node" 2>/dev/null || true
  umount /run 2>/dev/null || true
  rm -rf "$test_tmp"
}
trap cleanup EXIT
mkdir -p "$test_tmp"/{bin,etc,varlib,snapshots,top,scratch-top}
: > "$test_tmp/snapshots/.subvol"

# Disposable /etc, /var/lib, /.snapshots and /run: the worker scrubs accounts
# and machine identity on a degraded reset, and none of that may touch the
# real system.
mount --bind "$test_tmp/etc" /etc
mount --bind "$test_tmp/varlib" /var/lib
if [[ -d /.snapshots ]]; then
  mount --bind "$test_tmp/snapshots" /.snapshots
  snapshots_bound=1
fi
mount -t tmpfs tmpfs /run

cat > "$test_tmp/bin/findmnt" <<'SH'
#!/bin/bash
echo '/dev/mapper/root[/@]'
SH

cat > "$test_tmp/bin/mount" <<'SH'
#!/bin/bash
# mount -o subvolid=5 DEVICE TOP: bind the device's fixture top level at TOP.
# $TEST_TMP/devices maps a device token to its top-level directory; an
# unmapped device (the root) gets the default top level.
dev=${@: -2:1}
topdir=$(awk -v d="$dev" '$1 == d { print $2; exit }' "$TEST_TMP/devices" 2>/dev/null || true)
[[ -n $topdir ]] || topdir=$TEST_TMP/top
exec /usr/bin/mount --bind "$topdir" "${@: -1}"
SH

cat > "$test_tmp/bin/btrfs" <<'SH'
#!/bin/bash
case "$1 $2" in
  "subvolume show") [[ -e ${@: -1}/.subvol ]] ;;
  "subvolume create") mkdir -p "${@: -1}" && : > "${@: -1}/.subvol" ;;
  "subvolume delete") [[ ! -e $TEST_TMP/fail-delete ]] && rm -rf "${@: -1}" || exit 1 ;;
  "subvolume list") : ;;
  *) exit 1 ;;
esac
SH

cat > "$test_tmp/bin/fstrim" <<'SH'
#!/bin/bash
# Never trim the real filesystems from a test.
:
SH

cat > "$test_tmp/bin/userdel" <<'SH'
#!/bin/bash
echo "$*" >> "$TEST_TMP/userdel-calls"
SH
chmod +x "$test_tmp/bin"/*

# A block device node for the scratch-disk scenarios; [[ -b ]] stats it, and
# mount/btrfs above are mocks, so no real device is ever touched.
source_dev=$(find /dev -type b -print -quit 2>/dev/null || true)
have_device=0
if [[ -n $source_dev ]]; then
  : > "$scratch_node"
  if mount --bind "$source_dev" "$scratch_node" 2>/dev/null && [[ -b $scratch_node ]]; then
    have_device=1
  fi
fi

reset_fixture() {
  find "$test_tmp/etc" -mindepth 1 -delete
  find "$test_tmp/varlib" -mindepth 1 -delete
  rm -rf "$test_tmp/top" "$test_tmp/scratch-top" "$test_tmp/userdel-calls" "$test_tmp/devices" "$test_tmp/fail-delete"
  mkdir -p "$test_tmp/top" "$test_tmp/scratch-top" "$test_tmp/varlib/omarchy/provisioning" "$test_tmp/etc/systemd/system"
  printf 'root:x:0:0:root:/root:/bin/bash\n' > "$test_tmp/etc/passwd"
  : > "$test_tmp/etc/machine-id"
  : > "$test_tmp/varlib/omarchy/provisioning/wipe-pending"
}

run_finish() {
  local status=0
  out=$(TEST_TMP=$test_tmp PATH="$test_tmp/bin:$PATH" "$ROOT/bin/omarchy-system-factory-reset-finish" 2>&1) || status=$?
  return $status
}

tag_of() {
  getfattr --only-values -n user.omarchy.tmp "$1" 2>/dev/null || true
}

# A full reset staged by the current omarchy-system-factory-reset already
# exchanged a fresh tagged @tmp into place (retire_tmp); the worker must leave
# it alone, and the @omarchy-old-* loop takes the retired one.
reset_fixture
top=$test_tmp/top
mkdir -p "$top/@home" "$top/@log" "$top/@tmp" "$top/@omarchy-old-tmp-1"
touch "$top/@home/old-home" "$top/@log/old-log" "$top/@tmp/.subvol" "$top/@tmp/staged-fresh"
touch "$top/@omarchy-old-tmp-1/.subvol" "$top/@omarchy-old-tmp-1/seller-temp"
setfattr -n user.omarchy.tmp -v 1 "$top/@tmp"
chmod 1777 "$top/@tmp"
run_finish || fail "a full reset finishes" "$out"
[[ -e $top/@tmp/staged-fresh ]] || fail "a full reset leaves the staged @tmp untouched" "$(ls -A "$top/@tmp")"
[[ $(tag_of "$top/@tmp") == "1" && $(stat -c %a "$top/@tmp") == 1777 ]] ||
  fail "a full reset keeps the staged @tmp's tag and mode"
[[ ! -e $top/@home/old-home && -e $top/@home/.subvol && ! -e $top/@log/old-log && -e $top/@log/.subvol ]] ||
  fail "@home and @log are still recreated" "$(ls -A "$top")"
[[ ! -e $top/@omarchy-old-tmp-1 ]] || fail "the retired @tmp goes with the @omarchy-old-* loop"
[[ ! -e $test_tmp/varlib/omarchy/provisioning/wipe-pending ]] || fail "the wipe is disarmed"
pass "a full reset leaves the staged tagged @tmp alone and deletes the retired one"

# An untagged @tmp belongs to another installation; retire_tmp left it alone
# when staging, so the worker must not delete it by name either.
reset_fixture
top=$test_tmp/top
mkdir -p "$top/@tmp"
touch "$top/@tmp/.subvol" "$top/@tmp/foreign-file"
run_finish || fail "a full reset with a foreign @tmp finishes" "$out"
[[ -e $top/@tmp/foreign-file && -z $(tag_of "$top/@tmp") ]] ||
  fail "an untagged @tmp survives the wipe untouched" "$(ls -A "$top/@tmp")"
pass "a full reset leaves an untagged @tmp alone"

# No @tmp at all: staging decided nothing needs one, so the worker invents none.
reset_fixture
run_finish || fail "a full reset without @tmp finishes" "$out"
[[ ! -e $test_tmp/top/@tmp ]] || fail "no @tmp is invented when staging left none"
pass "a full reset does not invent an @tmp"

# A degraded reset staged by an older Omarchy never ran retire_tmp, so the
# kept root's tagged @tmp still holds the seller's temp files: empty it, and
# stamp it again so a later reset can tell it is ours.
reset_fixture
printf 'seller:x:1000:1000:seller:/home/seller:/bin/bash\n' >> "$test_tmp/etc/passwd"
: > "$test_tmp/varlib/omarchy/provisioning/wipe-degraded"
top=$test_tmp/top
mkdir -p "$top/@tmp"
touch "$top/@tmp/.subvol" "$top/@tmp/seller-temp"
setfattr -n user.omarchy.tmp -v 1 "$top/@tmp"
chmod 1777 "$top/@tmp"
run_finish || fail "a degraded reset finishes" "$out"
[[ ! -e $top/@tmp/seller-temp && -e $top/@tmp/.subvol ]] || fail "a degraded reset empties the tagged @tmp" "$(ls -A "$top/@tmp")"
[[ $(tag_of "$top/@tmp") == "1" ]] || fail "a degraded reset re-tags the recreated @tmp"
[[ $(stat -c %a "$top/@tmp") == 1777 ]] || fail "a degraded reset restores mode 1777"
grep -q seller "$test_tmp/userdel-calls" || fail "the degraded scrub still runs" "$(cat "$test_tmp/userdel-calls" 2>/dev/null)"
[[ ! -e $test_tmp/varlib/omarchy/provisioning/wipe-degraded ]] || fail "the degraded wipe is disarmed"
pass "a degraded reset empties a tagged @tmp and stamps it again"

# Even on a degraded reset, an untagged @tmp is not ours to empty.
reset_fixture
: > "$test_tmp/varlib/omarchy/provisioning/wipe-degraded"
top=$test_tmp/top
mkdir -p "$top/@tmp"
touch "$top/@tmp/.subvol" "$top/@tmp/foreign-file"
run_finish || fail "a degraded reset with a foreign @tmp finishes" "$out"
[[ -e $top/@tmp/foreign-file ]] || fail "a degraded reset leaves an untagged @tmp alone" "$(ls -A "$top/@tmp")"
pass "a degraded reset leaves an untagged @tmp alone"

# A reset staged with /tmp on a secondary disk records that disk in
# tmp-scratch-devices (stage_scratch_tmp_wipe); the factory fstab predates the
# scratch entry, so the disk is unmounted on this boot and the worker deletes
# its tagged @tmp — the previous system's /tmp — outright.
if (( have_device )); then
  reset_fixture
  printf '%s\n' "$scratch_node" > "$test_tmp/varlib/omarchy/provisioning/tmp-scratch-devices"
  printf '%s %s\n' "$scratch_node" "$test_tmp/scratch-top" > "$test_tmp/devices"
  mkdir -p "$test_tmp/scratch-top/@tmp"
  touch "$test_tmp/scratch-top/@tmp/.subvol" "$test_tmp/scratch-top/@tmp/seller-temp"
  setfattr -n user.omarchy.tmp -v 1 "$test_tmp/scratch-top/@tmp"
  run_finish || fail "a full reset with a /tmp scratch disk finishes" "$out"
  [[ ! -e $test_tmp/scratch-top/@tmp ]] || fail "the scratch disk's tagged @tmp is deleted" "$(ls -A "$test_tmp/scratch-top")"
  [[ $out == *"deleting the previous system's /tmp subvolume"* ]] || fail "the scratch wipe is logged" "$out"
  [[ ! -e $test_tmp/varlib/omarchy/provisioning/tmp-scratch-devices && ! -e $test_tmp/varlib/omarchy/provisioning/wipe-pending ]] ||
    fail "the scratch wipe is disarmed"
  pass "a full reset wipes a tagged @tmp on the /tmp scratch disk"

  # An untagged @tmp on the scratch disk may belong to another installation
  # sharing the disk: not ours to delete, the way retire_tmp treats the root
  # top level.
  reset_fixture
  printf '%s\n' "$scratch_node" > "$test_tmp/varlib/omarchy/provisioning/tmp-scratch-devices"
  printf '%s %s\n' "$scratch_node" "$test_tmp/scratch-top" > "$test_tmp/devices"
  mkdir -p "$test_tmp/scratch-top/@tmp"
  touch "$test_tmp/scratch-top/@tmp/.subvol" "$test_tmp/scratch-top/@tmp/foreign-file"
  run_finish || fail "a full reset with a foreign scratch @tmp finishes" "$out"
  [[ -e $test_tmp/scratch-top/@tmp/foreign-file ]] || fail "an untagged scratch @tmp survives untouched" "$(ls -A "$test_tmp/scratch-top/@tmp")"
  [[ $out == *"not this system's tagged subvolume"* ]] || fail "the foreign scratch @tmp is explained" "$out"
  pass "a full reset leaves an untagged @tmp on the scratch disk alone"

  # A symlinked @tmp is never followed or deleted.
  reset_fixture
  printf '%s\n' "$scratch_node" > "$test_tmp/varlib/omarchy/provisioning/tmp-scratch-devices"
  printf '%s %s\n' "$scratch_node" "$test_tmp/scratch-top" > "$test_tmp/devices"
  ln -s /elsewhere "$test_tmp/scratch-top/@tmp"
  run_finish || fail "a full reset with a symlinked scratch @tmp finishes" "$out"
  [[ -L $test_tmp/scratch-top/@tmp ]] || fail "a symlinked scratch @tmp survives"
  pass "a full reset leaves a symlinked @tmp on the scratch disk alone"

  # A delete that fails on a present disk aborts: the wipe stays armed and
  # provisioning stays gated rather than handing over the seller's files.
  reset_fixture
  : > "$test_tmp/fail-delete"
  printf '%s\n' "$scratch_node" > "$test_tmp/varlib/omarchy/provisioning/tmp-scratch-devices"
  printf '%s %s\n' "$scratch_node" "$test_tmp/scratch-top" > "$test_tmp/devices"
  mkdir -p "$test_tmp/scratch-top/@tmp"
  touch "$test_tmp/scratch-top/@tmp/.subvol" "$test_tmp/scratch-top/@tmp/seller-temp"
  setfattr -n user.omarchy.tmp -v 1 "$test_tmp/scratch-top/@tmp"
  if run_finish; then
    fail "a failed scratch @tmp delete aborts the wipe" "$out"
  fi
  [[ -e $test_tmp/scratch-top/@tmp/seller-temp ]] || fail "a failed delete leaves the subvolume for the retry"
  [[ -e $test_tmp/varlib/omarchy/provisioning/wipe-pending && -e $test_tmp/varlib/omarchy/provisioning/tmp-scratch-devices ]] ||
    fail "a failed scratch delete keeps the wipe armed for the next boot"
  pass "a failed scratch @tmp delete aborts so the wipe retries"
else
  skip "no block device to bind; skipping scratch disk wipe scenarios"
fi

# A scratch disk that is absent (removed, or still locked on the first boot)
# cannot be wiped: the worker warns loudly and finishes rather than gating
# provisioning forever on a disk that may never come back.
reset_fixture
printf 'UUID=no-such-uuid-9999\n' > "$test_tmp/varlib/omarchy/provisioning/tmp-scratch-devices"
run_finish || fail "a full reset with a missing scratch disk finishes" "$out"
[[ $out == *"not present or not unlocked"* ]] || fail "the missing scratch disk is warned about" "$out"
[[ ! -e $test_tmp/varlib/omarchy/provisioning/wipe-pending ]] || fail "the wipe is disarmed despite the missing disk"
[[ ! -e $test_tmp/varlib/omarchy/provisioning/tmp-scratch-devices ]] || fail "the device list is cleared"
pass "a missing /tmp scratch disk warns loudly and does not block the wipe"
