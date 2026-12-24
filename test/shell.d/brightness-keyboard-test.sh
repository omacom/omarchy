#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
real_flock=$(command -v flock)
[[ -n $real_flock ]] || fail "required command is available: flock"
hold_fd=""
bg_pid=""
cleanup() {
  if [[ -n $hold_fd ]]; then
    "$real_flock" -u "$hold_fd" 2>/dev/null || true
    exec {hold_fd}>&- 2>/dev/null || true
    hold_fd=""
  fi
  if [[ -n $bg_pid ]] && kill -0 "$bg_pid" 2>/dev/null; then
    kill "$bg_pid" 2>/dev/null || true
    wait "$bg_pid" 2>/dev/null || true
  fi
  rm -rf "$test_tmp"
}
trap cleanup EXIT

mock_bin="$test_tmp/bin"
call_log="$test_tmp/calls"
runtime_dir="$test_tmp/runtime"
leds_dir="$test_tmp/leds"
brightness_state="$test_tmp/brightness"
device="test::kbd_backlight"
saved="$runtime_dir/omarchy-brightness-keyboard-$device"

mkdir -p "$mock_bin" "$runtime_dir" "$leds_dir/$device"

cat >"$mock_bin/flock" <<'SH'
#!/bin/bash
if [[ -n ${FLOCK_READY_FD:-} ]]; then
  printf 'entered\n' >&"$FLOCK_READY_FD"
fi
exec "$REAL_FLOCK" "$@"
SH

cat >"$mock_bin/brightnessctl" <<'SH'
#!/bin/bash
if [[ ${REQUIRE_LOCK_HELD:-0} == "1" ]]; then
  if [[ ! -e $LOCK_FILE ]] || "$REAL_FLOCK" -n "$LOCK_FILE" true; then
    printf 'saved.lock not held during brightnessctl %s\n' "$*" >&2
    exit 1
  fi
fi
printf 'brightnessctl %s\n' "$*" >>"$CALL_LOG"
case ${3:-} in
  max)
    printf '%s\n' "${BRIGHTNESS_MAX:-3}"
    ;;
  get)
    cat "$BRIGHTNESS_STATE"
    ;;
  set)
    [[ ${BRIGHTNESSCTL_SET_FAIL:-0} == "1" ]] && exit 1
    printf '%s\n' "${4:-0}" >"$BRIGHTNESS_STATE"
    ;;
  *)
    exit 1
    ;;
esac
SH

cat >"$mock_bin/omarchy-osd" <<'SH'
#!/bin/bash
if [[ -n ${LOCK_FILE:-} && -e $LOCK_FILE ]] && ! "$REAL_FLOCK" -n "$LOCK_FILE" true; then
  printf 'saved.lock still held during omarchy-osd\n' >&2
  exit 1
fi
printf 'omarchy-osd %s\n' "$*" >>"$CALL_LOG"
SH

