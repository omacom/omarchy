#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"
source "$ROOT/default/bash/fns/drives"

work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
export SUDO_LOG="$work/sudo.log"
mkdir "$work/bin"

# format-drive runs every destructive step through sudo; the stub records the
# command lines and can fail one step by name.
cat >"$work/bin/sudo" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$SUDO_LOG"
if [[ -n ${SUDO_FAIL_CMD:-} && $* == *"$SUDO_FAIL_CMD"* ]]; then
  printf 'stubbed failure: %s\n' "$*" >&2
  exit 1
else
  exit 0
fi
SH
chmod +x "$work/bin/sudo"

# PATH holds only the stub, so a step that ever drops sudo finds no real command
# by name to run against the device below.
run_format() {
  rc=0
  printf 'y\n' | PATH="$work/bin" format-drive "$@" >"$work/out" 2>"$work/err" || rc=$?
}

# A missing or ordinary path is refused before anything runs, instead of
# reporting success (the old dd even created a regular file under /dev).
run_format /dev/no-such-drive POC
if (( rc == 0 )); then fail "format-drive refuses a path that is not a block device"; fi
pass "format-drive refuses a path that is not a block device"

[[ ! -s $SUDO_LOG ]] || fail "format-drive runs nothing before refusing a non-block device" "$(cat "$SUDO_LOG")"
pass "format-drive runs nothing before refusing a non-block device"

export MOUNT_STATE="$work/mounted"
cat >"$work/bin/lsblk" <<'SH'
#!/bin/bash
if [[ $* != *MOUNTPOINTS* ]]; then
  printf 'lsblk %s\n' "$*" >>"$PICKER_LOG"
  printf '/dev/sda\n'
  exit 0
fi
[[ ${LSBLK_FAIL:-} != $2 ]] || exit 32
[[ -e $MOUNT_STATE ]] || exit 0
if [[ $* == *NAME* ]]; then
  printf '/dev/sdz \n/dev/sdz1 /run/media/me/My\\x20Stick\n'
else
  printf '\n/run/media/me/My\\x20Stick\n'
fi
SH
chmod +x "$work/bin/lsblk"
unset -f lsblk

# The failure paths need a real block device to pass the refusal; only the stub may run against it.
unset -f sudo
[[ $(PATH="$work/bin" type -t sudo) == file ]] || fail "format-drive runs the sudo stub"
device=$(find /dev -maxdepth 1 -type b -print -quit 2>/dev/null) || true
if [[ -b $device ]]; then
  : >"$SUDO_LOG"
  SUDO_FAIL_CMD=wipefs run_format "$device" POC
  (( rc != 0 )) && grep -q '^wipefs' "$SUDO_LOG" && ! grep -qE '^(dd|parted|mkfs)' "$SUDO_LOG" ||
    fail "format-drive stops when wipefs fails" "$(cat "$SUDO_LOG")"
  : >"$SUDO_LOG"
  SUDO_FAIL_CMD=mkfs run_format "$device" POC
  (( rc != 0 )) && grep -q '^mkfs.exfat' "$SUDO_LOG" && ! grep -q "formatted" "$work/out" ||
    fail "format-drive reports a failed format as a failure" "$(cat "$work/out")"
  pass "format-drive stops when wipefs fails and never reports a failed format as done"

  for case_spec in "sda:${work}/sda1" "nvme0n1:${work}/nvme0n1p1" "mmcblk0:${work}/mmcblk0p1" "loop0:${work}/loop0p1"; do
    name="${case_spec%%:*}"
    expected_part="${case_spec#*:}"
    ln -sf "$device" "$work/$name"
    : >"$SUDO_LOG"
    run_format "$work/$name" POC
    (( rc == 0 )) && grep -Fxq "mkfs.exfat -n POC $expected_part" "$SUDO_LOG" ||
      fail "format-drive uses expected partition path for $name" "$(cat "$SUDO_LOG")"
  done
  pass "format-drive uses p1 suffix for numeric-ending devices (nvme, mmcblk, loop) and 1 for letters"
else
  skip "format-drive: no block device for the failure paths"
fi

# iso2sd validates the input file before opening the drive picker and refuses
# non-block output targets without invoking sudo.
export PICKER_LOG="$work/picker.log"

cat >"$work/bin/omarchy-drive-select" <<'SH'
#!/bin/bash
printf 'omarchy-drive-select %s\n' "$*" >>"$PICKER_LOG"
printf '%s\n' "${PICKER_OUTPUT:-/dev/sda}"
SH
chmod +x "$work/bin/omarchy-drive-select"

ln -s "$(type -P grep)" "$work/bin/grep"
unset -f omarchy-drive-select grep

run_iso2sd() {
  rc=0
  : >"$SUDO_LOG"
  : >"$PICKER_LOG"
  PATH="$work/bin" iso2sd "$@" >"$work/out" 2>"$work/err" || rc=$?
}

# Missing input must fail before listing drives, opening the picker, or calling sudo.
run_iso2sd "$work/no-such.iso"
(( rc != 0 )) && grep -q "does not exist or is not a readable file" "$work/out" ||
  fail "iso2sd refuses a missing input file" "$(cat "$work/out" "$work/err")"
[[ ! -s $PICKER_LOG ]] || fail "iso2sd does not open the drive picker for a missing input file" "$(cat "$PICKER_LOG")"
[[ ! -s $SUDO_LOG ]] || fail "iso2sd does not call sudo for a missing input file" "$(cat "$SUDO_LOG")"
pass "iso2sd refuses a missing input file before opening the drive picker or calling sudo"

