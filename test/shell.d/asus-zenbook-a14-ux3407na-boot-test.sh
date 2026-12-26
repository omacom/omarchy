#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
limine="$test_tmp/limine-entry-tool.d"
cmdline="$test_tmp/cmdline.d"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
[[ ${TEST_QCOM:-1} == "1" ]]
SH
cat >"$mock_bin/omarchy-hw-match-device-tree" <<'SH'
#!/bin/bash
local_dt=${TEST_DT:-asus,zenbook-a14-ux3407na}
for arg in "$@"; do
  if [[ $arg == "$local_dt" ]]; then
    exit 0
  fi
done
exit 1
SH
cat >"$mock_bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
printf '%s\n' systemd-boot
SH
chmod +x "$mock_bin"/*

run_boot_leaf() {
  PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_ZENBOOK_A14_UX3407NA_LIMINE_CONFIG_DIR="$limine" \
    OMARCHY_BOOT_CMDLINE_DIR="$cmdline" \
    bash -euo pipefail -c 'source "$1"' _ "$ROOT/install/hardware/asus/fix-asus-zenbook-a14-ux3407na-boot.sh"
}

boot_cmdline() {
  PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_BOOT_LIMINE_DROPINS="$limine" \
    OMARCHY_BOOT_CMDLINE_DIR="$cmdline" \
    omarchy-boot-cmdline "$@"
}

# 1. Fresh UX3407NA install does not enable msm.psr_enabled=1
run_boot_leaf
[[ ! -e $cmdline/zenbook-a14-ux3407na.conf ]] ||
  fail "fresh UX3407NA install leaves PSR disabled" "$(cat "$cmdline/zenbook-a14-ux3407na.conf")"
pass "fresh UX3407NA install leaves PSR disabled"

# 2. Existing drop-in with only msm.psr_enabled=1 is unset
boot_cmdline set zenbook-a14-ux3407na msm.psr_enabled=1
run_boot_leaf
[[ ! -e $cmdline/zenbook-a14-ux3407na.conf ]] ||
  fail "boot leaf unsets drop-in that only enabled PSR" "$(cat "$cmdline/zenbook-a14-ux3407na.conf")"
pass "boot leaf unsets drop-in that only enabled PSR"

# 3. Existing drop-in with additional parameters drops only msm.psr_enabled=1
boot_cmdline set zenbook-a14-ux3407na msm.psr_enabled=1 qcom_aoss.prevent_aoss_sleep=1
run_boot_leaf
got=$(boot_cmdline get zenbook-a14-ux3407na)
[[ $got == "qcom_aoss.prevent_aoss_sleep=1" ]] ||
  fail "boot leaf preserves sibling parameters when stripping PSR" "$got"
pass "boot leaf preserves sibling parameters when stripping PSR"

# 4. Non-UX3407NA device tree leaves drop-in untouched
boot_cmdline set zenbook-a14-ux3407na msm.psr_enabled=1
TEST_DT="asus,zenbook-a16-ux3607oa" run_boot_leaf
got=$(boot_cmdline get zenbook-a14-ux3407na)
[[ $got == "msm.psr_enabled=1" ]] ||
  fail "boot leaf skips non-UX3407NA device trees" "$got"
pass "boot leaf skips non-UX3407NA device trees"
