#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

sysfs="$test_tmp/thp"
meminfo="$test_tmp/meminfo"
cmdline="$test_tmp/cmdline"
printf 'quiet splash\n' >"$cmdline"

run_thp() {
  OMARCHY_THP_SYSFS="$sysfs" \
    OMARCHY_MEMINFO="$meminfo" \
    OMARCHY_CMDLINE="$cmdline" \
    "$ROOT/default/systemd/omarchy-thp-apply" "$@"
}

setup_sysfs() {
  local pmd_bytes=$1
  rm -rf "$sysfs"
  mkdir -p "$sysfs/khugepaged" \
    "$sysfs/hugepages-64kB" \
    "$sysfs/hugepages-256kB" \
    "$sysfs/hugepages-2048kB" \
    "$sysfs/hugepages-32768kB"
  if [[ -n $pmd_bytes ]]; then
    printf '%s\n' "$pmd_bytes" >"$sysfs/hpage_pmd_size"
  fi
  printf 'always\n' >"$sysfs/enabled"
  printf 'madvise\n' >"$sysfs/defrag"
  printf '1\n' >"$sysfs/khugepaged/defrag"
  printf 'inherit\n' >"$sysfs/hugepages-64kB/enabled"
  printf 'madvise\n' >"$sysfs/hugepages-256kB/enabled"
  printf 'inherit\n' >"$sysfs/hugepages-2048kB/enabled"
  printf 'inherit\n' >"$sysfs/hugepages-32768kB/enabled"
}

# 1. Kernel without THP sysfs exits cleanly.
run_thp
pass "missing THP sysfs exits cleanly"

# 2. 4 KiB kernel (2 MiB PMD, x86_64) enables global madvise even on 8 GB RAM.
setup_sysfs 2097152
printf 'MemTotal:        8000000 kB\n' >"$meminfo"
run_thp
[[ $(<"$sysfs/enabled") == "madvise" ]] ||
  fail "2 MiB PMD kernel should set enabled=madvise" "$(<"$sysfs/enabled")"
[[ $(<"$sysfs/defrag") == "defer" ]] ||
  fail "defrag should be defer" "$(<"$sysfs/defrag")"
[[ $(<"$sysfs/khugepaged/defrag") == "0" ]] ||
  fail "khugepaged/defrag should be 0" "$(<"$sysfs/khugepaged/defrag")"
pass "4 KiB kernel (2 MiB PMD, 8 GB) selects madvise"

# 3. 16 KiB kernel (32 MiB PMD) with 8 GB RAM disables global THP and all mTHP sizes.
setup_sysfs 33554432
printf 'MemTotal:        7658000 kB\n' >"$meminfo"
run_thp
[[ $(<"$sysfs/enabled") == "never" ]] ||
  fail "32 MiB PMD + 8 GB must set enabled=never" "$(<"$sysfs/enabled")"
for sz in 64kB 256kB 2048kB 32768kB; do
  [[ $(<"$sysfs/hugepages-$sz/enabled") == "never" ]] ||
    fail "32 MiB PMD + 8 GB must set $sz mTHP to never" "$(<"$sysfs/hugepages-$sz/enabled")"
done
pass "16 KiB kernel (32 MiB PMD, 8 GB) disables THP and all mTHP sizes"

# 4. 16 KiB kernel (32 MiB PMD) with 16 GB or 18 GB (M3 Pro ~17.3 GiB) stays never.
for kb in 15746048 18140000; do
  setup_sysfs 33554432
  printf 'MemTotal:       %s kB\n' "$kb" >"$meminfo"
  run_thp
  [[ $(<"$sysfs/enabled") == "never" ]] ||
    fail "32 MiB PMD + ${kb}kB must set enabled=never" "$(<"$sysfs/enabled")"
  [[ $(<"$sysfs/hugepages-2048kB/enabled") == "never" ]] ||
    fail "32 MiB PMD + ${kb}kB must keep 2048kB never" "$(<"$sysfs/hugepages-2048kB/enabled")"
