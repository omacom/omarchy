#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

sysfs="$test_tmp/zram0"
state_dir="$test_tmp/state"

run_recompress() {
  OMARCHY_ZRAM_SYSFS="$sysfs" \
    OMARCHY_ZRAM_STATE_DIR="$state_dir" \
    "$ROOT/default/systemd/omarchy-zram-recompress" "$@"
}

# Missing sysfs / kernel without CONFIG_ZRAM_MULTI_COMP exits cleanly.
run_recompress
[[ ! -e $state_dir ]] ||
  fail "missing zram sysfs exits cleanly without creating state"
pass "missing zram sysfs exits cleanly without writing state"

mkdir -p "$sysfs"
: >"$sysfs/recomp_algorithm"
: >"$sysfs/recompress"
: >"$sysfs/idle"
printf '409600 102400 131072 0 131072 0 10 0 0\n' >"$sysfs/mm_stat"

# Empty recomp_algorithm (pre-reboot host) skips without touching recompress.
run_recompress
[[ ! -s $sysfs/recompress && ! -s $sysfs/idle && ! -e $state_dir ]] ||
  fail "empty recomp_algorithm must not write to recompress or idle"
pass "empty recomp_algorithm exits cleanly before reboot"

# Secondary algorithm registered, but empty zram (orig_data_size=0) is a no-op.
printf '#1: zstd\n' >"$sysfs/recomp_algorithm"
printf '0 0 0 0 0 0 0 0 0\n' >"$sysfs/mm_stat"
run_recompress
[[ ! -s $sysfs/recompress && ! -s $sysfs/idle ]] ||
  fail "empty zram device must not trigger recompression"
pass "empty zram device skips recompression"

# First active run recompresses huge pages only and arms idle tracking.
printf '409600 102400 131072 0 131072 0 10 0 0\n' >"$sysfs/mm_stat"
run_recompress
[[ $(<"$sysfs/recompress") == "type=huge" ]] ||
  fail "first run writes type=huge only" "$(<"$sysfs/recompress")"
[[ $(<"$sysfs/idle") == "all" ]] ||
  fail "first run arms idle tracking" "$(<"$sysfs/idle")"
[[ -f $state_dir/idle-armed ]] ||
  fail "first run records idle-armed stamp"
pass "first run recompresses huge pages and arms idle tracking"

# Second run after idle-armed recompresses huge and idle pages, then re-arms.
: >"$sysfs/recompress"
: >"$sysfs/idle"
run_recompress
[[ $(<"$sysfs/recompress") == "type=idle" ]] ||
  fail "second run finishes with type=idle after type=huge" "$(<"$sysfs/recompress")"
[[ $(<"$sysfs/idle") == "all" ]] ||
  fail "second run re-arms idle tracking" "$(<"$sysfs/idle")"
pass "subsequent run recompresses huge and idle pages then re-arms"

# Kernel with multi-comp but without memory tracking (no idle file) still runs huge.
rm -f "$sysfs/idle"
rm -rf "$state_dir"
: >"$sysfs/recompress"
run_recompress
[[ $(<"$sysfs/recompress") == "type=huge" ]] ||
  fail "host without idle sysfs still recompresses huge pages" "$(<"$sysfs/recompress")"
[[ ! -e $state_dir ]] ||
  fail "host without idle sysfs does not create idle state"
pass "host without idle sysfs still recompresses huge pages cleanly"

# Unknown arguments are rejected without touching sysfs.
: >"$sysfs/recompress"
if run_recompress --bogus >/dev/null 2>&1; then
  fail "unknown arguments must be rejected"
fi
[[ ! -s $sysfs/recompress ]] ||
  fail "unknown arguments must not write to recompress"
pass "unknown arguments are rejected cleanly"