# Unreadable input must fail before opening the picker or calling sudo (skip as root, where chmod 000 stays readable).
touch "$work/unreadable.iso"
chmod 000 "$work/unreadable.iso"
if [[ ! -r $work/unreadable.iso ]]; then
  run_iso2sd "$work/unreadable.iso"
  (( rc != 0 )) && grep -q "does not exist or is not a readable file" "$work/out" ||
    fail "iso2sd refuses an unreadable input file" "$(cat "$work/out" "$work/err")"
  [[ ! -s $PICKER_LOG ]] || fail "iso2sd does not open the drive picker for an unreadable input file" "$(cat "$PICKER_LOG")"
  [[ ! -s $SUDO_LOG ]] || fail "iso2sd does not call sudo for an unreadable input file" "$(cat "$SUDO_LOG")"
  pass "iso2sd refuses an unreadable input file before opening the drive picker or calling sudo"
fi
chmod 600 "$work/unreadable.iso"

printf 'fake-iso' >"$work/sample.iso"

# Nonexistent output device must fail without calling sudo.
run_iso2sd "$work/sample.iso" "$work/no-such-device"
(( rc != 0 )) && grep -q "is not a block device" "$work/out" ||
  fail "iso2sd refuses a nonexistent output device path" "$(cat "$work/out" "$work/err")"
[[ ! -s $SUDO_LOG ]] || fail "iso2sd does not call sudo for a nonexistent output device path" "$(cat "$SUDO_LOG")"
pass "iso2sd refuses a nonexistent output device path without calling sudo"

# An existing regular file as output target must fail without calling sudo or modifying the file.
printf 'keep-me' >"$work/regular-target.img"
run_iso2sd "$work/sample.iso" "$work/regular-target.img"
(( rc != 0 )) && grep -q "is not a block device" "$work/out" ||
  fail "iso2sd refuses a regular file as output target" "$(cat "$work/out" "$work/err")"
[[ ! -s $SUDO_LOG ]] || fail "iso2sd does not call sudo for a regular file output target" "$(cat "$SUDO_LOG")"
[[ $(cat "$work/regular-target.img") == "keep-me" ]] ||
  fail "iso2sd leaves a regular file output target untouched"
pass "iso2sd refuses a regular file as output target without calling sudo"

# A non-block path returned by the drive picker must also fail without calling sudo
# (and confirms the picker stub is reached when the input is valid).
PICKER_OUTPUT="$work/regular-target.img" run_iso2sd "$work/sample.iso"
(( rc != 0 )) && grep -q "is not a block device" "$work/out" ||
  fail "iso2sd refuses a non-block path returned by the drive picker" "$(cat "$work/out" "$work/err")"
grep -q '^omarchy-drive-select ' "$PICKER_LOG" ||
  fail "iso2sd opens the drive picker when input is valid and no drive is given" "$(cat "$PICKER_LOG")"
[[ ! -s $SUDO_LOG ]] || fail "iso2sd does not call sudo when picker returns a non-block path" "$(cat "$SUDO_LOG")"
pass "iso2sd refuses a non-block path from the drive picker without calling sudo"

# A drive with files on it is mounted when plugged in. It must be unmounted
# before anything is written to it, and left alone if it can't be.
if [[ -b $device ]]; then
  cat >"$work/bin/omarchy-drive-unmount" <<'SH'
#!/bin/bash
printf 'unmount %s\n' "$*" >>"$SUDO_LOG"
case ${UNMOUNT_RESULT:-} in
  busy) exit 1 ;;
  still-mounted) exit 0 ;;
  *) rm "$MOUNT_STATE" ;;
esac
SH
  chmod +x "$work/bin/omarchy-drive-unmount"
  ln -s "$(type -P rm)" "$work/bin/rm"
  unset -f rm omarchy-drive-unmount

  for command in run_format run_iso2sd; do
    args=("$device" POC)
    if [[ $command == "run_iso2sd" ]]; then args=("$work/sample.iso" "$device"); fi

    : >"$SUDO_LOG"
    touch "$MOUNT_STATE"
    "$command" "${args[@]}"
    (( rc == 0 )) && [[ $(head -n1 "$SUDO_LOG") == "unmount /dev/sdz1" ]] && grep -q '^dd ' "$SUDO_LOG" ||
      fail "$command unmounts a mounted drive before writing to it" "$(cat "$SUDO_LOG" "$work/err")"

    for result in busy still-mounted; do
      : >"$SUDO_LOG"
      touch "$MOUNT_STATE"
      UNMOUNT_RESULT=$result "$command" "${args[@]}"
      (( rc != 0 )) && [[ $(cat "$SUDO_LOG") == "unmount /dev/sdz1" ]] ||
        fail "$command writes nothing when the drive remains in use ($result)" "$(cat "$SUDO_LOG")"
    done

    # With no mounts left, the other query cannot hide a missed error.
    rm "$MOUNT_STATE"
    for columns in NAME,MOUNTPOINTS MOUNTPOINTS; do
      : >"$SUDO_LOG"
      LSBLK_FAIL=$columns "$command" "${args[@]}"
      (( rc != 0 )) && [[ ! -s $SUDO_LOG ]] ||
        fail "$command writes nothing when lsblk fails for $columns" "$(cat "$SUDO_LOG")"
    done
  done
  pass "format-drive and iso2sd unmount a drive before writing to it, or leave it alone"

  SUDO_FAIL_CMD=dd run_iso2sd "$work/sample.iso" "$device"
  (( rc != 0 )) && grep -q '^dd ' "$SUDO_LOG" && ! grep -q '^eject ' "$SUDO_LOG" ||
    fail "iso2sd reports a failed write without ejecting" "$(cat "$SUDO_LOG")"
  pass "iso2sd reports a failed write without ejecting"
else
  skip "format-drive and iso2sd: no block device for unmount and write checks"
fi
