#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin" "$test_tmp/zram0"
# systemctl logs each call; START_FAILS failing starts come first. The reset file empties the device after
# RESET_BUSY refusals, the way udev's probe holds it busy for a moment.
cat >"$test_tmp/bin/systemctl" <<'SH'
#!/bin/bash
echo "$*" >>"$LOG"
[[ $1 != stop || $2 != dev-zram0.swap || -z ${STOP_FAILS:-} ]] || exit 1
# Stopping the swap takes zram out of the swaps file and starting it puts it back, unless START_SKIPPED has systemd
# skip the start on a condition, which still succeeds.
if [[ $1 == stop && $2 == dev-zram0.swap ]]; then
  sed -i '/^\/dev\/zram0 /d' "$SWAPS_FILE"
  [[ ${INTERRUPT:-} != stop ]] || kill -TERM "$PPID"
fi
if [[ $1 == start ]]; then
  n=$(cat "$STATE/starts" 2>/dev/null || echo 0); echo $((n + 1)) >"$STATE/starts"
  if (( n >= ${START_FAILS:-0} )); then
    [[ -n ${START_SKIPPED:-} ]] || echo "/dev/zram0 partition 16356352 0 100" >>"$SWAPS_FILE"
    exit 0
  fi
  [[ -z ${FAILED_START_CONFIGURES:-} ]] || echo 8374452224 >"$ZRAM/disksize"
  exit 1
fi
SH
# INTERRUPT has the update cancelled while the helper waits on udev.
cat >"$test_tmp/bin/udevadm" <<'SH'
#!/bin/bash
echo "udevadm $*" >>"$LOG"
case ${INTERRUPT:-} in
  settle) kill -TERM "$PPID" ;;
  hangup) kill -HUP "$PPID" ;;