done
pass "16 KiB kernel (32 MiB PMD, 16 GB & 18 GB) stays never"

# 5. 16 KiB kernel (32 MiB PMD) with 24+ GB enables 2 MiB + 64 KiB mTHP and resets 32 MiB PMD to inherit.
setup_sysfs 33554432
printf 'madvise\n' >"$sysfs/hugepages-32768kB/enabled"
printf 'MemTotal:       24117248 kB\n' >"$meminfo"
run_thp
[[ $(<"$sysfs/enabled") == "never" ]] ||
  fail "32 MiB PMD + 24 GB must keep global PMD never" "$(<"$sysfs/enabled")"
[[ $(<"$sysfs/hugepages-32768kB/enabled") == "inherit" ]] ||
  fail "32 MiB PMD + 24 GB must reset 32768kB to inherit" "$(<"$sysfs/hugepages-32768kB/enabled")"
[[ $(<"$sysfs/hugepages-2048kB/enabled") == "madvise" ]] ||
  fail "32 MiB PMD + 24 GB must enable 2048kB mTHP madvise" "$(<"$sysfs/hugepages-2048kB/enabled")"
[[ $(<"$sysfs/hugepages-64kB/enabled") == "madvise" ]] ||
  fail "32 MiB PMD + 24 GB must enable 64kB mTHP madvise" "$(<"$sysfs/hugepages-64kB/enabled")"
pass "16 KiB kernel (32 MiB PMD, 24+ GB) enables 2 MiB + 64 KiB mTHP and resets 32 MiB PMD"

# 6. Missing hpage_pmd_size fails closed (preserves kernel default, still clears defrag).
setup_sysfs ""
printf 'never\n' >"$sysfs/enabled"
printf 'MemTotal:        8000000 kB\n' >"$meminfo"
run_thp
[[ $(<"$sysfs/enabled") == "never" ]] ||
  fail "missing hpage_pmd_size must fail closed" "$(<"$sysfs/enabled")"
[[ $(<"$sysfs/defrag") == "defer" ]] ||
  fail "missing hpage_pmd_size must still set defrag=defer" "$(<"$sysfs/defrag")"
[[ $(<"$sysfs/khugepaged/defrag") == "0" ]] ||
  fail "missing hpage_pmd_size must still clear khugepaged/defrag" "$(<"$sysfs/khugepaged/defrag")"
pass "missing hpage_pmd_size fails closed"

# 7. Unparseable MemTotal on 32 MiB PMD fails closed to never.
setup_sysfs 33554432
printf 'MemTotal:        garbage kB\n' >"$meminfo"
run_thp
[[ $(<"$sysfs/enabled") == "never" ]] ||
  fail "garbage MemTotal must fail closed to never" "$(<"$sysfs/enabled")"
pass "garbage MemTotal fails closed to never"

# 8. Explicit kernel cmdline overrides (transparent_hugepage= / thp_anon=) are respected.
for param in "transparent_hugepage=always" "thp_anon=64kB=always"; do
  setup_sysfs 33554432
  printf 'always\n' >"$sysfs/enabled"
  printf 'MemTotal:        7658000 kB\n' >"$meminfo"
  printf 'quiet %s splash\n' "$param" >"$cmdline"
  run_thp
  [[ $(<"$sysfs/enabled") == "always" ]] ||
    fail "cmdline $param must not be overridden" "$(<"$sysfs/enabled")"
done
printf 'quiet splash\n' >"$cmdline"
pass "kernel cmdline transparent_hugepage= and thp_anon= overrides respected"

# 9. Unknown CLI arguments are rejected without touching sysfs.
printf 'never\n' >"$sysfs/enabled"
if run_thp --bogus >/dev/null 2>&1; then
  fail "unknown arguments must be rejected"
fi
[[ $(<"$sysfs/enabled") == "never" ]] ||
  fail "unknown arguments must not modify sysfs"
pass "unknown arguments rejected cleanly"
