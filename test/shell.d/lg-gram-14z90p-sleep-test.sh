#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-x86" <<'SH'
#!/bin/bash
[[ ${TEST_X86:-1} == 1 ]]
SH
cat >"$mock_bin/omarchy-hw-match" <<'SH'
#!/bin/bash
[[ ${TEST_PRODUCT:-} == *"$1"* ]]
SH
chmod +x "$mock_bin"/*

dmi_lg="$test_tmp/dmi-lg"
mkdir -p "$dmi_lg"
printf 'LG Electronics\n' >"$dmi_lg/sys_vendor"

dmi_other="$test_tmp/dmi-other"
mkdir -p "$dmi_other"
printf 'Other Vendor\n' >"$dmi_other/sys_vendor"

leaf="$ROOT/install/hardware/lg/fix-lg-gram-14z90p-sleep.sh"

run_leaf() {
  local dmi=$1 conf=$2
  PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_LG_GRAM_14Z90P_DMI_DIR="$dmi" \
    OMARCHY_LG_GRAM_14Z90P_SLEEP_CONFIG_DIR="$conf" \
    bash -eE -c 'source "$1"' bash "$leaf"
}

# 1. A 14Z90P writes the deep sleep drop-in, and only that setting.
match_conf="$test_tmp/match-conf"
TEST_PRODUCT="14Z90P-K.AAB8U1" run_leaf "$dmi_lg" "$match_conf"
[[ -f $match_conf/lg-gram-14z90p.conf ]] || fail "14Z90P must write the sleep drop-in"
grep -qxF "MemorySleepMode=deep s2idle" "$match_conf/lg-gram-14z90p.conf" || fail "drop-in must prefer deep sleep with s2idle fallback"
! grep -qE "Hibernat|HybridSleep" "$match_conf/lg-gram-14z90p.conf" || fail "drop-in must not change hibernation policy"
pass "14Z90P selects deep sleep"

# 2. Running it again preserves local changes.
printf '\n# Local configuration\n' >>"$match_conf/lg-gram-14z90p.conf"
TEST_PRODUCT="14Z90P-K.AAB8U1" run_leaf "$dmi_lg" "$match_conf"
grep -qxF "# Local configuration" "$match_conf/lg-gram-14z90p.conf" || fail "a rerun must keep the existing drop-in"
pass "rerun preserves the existing drop-in"

# 3. Another gram model keeps the kernel default.
other_model_conf="$test_tmp/other-model-conf"
TEST_PRODUCT="17Z90Q-K.AAB8U1" run_leaf "$dmi_lg" "$other_model_conf"
[[ ! -e $other_model_conf/lg-gram-14z90p.conf ]] || fail "other LG models must keep the kernel default"
pass "other LG models are untouched"

# 4. A 14Z90P product name from another vendor is skipped.
other_vendor_conf="$test_tmp/other-vendor-conf"
TEST_PRODUCT="14Z90P" run_leaf "$dmi_other" "$other_vendor_conf"
[[ ! -e $other_vendor_conf/lg-gram-14z90p.conf ]] || fail "a non-LG vendor must be skipped"
pass "non-LG vendor is skipped"

# 5. ARM machines are skipped.
arm_conf="$test_tmp/arm-conf"
TEST_X86=0 TEST_PRODUCT="14Z90P" run_leaf "$dmi_lg" "$arm_conf"
[[ ! -e $arm_conf/lg-gram-14z90p.conf ]] || fail "non-x86 must be skipped"
pass "non-x86 is skipped"
