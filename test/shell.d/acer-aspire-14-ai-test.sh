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
cat >"$mock_bin/omarchy-hw-match" <<'SH'
#!/bin/bash
[[ ${TEST_DMI:-Aspire A14-11M} == *"$1"* ]]
SH
cat >"$mock_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf '%s:%s\n' "${OMARCHY_PKG_DEFER:-0}" "$*" >>"$TEST_PKG_LOG"
SH
chmod +x "$mock_bin"/*

# 1. Audio leaf defers acer-aspire-14-ai-audio only on Acer Aspire 14 AI.
pkg_log="$test_tmp/pkg.log"
: >"$pkg_log"
PATH="$mock_bin:$PATH" TEST_PKG_LOG="$pkg_log" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/acer/fix-acer-aspire-14-ai-speakers.sh"
[[ $(<"$pkg_log") == "1:acer-aspire-14-ai-audio" ]] ||
  fail "audio leaf defers topology package on Acer Aspire 14 AI" "$(<"$pkg_log")"

: >"$pkg_log"
PATH="$mock_bin:$PATH" TEST_DMI="Aspire A16-11M" TEST_PKG_LOG="$pkg_log" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/acer/fix-acer-aspire-14-ai-speakers.sh"
[[ ! -s $pkg_log ]] || fail "audio leaf skips Aspire A16-11M" "$(<"$pkg_log")"

: >"$pkg_log"
PATH="$mock_bin:$PATH" TEST_QCOM=0 TEST_PKG_LOG="$pkg_log" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/acer/fix-acer-aspire-14-ai-speakers.sh"
[[ ! -s $pkg_log ]] || fail "audio leaf skips non-Qualcomm hosts" "$(<"$pkg_log")"
pass "audio leaf installs topology only on Acer Aspire 14 AI"

# 2. Setup leaf is registered under the aarch64-qualcomm platform filter.
source "$ROOT/install/helpers/logging.sh"
platform=""
omarchy_leaf_platform "hardware/acer/fix-acer-aspire-14-ai-speakers.sh" platform ||
  fail "leaf hardware/acer/fix-acer-aspire-14-ai-speakers.sh registered in omarchy_leaf_platform"
[[ $platform == "aarch64-qualcomm" ]] ||
  fail "leaf maps to aarch64-qualcomm" "$platform"
pass "audio leaf maps to aarch64-qualcomm in logging.sh"