chmod +x "$mock_bin"/*

brightness_keyboard="$test_tmp/omarchy-brightness-keyboard"
sed "s|/sys/class/leds|$leds_dir|g" "$ROOT/bin/omarchy-brightness-keyboard" >"$brightness_keyboard"
chmod +x "$brightness_keyboard"
grep -qF "$leds_dir/*kbd_backlight*" "$brightness_keyboard" || \
  fail "omarchy-brightness-keyboard reads LEDs from the fixture"

run_brightness() {
  local rt_dir="${TEST_RUNTIME_DIR:-$runtime_dir}"
  CALL_LOG="$call_log" \
  BRIGHTNESS_STATE="$brightness_state" \
  BRIGHTNESS_MAX=3 \
  LOCK_FILE="$rt_dir/omarchy-brightness-keyboard-$device.lock" \
  REAL_FLOCK="$real_flock" \
  REQUIRE_LOCK_HELD="${REQUIRE_LOCK_HELD:-1}" \
  XDG_RUNTIME_DIR="$rt_dir" \
  PATH="$mock_bin:$ROOT/bin:$PATH" \
    "$brightness_keyboard" "$@"
}

reset_state() {
  printf '%s\n' "$1" >"$brightness_state"
  rm -f "$saved" "$saved.lock"
  : >"$call_log"
}

# Normal off -> restore restores the saved level and removes $saved.
reset_state 2
run_brightness off
[[ $(<"$brightness_state") == "0" ]] || fail "off blanks the keyboard backlight"
[[ -f $saved && $(<"$saved") == "2" ]] || fail "off saves the pre-blank brightness level"
run_brightness restore
[[ $(<"$brightness_state") == "2" ]] || fail "restore restores the saved brightness level"
[[ ! -e $saved ]] || fail "restore removes the saved brightness file"
pass "off followed by restore restores the saved level and removes saved"

# off -> up -> restore keeps the manual level (saved removed; restore is a no-op).
reset_state 3
run_brightness off
: >"$call_log"
run_brightness up
[[ $(<"$brightness_state") == "1" ]] || fail "up raises brightness from 0 to 1"
[[ ! -e $saved ]] || fail "up removes the saved brightness file"
grep -Fx 'omarchy-osd -i keyboard -p 33' "$call_log" >/dev/null || \
  fail "up shows the OSD after releasing saved.lock" "$(cat "$call_log")"
: >"$call_log"
run_brightness restore
[[ $(<"$brightness_state") == "1" ]] || fail "restore keeps the manual level set by up"
[[ ! -s $call_log ]] || fail "restore after up is a no-op" "$(cat "$call_log")"
pass "off followed by up clears saved so restore keeps the manual level"

# off -> down (from non-zero) -> restore keeps the manual level.
reset_state 3
run_brightness off
printf '2\n' >"$brightness_state"
: >"$call_log"
run_brightness down
[[ $(<"$brightness_state") == "1" ]] || fail "down lowers brightness from 2 to 1"
[[ ! -e $saved ]] || fail "down removes the saved brightness file"
grep -Fx 'omarchy-osd -i keyboard -p 33' "$call_log" >/dev/null || \
  fail "down shows the OSD after releasing saved.lock" "$(cat "$call_log")"
: >"$call_log"
run_brightness restore
[[ $(<"$brightness_state") == "1" ]] || fail "restore keeps the manual level set by down"
[[ ! -s $call_log ]] || fail "restore after down is a no-op" "$(cat "$call_log")"
pass "off followed by down clears saved so restore keeps the manual level"

# off -> down (at 0) -> restore keeps 0 (manual down affirms off and clears saved).
reset_state 3
run_brightness off
: >"$call_log"
run_brightness down
[[ $(<"$brightness_state") == "0" ]] || fail "down at 0 keeps brightness at 0"
[[ ! -e $saved ]] || fail "down at 0 removes the saved brightness file"
grep -Fx 'omarchy-osd -i keyboard -p 0' "$call_log" >/dev/null || \
  fail "down at 0 shows the OSD after releasing saved.lock" "$(cat "$call_log")"
: >"$call_log"
run_brightness restore
[[ $(<"$brightness_state") == "0" ]] || fail "restore keeps 0 after manual down at 0"
[[ ! -s $call_log ]] || fail "restore after down at 0 is a no-op" "$(cat "$call_log")"
pass "off followed by down at 0 clears saved so restore keeps 0"

# off -> cycle -> restore keeps the manual level.
reset_state 3
run_brightness off
: >"$call_log"
run_brightness cycle
[[ $(<"$brightness_state") == "1" ]] || fail "cycle advances brightness from 0 to 1"
[[ ! -e $saved ]] || fail "cycle removes the saved brightness file"
grep -Fx 'omarchy-osd -i keyboard -p 33' "$call_log" >/dev/null || \
  fail "cycle shows the OSD after releasing saved.lock" "$(cat "$call_log")"
: >"$call_log"
run_brightness restore
[[ $(<"$brightness_state") == "1" ]] || fail "restore keeps the manual level set by cycle"
[[ ! -s $call_log ]] || fail "restore after cycle is a no-op" "$(cat "$call_log")"
pass "off followed by cycle clears saved so restore keeps the manual level"

# Failed brightnessctl set during manual up preserves $saved, skips OSD, and exits non-zero.
reset_state 3
run_brightness off
: >"$call_log"
if BRIGHTNESSCTL_SET_FAIL=1 run_brightness up >/dev/null 2>&1; then
  fail "manual up exits non-zero when brightnessctl set fails"
fi
[[ -f $saved && $(<"$saved") == "3" ]] || fail "failed manual up preserves the saved brightness file"
if grep -F 'omarchy-osd' "$call_log"; then
  fail "failed manual up does not invoke omarchy-osd" "$(cat "$call_log")"
fi
run_brightness restore
[[ $(<"$brightness_state") == "3" ]] || fail "restore still recovers the preserved saved level after failed up"
pass "failed brightnessctl set preserves saved, skips OSD, and exits non-zero"

# Manual up works best-effort even if $saved.lock cannot be opened, while off fails closed.
reset_state 0
if TEST_RUNTIME_DIR="$test_tmp/missing-runtime" REQUIRE_LOCK_HELD=0 run_brightness off >/dev/null 2>&1; then
  fail "off fails closed when saved.lock cannot be opened"
fi
TEST_RUNTIME_DIR="$test_tmp/missing-runtime" REQUIRE_LOCK_HELD=0 run_brightness up
[[ $(<"$brightness_state") == "1" ]] || fail "manual up still works when saved.lock cannot be opened"
pass "manual up runs best-effort without saved.lock while off fails closed"

# Manual up waits for $saved.lock while held by another process.
flock_fifo="$test_tmp/flock.fifo"
rm -f "$flock_fifo"
mkfifo "$flock_fifo"
reset_state 3
run_brightness off
: >"$call_log"
exec {hold_fd}>"$saved.lock"
"$real_flock" "$hold_fd"

(
  exec {hold_fd}>&-
  FLOCK_READY_FD=9 run_brightness --no-osd up
) 9>"$flock_fifo" &
bg_pid=$!

ready=""
read -r -t 15 ready <"$flock_fifo" || true
[[ $ready == "entered" ]] || fail "manual up invokes flock on saved.lock"
kill -0 "$bg_pid" 2>/dev/null || fail "manual up waits while saved.lock is held"
[[ ! -s $call_log ]] || fail "manual up does not access brightnessctl before acquiring saved.lock" "$(cat "$call_log")"
[[ -f $saved ]] || fail "manual up does not remove saved before acquiring saved.lock"

"$real_flock" -u "$hold_fd"
exec {hold_fd}>&-
hold_fd=""
wait "$bg_pid" || fail "manual up succeeds after saved.lock is released"
bg_pid=""
[[ $(<"$brightness_state") == "1" ]] || fail "manual up sets brightness after acquiring saved.lock"
[[ ! -e $saved ]] || fail "manual up removes saved after acquiring saved.lock"
pass "manual up waits for saved.lock while held by another process"
