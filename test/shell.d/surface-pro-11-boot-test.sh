#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
[[ ${TEST_QCOM:-1} == "1" ]]
SH
cat >"$mock_bin/omarchy-hw-match-device-tree" <<'SH'
#!/bin/bash
IFS=';' read -r -a locals <<<"${TEST_DTS:-}"
for arg in "$@"; do
  for local_dt in "${locals[@]}"; do
    [[ $arg == "$local_dt" ]] && exit 0
  done
done
exit 1
SH
cat >"$mock_bin/omarchy-boot-cmdline" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_CMDLINE_LOG"
SH
chmod +x "$mock_bin"/*

cmdline_log="$test_tmp/cmdline.log"

# LCD (X Plus X1P-64-100) carries microsoft,denali-lcd and microsoft,denali.
: >"$cmdline_log"
PATH="$mock_bin:$PATH" TEST_DTS="microsoft,denali-lcd;microsoft,denali" TEST_CMDLINE_LOG="$cmdline_log" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/microsoft/fix-surface-pro-11-boot.sh"
[[ $(<"$cmdline_log") == "set surface-pro-11 msm.psr_enabled=1" ]] ||
  fail "boot leaf enables PSR on Surface Pro 11 LCD" "$(<"$cmdline_log")"
pass "boot leaf enables PSR on Surface Pro 11 LCD"

# OLED (X Elite) carries microsoft,denali-oled and microsoft,denali.
: >"$cmdline_log"
PATH="$mock_bin:$PATH" TEST_DTS="microsoft,denali-oled;microsoft,denali" TEST_CMDLINE_LOG="$cmdline_log" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/microsoft/fix-surface-pro-11-boot.sh"
[[ $(<"$cmdline_log") == "set surface-pro-11 msm.psr_enabled=1" ]] ||
  fail "boot leaf enables PSR on Surface Pro 11 OLED" "$(<"$cmdline_log")"
pass "boot leaf enables PSR on Surface Pro 11 OLED"

# Non-Denali Qualcomm devices are untouched.
: >"$cmdline_log"
PATH="$mock_bin:$PATH" TEST_DTS="lenovo,yoga-slim7x" TEST_CMDLINE_LOG="$cmdline_log" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/microsoft/fix-surface-pro-11-boot.sh"
[[ ! -s $cmdline_log ]] || fail "boot leaf skips non-Denali Qualcomm device trees" "$(<"$cmdline_log")"
pass "boot leaf skips non-Denali Qualcomm device trees"

# Non-Qualcomm machines are untouched even with a matching DT string.
: >"$cmdline_log"
PATH="$mock_bin:$PATH" TEST_QCOM=0 TEST_DTS="microsoft,denali-lcd;microsoft,denali" TEST_CMDLINE_LOG="$cmdline_log" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/microsoft/fix-surface-pro-11-boot.sh"
[[ ! -s $cmdline_log ]] || fail "boot leaf skips non-Qualcomm machines" "$(<"$cmdline_log")"
pass "boot leaf skips non-Qualcomm machines"

# Migration 1798335147.sh mocks
cat >"$mock_bin/sudo" <<'SH'
#!/bin/bash
exec "$@"
SH
cat >"$mock_bin/omarchy-boot-rebuild" <<'SH'
#!/bin/bash
echo "rebuild" >>"$TEST_REBUILD_LOG"
SH
cat >"$mock_bin/omarchy-state" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_STATE_LOG"
SH
chmod +x "$mock_bin"/*

rebuild_log="$test_tmp/rebuild.log"
state_log="$test_tmp/state.log"
marker="$test_tmp/migration-1798335147"
soc_file="$test_tmp/soc_id"

run_migration() {
  local dts=$1 soc=$2
  : >"$cmdline_log"
  : >"$rebuild_log"
  : >"$state_log"
  printf '%s\n' "$soc" >"$soc_file"
  PATH="$mock_bin:$PATH" \
    OMARCHY_PATH="$ROOT" \
    OMARCHY_LIMINE_REBUILD_MARKER="$marker" \
    OMARCHY_SURFACE_PRO11_SOC_ID="$soc_file" \
    TEST_DTS="$dts" \
    TEST_CMDLINE_LOG="$cmdline_log" \
    TEST_REBUILD_LOG="$rebuild_log" \
    TEST_STATE_LOG="$state_log" \
    bash -euo pipefail "$ROOT/migrations/1798335147.sh"
}

# First run on LCD sets cmdline, rebuilds, sets reboot-required, and writes marker.
rm -f "$marker"
run_migration "microsoft,denali-lcd;microsoft,denali" "615"
[[ $(<"$cmdline_log") == "set surface-pro-11 msm.psr_enabled=1" &&
   $(<"$rebuild_log") == "rebuild" &&
   $(<"$state_log") == "set reboot-required" &&
   -e $marker ]] ||
  fail "migration enables PSR and creates marker on Surface Pro 11 LCD"
pass "migration enables PSR and creates marker on Surface Pro 11 LCD"

# Second run after marker exists (e.g. second user after opt-out) is a no-op.
run_migration "microsoft,denali-lcd;microsoft,denali" "615"
[[ ! -s $cmdline_log && ! -s $rebuild_log && ! -s $state_log ]] ||
  fail "migration skips cmdline update when machine marker already exists" "$(<"$cmdline_log") / $(<"$rebuild_log")"
pass "migration skips cmdline update when machine marker already exists"

# Pre-split LCD (denali-oled tree with soc_id 615) runs and writes marker.
rm -f "$marker"
run_migration "microsoft,denali-oled;microsoft,denali" "615"
[[ $(<"$cmdline_log") == "set surface-pro-11 msm.psr_enabled=1" &&
   $(<"$rebuild_log") == "rebuild" &&
   $(<"$state_log") == "set reboot-required" &&
   -e $marker ]] ||
  fail "migration enables PSR on pre-split LCD (soc_id 615)"
pass "migration enables PSR on pre-split LCD (soc_id 615)"

# OLED (denali-oled tree with soc_id 605) is skipped cleanly.
rm -f "$marker"
run_migration "microsoft,denali-oled;microsoft,denali" "605"
[[ ! -s $cmdline_log && ! -s $rebuild_log && ! -s $state_log && ! -e $marker ]] ||
  fail "migration skips OLED (soc_id 605)"
pass "migration skips OLED (soc_id 605)"
