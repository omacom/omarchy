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
if [[ $1 == start ]]; then
  n=$(cat "$STATE/starts" 2>/dev/null || echo 0); echo $((n + 1)) >"$STATE/starts"
  (( n >= ${START_FAILS:-0} ))
fi
SH
cat >"$test_tmp/bin/udevadm" <<'SH'
#!/bin/bash
SH
# Each wait counts; after RESET_BUSY of them the device has emptied.
cat >"$test_tmp/bin/sleep" <<'SH'
#!/bin/bash
n=$(( $(cat "$STATE/sleeps" 2>/dev/null || echo 0) + 1 )); echo $n >"$STATE/sleeps"
(( n < ${RESET_BUSY:-0} )) || echo 0 >"$ZRAM/disksize"
SH
chmod +x "$test_tmp"/bin/*

reapply() {
  rm -f "$test_tmp/state/"*; mkdir -p "$test_tmp/state"; : >"$test_tmp/log"
  PATH="$test_tmp/bin:$PATH" LOG="$test_tmp/log" STATE="$test_tmp/state" ZRAM="$test_tmp/zram0" \
    OMARCHY_ZRAM_SYSFS="$test_tmp/zram0" OMARCHY_PROC_SWAPS="$test_tmp/swaps" \
    "$ROOT/bin/omarchy-system-zram-reapply" 2>/dev/null
}

printf 'Filename Type Size Used Priority\n/dev/zram0 partition 8178684 1024 100\n' >"$test_tmp/swaps"
echo 8374452224 >"$test_tmp/zram0/disksize"
if reapply; then
  fail "a zram in use is left for the next boot"
fi
[[ $(cat "$test_tmp/log") == daemon-reload ]] || fail "a zram in use is not swapped off" "$(cat "$test_tmp/log")"
pass "a zram in use is left for the next boot"

printf 'Filename Type Size Used Priority\n/dev/zram0 partition 8178684 0 100\n' >"$test_tmp/swaps"
echo 8374452224 >"$test_tmp/zram0/disksize"
RESET_BUSY=3 reapply || fail "an empty zram is reapplied"
[[ $(cat "$test_tmp/state/sleeps") == 3 && $(cat "$test_tmp/zram0/disksize") == 0 ]] ||
  fail "a reset the device refuses is retried until it empties" "sleeps=$(cat "$test_tmp/state/sleeps" 2>/dev/null)"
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
