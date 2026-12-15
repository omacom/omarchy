#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin" "$test_tmp/zram0"
: >"$test_tmp/zram0/reset"
# Stopping the swap takes zram out of the swaps file; a start puts it back unless it is one of the first START_FAILS,
# or SKIPPED has systemd skip it on a condition, which still succeeds. RESET_BUSY resets lose to udev.
cat >"$test_tmp/bin/systemctl" <<'SH'
#!/bin/bash
echo "$*" >>"$LOG"
case $1 in
  stop) sed -i '/^\/dev\/zram0 /d' "$SWAPS" ;;
  start)
    n=$(cat "$STATE/starts" 2>/dev/null || echo 0); echo $((n + 1)) >"$STATE/starts"
    (( n >= ${START_FAILS:-0} )) || exit 1
    [[ -n ${SKIPPED:-} ]] || echo "/dev/zram0 partition 16356352 0 100" >>"$SWAPS"
    ;;
esac
SH
# HANGUP has the update's terminal closed while the helper waits on udev.
printf '#!/bin/bash\necho "udevadm $*" >>"$LOG"\n[[ -z ${HANGUP:-} ]] || kill -HUP "$PPID"\n' >"$test_tmp/bin/udevadm"
printf '#!/bin/bash\n' >"$test_tmp/bin/sleep"
chmod +x "$test_tmp"/bin/*

reapply() {
  rm -rf "$test_tmp/state"; mkdir -p "$test_tmp/state"; : >"$test_tmp/log"
  printf 'Filename Type Size Used Priority\n%s\n' "${ZRAM_SWAP:-/dev/zram0 partition 8178684 0 100}" >"$test_tmp/swaps"
  PATH="$test_tmp/bin:$PATH" LOG="$test_tmp/log" STATE="$test_tmp/state" SWAPS="$test_tmp/swaps" \
    OMARCHY_ZRAM_SYSFS="$test_tmp/zram0" OMARCHY_PROC_SWAPS="$test_tmp/swaps" "$ROOT/bin/omarchy-system-zram-reapply"
}
starts() { grep -c '^start dev-zram0.swap$' "$test_tmp/log" || true; }

if ZRAM_SWAP="/dev/zram0 partition 8178684 1024 100" reapply; then
  fail "a zram in use is left for the next boot"
fi
! grep -q '^stop' "$test_tmp/log" || fail "a zram in use is never swapped off" "$(cat "$test_tmp/log")"
pass "a zram in use is left for the next boot"

reapply || fail "an empty zram is resized"
[[ $(head -n 1 "$test_tmp/log") == daemon-reload && $(starts) == 1 ]] || fail "one start resizes an empty zram" "$(cat "$test_tmp/log")"
grep -q '^udevadm settle' "$test_tmp/log" || fail "the resize waits for udev to let go of the old swap"
grep -q '^reset-failed dev-zram0.swap' "$test_tmp/log" || fail "the start limit the swap's other names trip is cleared"
pass "an empty zram is resized once udev lets go, with the start limit cleared"

: >"$test_tmp/zram0/reset"
reapply
[[ $(cat "$test_tmp/zram0/reset") == 1 ]] || fail "the device is reset in case the stop's own reset lost to udev"
pass "the device is reset in case the stop's own reset lost to udev"

START_FAILS=2 reapply || fail "a start that fails twice is tried a third time"
[[ $(starts) == 3 ]] || fail "each failed start is retried from a stopped, settled device" "$(cat "$test_tmp/log")"
pass "a failed start is retried from a stopped, settled device"

if START_FAILS=3 reapply; then
  fail "three failed starts leave the resize for the next boot"
fi
pass "three failed starts leave the resize for the next boot"

if SKIPPED=1 reapply; then
  fail "a start systemd skipped does not count as a resize"
fi
pass "a start that leaves zram not swapping does not count as a resize"

if HANGUP=1 reapply; then
  fail "a resize whose terminal closes fails"
fi
[[ $(tail -n 2 "$test_tmp/log" | head -n 1) == "reset-failed dev-zram0.swap systemd-zram-setup@zram0.service" && $(tail -n 1 "$test_tmp/log") == "start dev-zram0.swap" ]] ||
  fail "a resize whose terminal closes starts zram again from a cleared start limit" "$(cat "$test_tmp/log")"
pass "a resize whose terminal closes starts zram again rather than leaving it off"