esac
SH
# The device refuses the first RESET_BUSY resets written to it, then empties; each wait is when it acts on one.
cat >"$test_tmp/bin/sleep" <<'SH'
#!/bin/bash
[[ -s $ZRAM/reset ]] || exit 0
: >"$ZRAM/reset"
n=$(( $(cat "$STATE/resets" 2>/dev/null || echo 0) + 1 )); echo $n >"$STATE/resets"
(( n <= ${RESET_BUSY:-0} )) || echo 0 >"$ZRAM/disksize"
SH
cat >"$test_tmp/bin/swapon" <<'SH'
#!/bin/bash
echo "swapon $*" >>"$LOG"
[[ -z ${SWAPON_FAILS:-} ]]
SH
chmod +x "$test_tmp"/bin/*

reapply() {
  rm -f "$test_tmp/state/"*; mkdir -p "$test_tmp/state"; : >"$test_tmp/log"
  printf 'Filename Type Size Used Priority\n%s\n' "${ZRAM_SWAP:-/dev/zram0 partition 8178684 0 100}" >"$test_tmp/swaps"
  PATH="$test_tmp/bin:$PATH" LOG="$test_tmp/log" STATE="$test_tmp/state" ZRAM="$test_tmp/zram0" \
    OMARCHY_ZRAM_SYSFS="$test_tmp/zram0" OMARCHY_PROC_SWAPS="${SWAPS:-$test_tmp/swaps}" SWAPS_FILE="$test_tmp/swaps" \
    "$ROOT/bin/omarchy-system-zram-reapply" 2>"$test_tmp/err"
}

echo 8374452224 >"$test_tmp/zram0/disksize"
if ZRAM_SWAP="/dev/zram0 partition 8178684 1024 100" reapply; then
  fail "a zram in use is left for the next boot"
fi
[[ $(cat "$test_tmp/log") == daemon-reload ]] || fail "a zram in use is not swapped off" "$(cat "$test_tmp/log")"
pass "a zram in use is left for the next boot"

echo 8374452224 >"$test_tmp/zram0/disksize"
RESET_BUSY=3 reapply || fail "an empty zram is reapplied"
[[ $(cat "$test_tmp/state/resets") == 4 && $(cat "$test_tmp/zram0/disksize") == 0 ]] ||
  fail "a reset the device refuses is retried until it empties" "resets=$(cat "$test_tmp/state/resets" 2>/dev/null)"
grep -qx "stop dev-zram0.swap" "$test_tmp/log" && grep -qx "start dev-zram0.swap" "$test_tmp/log" ||
  fail "an empty zram is swapped off and on again" "$(cat "$test_tmp/log")"
pass "an empty zram is swapped off and started again"

echo 0 >"$test_tmp/zram0/disksize"
START_FAILS=1 reapply || fail "a start refused once is retried"
[[ $(grep -c "^start dev-zram0.swap$" "$test_tmp/log") == 2 && $(grep -c "^reset-failed" "$test_tmp/log") == 2 ]] ||
  fail "a refused start clears the start limit and tries again" "$(cat "$test_tmp/log")"
pass "a start refused once clears the start limit and is retried"

if START_FAILS=2 reapply; then
  fail "a start refused twice fails"
fi
pass "a start refused twice fails, for the caller to defer to the next boot"

echo 8374452224 >"$test_tmp/zram0/disksize"
if RESET_BUSY=1000 reapply; then
  fail "a device that never empties fails"
fi
grep -qx "swapon -p 100 --discard=pages /dev/zram0" "$test_tmp/log" && ! grep -q "^start" "$test_tmp/log" ||
  fail "a device that never empties gets its old swap back" "$(cat "$test_tmp/log")"
grep -q "keeping its current size" "$test_tmp/err" || fail "a restored swap says it kept its old size" "$(cat "$test_tmp/err")"
pass "a device that never empties gets its old swap back"

echo 8374452224 >"$test_tmp/zram0/disksize"
if SWAPON_FAILS=1 RESET_BUSY=1000 reapply; then
  fail "an old swap that will not come back fails"
fi
restore=$'swapon -p 100 --discard=pages /dev/zram0\nudevadm settle --timeout=10\nswapon -p 100 --discard=pages /dev/zram0'
[[ $(grep -E "^(swapon|udevadm)" "$test_tmp/log" | tail -n 3) == "$restore" ]] ||
  fail "an old swap that will not come back is tried again once udev settles" "$(cat "$test_tmp/log")"
grep -q "no zram swap until the next boot" "$test_tmp/err" || fail "an old swap that will not come back says so" "$(cat "$test_tmp/err")"
pass "an old swap that will not come back is retried, and says there is no swap"

if STOP_FAILS=1 reapply; then
  fail "a swap that will not stop fails"
fi
[[ ! -s $test_tmp/zram0/reset ]] && ! grep -q "^start" "$test_tmp/log" ||
  fail "a swap that will not stop is left alone" "$(cat "$test_tmp/log")"
pass "a swap that will not stop is left alone"

mv "$test_tmp/zram0" "$test_tmp/zram0.away"
reapply || fail "a missing device is set up"
[[ $(grep -c "^stop" "$test_tmp/log") == 0 && $(grep -c "^start dev-zram0.swap$" "$test_tmp/log") == 1 ]] ||
  fail "a missing device is started without stopping anything" "$(cat "$test_tmp/log")"
pass "a missing device is set up without stopping anything"

mv "$test_tmp/zram0.away" "$test_tmp/zram0"
if SWAPS="$test_tmp/missing" reapply; then
  fail "a swap use that cannot be read is left for the next boot"
fi
! grep -q "^stop" "$test_tmp/log" || fail "a swap use that cannot be read stops nothing" "$(cat "$test_tmp/log")"
pass "a swap use that cannot be read is left for the next boot"

echo 8374452224 >"$test_tmp/zram0/disksize"
if ZRAM_SWAP="/dev/zram0 partition 8178684 0 200" RESET_BUSY=1000 reapply; then
  fail "a device that never empties fails"
fi
grep -qx "swapon -p 200 --discard=pages /dev/zram0" "$test_tmp/log" ||
  fail "an old swap goes back at the priority it had" "$(cat "$test_tmp/log")"
pass "an old swap goes back at the priority it had"

echo 0 >"$test_tmp/zram0/disksize"
FAILED_START_CONFIGURES=1 START_FAILS=1 reapply || fail "a start that failed with the device configured is retried"
[[ $(cat "$test_tmp/zram0/disksize") == 0 && $(cat "$test_tmp/state/resets") -ge 1 ]] ||
  fail "a start that failed with the device configured empties it before the retry" "$(cat "$test_tmp/log")"
pass "a start that failed with the device configured empties it before the retry"

echo 8374452224 >"$test_tmp/zram0/disksize"
RESET_BUSY=39 reapply || fail "a reset that takes every try still counts"
pass "a reset that takes every try still counts"

echo 0 >"$test_tmp/zram0/disksize"
if START_SKIPPED=1 reapply; then
  fail "a start systemd skipped is not taken for zram swapping"
fi
pass "a start systemd skipped is not taken for zram swapping"

echo 8374452224 >"$test_tmp/zram0/disksize"
if ZRAM_SWAP="/dev/zram0 partition 8178684 0 -2" RESET_BUSY=1000 reapply; then
  fail "a busy zram with automatic priority still defers the resize"
fi
grep -qx "swapon --discard=pages /dev/zram0" "$test_tmp/log" ||
  fail "an old swap whose priority the kernel chose goes back without one" "$(cat "$test_tmp/log")"
pass "an old swap whose priority the kernel chose goes back without one"

echo 8374452224 >"$test_tmp/zram0/disksize"
if ZRAM_SWAP="/dev/other partition 1 0 -2" RESET_BUSY=1000 reapply; then
  fail "a device that never empties fails"
fi
! grep -q "^swapon" "$test_tmp/log" || fail "a zram that was not swapping is not switched on by the fallback" "$(cat "$test_tmp/log")"
pass "a zram that was not swapping is not switched on by the fallback"

for phase in stop settle hangup; do
  echo 8374452224 >"$test_tmp/zram0/disksize"
  if INTERRUPT=$phase RESET_BUSY=1000 reapply; then
    fail "a resize interrupted during $phase fails"
  fi
  grep -qx "swapon -p 100 --discard=pages /dev/zram0" "$test_tmp/log" && ! grep -q "^start" "$test_tmp/log" ||
    fail "a resize interrupted during $phase restores the old swap if the device stays busy" "$(cat "$test_tmp/log")"
  pass "a resize interrupted during $phase restores the old swap if the device stays busy"
done
