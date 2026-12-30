#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
[[ ${TEST_QCOM:-1} == 1 ]]
SH
cat >"$mock_bin/omarchy-hw-match-device-tree" <<'SH'
#!/bin/bash
local_dt=${TEST_DT:-hp,omnibook-ultra-kg0xxx}
for arg in "$@"; do
  [[ $arg == "$local_dt" ]] && exit 0
done
exit 1
SH
cat >"$mock_bin/omarchy-boot-cmdline" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_CMDLINE_LOG"
SH
chmod +x "$mock_bin"/*

cmdline_log="$test_tmp/cmdline.log"
: >"$cmdline_log"
PATH="$mock_bin:$PATH" TEST_CMDLINE_LOG="$cmdline_log" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/hp/fix-hp-omnibook-ultra-14-boot.sh"
[[ $(<"$cmdline_log") == "set hp-omnibook-ultra-14-psr msm.psr_enabled=1" ]] ||
  fail "boot leaf enables PSR on HP OmniBook Ultra 14" "$(<"$cmdline_log")"
pass "boot leaf enables PSR on HP OmniBook Ultra 14"

: >"$cmdline_log"
PATH="$mock_bin:$PATH" TEST_DT="lenovo,thinkpad-t14s-gen7" TEST_CMDLINE_LOG="$cmdline_log" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/hp/fix-hp-omnibook-ultra-14-boot.sh"
[[ ! -s $cmdline_log ]] || fail "boot leaf skips other device trees" "$(<"$cmdline_log")"
pass "boot leaf skips other device trees"

: >"$cmdline_log"
PATH="$mock_bin:$PATH" TEST_QCOM=0 TEST_CMDLINE_LOG="$cmdline_log" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/hp/fix-hp-omnibook-ultra-14-boot.sh"
[[ ! -s $cmdline_log ]] || fail "boot leaf skips non-Qualcomm hosts" "$(<"$cmdline_log")"
pass "boot leaf skips non-Qualcomm hosts"
