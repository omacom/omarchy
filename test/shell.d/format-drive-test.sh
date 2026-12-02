#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"
source "$ROOT/default/bash/fns/drives"

work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
export SUDO_LOG="$work/sudo.log"
export LSBLK_LOG="$work/lsblk.log"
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

cat >"$work/bin/lsblk" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$LSBLK_LOG"
printf 'sda\n'
SH
chmod +x "$work/bin/lsblk"
ln -s "$(command -v awk)" "$work/bin/awk"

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

# iso2sd prints usage for -h and --help without touching drives, rejects
# invalid arg counts or trailing args after a help flag with exit 1, and still
# writes a positional file named "help".
for flag in -h --help; do
  : >"$SUDO_LOG"
  : >"$LSBLK_LOG"
  rc=0
  PATH="$work/bin" iso2sd "$flag" </dev/null >"$work/out" 2>"$work/err" || rc=$?
  (( rc == 0 )) && grep -Fq "Usage: iso2sd" "$work/out" && [[ ! -s $work/err && ! -s $SUDO_LOG && ! -s $LSBLK_LOG ]] ||
    fail "iso2sd $flag prints usage and runs nothing" "$(cat "$work/out" "$work/err" "$SUDO_LOG" "$LSBLK_LOG")"
done

for bad_case in "" "--help bogus" "-h /dev/sda" "a.iso /dev/sda extra"; do
  : >"$SUDO_LOG"
  : >"$LSBLK_LOG"
  rc=0
  # shellcheck disable=SC2086
  PATH="$work/bin" iso2sd $bad_case </dev/null >"$work/out" 2>"$work/err" || rc=$?
  (( rc == 1 )) && grep -Fq "Usage: iso2sd" "$work/out" && [[ ! -s $work/err && ! -s $SUDO_LOG && ! -s $LSBLK_LOG ]] ||
    fail "iso2sd ${bad_case:-<no args>} prints usage and exits 1" "$(cat "$work/out" "$work/err" "$SUDO_LOG" "$LSBLK_LOG")"
done

touch "$work/help"
: >"$SUDO_LOG"
: >"$LSBLK_LOG"
rc=0
(cd "$work" && PATH="$work/bin" iso2sd help /dev/sda) </dev/null >"$work/out" 2>"$work/err" || rc=$?
(( rc == 0 )) && ! grep -Fq "Usage: iso2sd" "$work/out" && grep -Eq '^dd .*if=help of=/dev/sda' "$SUDO_LOG" && [[ ! -s $work/err && ! -s $LSBLK_LOG ]] ||
  fail "iso2sd treats a positional file named help as an input file" "$(cat "$work/out" "$work/err" "$SUDO_LOG" "$LSBLK_LOG")"
pass "iso2sd handles -h/--help, rejects bad arg counts, and keeps positional help files"

# format-drive prints usage for -h and --help without running lsblk or sudo,
# rejects trailing args after a help flag without calling them non-block
# devices, and exits 1 with available drives on wrong arg counts.
for flag in -h --help; do
  : >"$SUDO_LOG"
  : >"$LSBLK_LOG"
  rc=0
  PATH="$work/bin" format-drive "$flag" </dev/null >"$work/out" 2>"$work/err" || rc=$?
  (( rc == 0 )) && grep -Fq "Usage: format-drive" "$work/out" && ! grep -Fq "Available drives:" "$work/out" &&
    [[ ! -s $work/err && ! -s $SUDO_LOG && ! -s $LSBLK_LOG ]] ||
    fail "format-drive $flag prints usage and runs nothing" "$(cat "$work/out" "$work/err" "$SUDO_LOG" "$LSBLK_LOG")"

  : >"$SUDO_LOG"
  : >"$LSBLK_LOG"
  rc=0
  PATH="$work/bin" format-drive "$flag" foo </dev/null >"$work/out" 2>"$work/err" || rc=$?
  (( rc == 1 )) && grep -Fq "Usage: format-drive" "$work/out" && ! grep -Fq "is not a block device" "$work/out" &&
    [[ ! -s $work/err && ! -s $SUDO_LOG && ! -s $LSBLK_LOG ]] ||
    fail "format-drive $flag foo prints usage and exits 1" "$(cat "$work/out" "$work/err" "$SUDO_LOG" "$LSBLK_LOG")"
done

for bad_case in "" "/dev/sda" "/dev/sda POC extra"; do
  : >"$SUDO_LOG"
  : >"$LSBLK_LOG"
  rc=0
  # shellcheck disable=SC2086
  PATH="$work/bin" format-drive $bad_case </dev/null >"$work/out" 2>"$work/err" || rc=$?
  (( rc == 1 )) && grep -Fq "Usage: format-drive" "$work/out" && grep -Fq "Available drives:" "$work/out" &&
    grep -Fxq "/dev/sda" "$work/out" && [[ ! -s $work/err && ! -s $SUDO_LOG && -s $LSBLK_LOG ]] ||
    fail "format-drive ${bad_case:-<no args>} lists drives and exits 1" "$(cat "$work/out" "$work/err" "$SUDO_LOG" "$LSBLK_LOG")"
done
pass "format-drive handles -h/--help cleanly and exits 1 on wrong arg counts"
