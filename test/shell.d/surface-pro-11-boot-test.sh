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
