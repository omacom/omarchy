#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

zram_dir="$test_tmp/zram-generator.conf.d"
sysctl_dir="$test_tmp/sysctl.d"
systemd_dir="$test_tmp/systemd"
floors=(
  "$systemd_dir/system/user.slice.d/zz-omarchy-low-memory.conf"
  "$systemd_dir/system/user-.slice.d/zz-omarchy-low-memory.conf"
  "$systemd_dir/system/user@.service.d/zz-omarchy-low-memory.conf"
  "$systemd_dir/user/session.slice.d/zz-omarchy-low-memory.conf"
)
meminfo="$test_tmp/meminfo"

run_low_memory() {
  OMARCHY_MEMINFO="$meminfo" \
    OMARCHY_ZRAM_DIR="$zram_dir" \
    OMARCHY_SYSCTL_DIR="$sysctl_dir" \
    OMARCHY_SYSTEMD_DIR="$systemd_dir" \
    bash "$ROOT/install/hardware/low-memory.sh"
}

printf 'MemTotal:        8000000 kB\n' >"$meminfo"
run_low_memory
[[ -f $zram_dir/95-omarchy-low-memory.conf && -f $sysctl_dir/zz-omarchy-low-memory.conf ]] ||
  fail "8 GiB install writes low-memory zram and sysctl overrides"
pass "8 GiB installs write low-memory zram and swappiness overrides"

for floor in "${floors[@]}"; do
  grep -Fqx 'MemoryMin=12.5%' "$floor" || fail "8 GiB install scales the memory floor in ${floor#$systemd_dir/}" "$(cat "$floor" 2>/dev/null || true)"
done
grep -Fqx '[Service]' "${floors[2]}" && grep -Fqx '[Slice]' "${floors[3]}" ||
  fail "memory floors use the section their unit type reads"
pass "8 GiB installs scale the desktop's memory floors to an eighth of RAM"

printf 'MemTotal:       16000000 kB\n' >"$meminfo"
rm -f "$zram_dir/95-omarchy-low-memory.conf" "$sysctl_dir/zz-omarchy-low-memory.conf"
run_low_memory
[[ -f $zram_dir/95-omarchy-low-memory.conf && -f $sysctl_dir/zz-omarchy-low-memory.conf && ! -e $sysctl_dir/99-omarchy-watermark.conf ]] ||
  fail "16 GiB installs write the compressed-swap profile and keep default watermark"
for floor in "${floors[@]}"; do
  [[ ! -e $floor ]] || fail "12 GiB and larger installs keep the 1G memory floors" "$floor"
done
pass "12-16 GiB installs get the compressed-swap profile and keep the 1G memory floors"

printf 'MemTotal:       17825792 kB\n' >"$meminfo"
run_low_memory
[[ -f $zram_dir/95-omarchy-low-memory.conf && ! -e ${floors[0]} && ! -e $sysctl_dir/99-omarchy-watermark.conf ]] ||
  fail "17 GiB exactly still gets the compressed-swap profile"
printf 'MemTotal:       17825793 kB\n' >"$meminfo"
run_low_memory
[[ ! -e $zram_dir/95-omarchy-low-memory.conf ]] || fail "just over 17 GiB keeps the default zram profile"
grep -Fqx 'vm.watermark_scale_factor=50' "$sysctl_dir/99-omarchy-watermark.conf" ||
  fail "just over 17 GiB scales watermark_scale_factor to 50" "$(cat "$sysctl_dir/99-omarchy-watermark.conf" 2>/dev/null || true)"
printf 'MemTotal:        9437184 kB\n' >"$meminfo"
run_low_memory
grep -Fqx 'MemoryMin=12.5%' "${floors[0]}" || fail "9 GiB exactly still scales the memory floors"
[[ ! -e $sysctl_dir/99-omarchy-watermark.conf ]] || fail "dropping back to <=17 GiB removes the watermark override"
printf 'MemTotal:        9437185 kB\n' >"$meminfo"
run_low_memory
[[ ! -e ${floors[0]} && -f $zram_dir/95-omarchy-low-memory.conf ]] || fail "just over 9 GiB drops the floors and keeps compressed swap"
pass "the 9 and 17 GiB boundaries fall where the profile says"

printf 'MemTotal:       32000000 kB\n' >"$meminfo"
run_low_memory
[[ ! -e $zram_dir/95-omarchy-low-memory.conf && ! -e $sysctl_dir/zz-omarchy-low-memory.conf ]] ||
  fail "32 GiB and larger installs remove stale low-memory overrides"
grep -Fqx 'vm.watermark_scale_factor=50' "$sysctl_dir/99-omarchy-watermark.conf" ||
  fail "32 GiB installs scale watermark_scale_factor to 50" "$(cat "$sysctl_dir/99-omarchy-watermark.conf" 2>/dev/null || true)"
printf 'MemTotal:       64000000 kB\n' >"$meminfo"
run_low_memory
grep -Fqx 'vm.watermark_scale_factor=25' "$sysctl_dir/99-omarchy-watermark.conf" ||
  fail "64 GiB installs scale watermark_scale_factor to 25" "$(cat "$sysctl_dir/99-omarchy-watermark.conf" 2>/dev/null || true)"
printf 'MemTotal:      131072000 kB\n' >"$meminfo"
run_low_memory
grep -Fqx 'vm.watermark_scale_factor=10' "$sysctl_dir/99-omarchy-watermark.conf" ||
  fail "128 GiB installs scale watermark_scale_factor to 10" "$(cat "$sysctl_dir/99-omarchy-watermark.conf" 2>/dev/null || true)"
pass "24-128 GiB installs scale watermark_scale_factor inversely with RAM and clean up stale low-memory overrides"

printf 'MemTotal:        4000000 kB\n' >"$meminfo"
run_low_memory
[[ -f $zram_dir/95-omarchy-low-memory.conf && -f $sysctl_dir/zz-omarchy-low-memory.conf ]] ||
  fail "4 GiB install writes low-memory overrides"
pass "4 GiB installs write low-memory overrides"

printf 'corrupt\n' >"$meminfo"
rm -rf "$zram_dir" "$sysctl_dir"
run_low_memory
[[ ! -e $zram_dir && ! -e $sysctl_dir ]] ||
  fail "unreadable MemTotal writes no overrides"
pass "unreadable MemTotal exits cleanly without writing overrides"

runtime_dir="$test_tmp/run-systemd-user"
graphical_cap="$runtime_dir/app-graphical.slice.d/10-omarchy-high-memory.conf"

run_high_memory() {
  OMARCHY_MEMINFO="$meminfo" \
    OMARCHY_USER_RUNTIME_DIR="$runtime_dir" \
    "$ROOT/bin/omarchy-apply-high-memory" "$@"
}

# Just below the 56 GiB threshold stays uncapped.
printf 'MemTotal:       58720255 kB\n' >"$meminfo"
run_high_memory
[[ ! -e $graphical_cap ]] ||
  fail "just below 56 GiB stays uncapped"
pass "just below 56 GiB stays uncapped"

# 56 GiB exact threshold writes cap reserving 11 GiB (57344 - 11264 = 46080M) and capping swap to 8 GiB.
printf 'MemTotal:       58720256 kB\n' >"$meminfo"
run_high_memory
grep -Fqx 'MemoryMax=46080M' "$graphical_cap" ||
  fail "56 GiB boundary reserves 11 GiB outside app-graphical.slice" "$(cat "$graphical_cap" 2>/dev/null || true)"
grep -Fqx 'MemorySwapMax=8192M' "$graphical_cap" ||
  fail "56 GiB boundary caps app-graphical.slice swap to 8 GiB" "$(cat "$graphical_cap" 2>/dev/null || true)"
pass "56 GiB boundary writes app-graphical.slice MemoryMax with 11 GiB reserve and 8 GiB swap cap"

# 128 GiB machine (~125 GiB MemTotal) reserves 11 GiB -> 116736M and 8 GiB swap cap.
printf 'MemTotal:      131072000 kB\n' >"$meminfo"
run_high_memory
grep -Fqx 'MemoryMax=116736M' "$graphical_cap" ||
  fail "128 GiB machine reserves 11 GiB outside app-graphical.slice" "$(cat "$graphical_cap" 2>/dev/null || true)"
grep -Fqx 'MemorySwapMax=8192M' "$graphical_cap" ||
  fail "128 GiB machine caps app-graphical.slice swap to 8 GiB" "$(cat "$graphical_cap" 2>/dev/null || true)"
pass "128 GiB machine reserves 11 GiB outside app-graphical.slice and caps swap to 8 GiB"

# Corrupt or missing /proc/meminfo on a fresh directory exits cleanly and writes nothing.
printf 'corrupt\n' >"$meminfo"
rm -rf "$runtime_dir"
run_high_memory
[[ ! -e $runtime_dir ]] ||
  fail "unreadable MemTotal writes no runtime app-graphical.slice cap"
rm -f "$meminfo"
run_high_memory
[[ ! -e $runtime_dir ]] ||
  fail "missing meminfo exits cleanly without writing app-graphical.slice cap"
pass "corrupt or missing meminfo exits cleanly without writing app-graphical.slice cap"

# Unknown arguments fail without touching the runtime directory.
printf 'MemTotal:      131072000 kB\n' >"$meminfo"
if run_high_memory --bogus >/dev/null 2>&1; then
  fail "unknown arguments must be rejected"
fi
[[ ! -e $runtime_dir ]] ||
  fail "unknown arguments must not write a drop-in"
pass "unknown arguments are rejected cleanly"
