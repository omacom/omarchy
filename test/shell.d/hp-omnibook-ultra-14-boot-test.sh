#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin" "$test_tmp/empty-limine" "$test_tmp/empty-cmdline" "$test_tmp/empty-modules"
printf 'quiet\n' >"$test_tmp/proc-cmdline"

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
cat >"$mock_bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
printf '%s\n' "${TEST_BACKENDS:-limine}"
SH
cat >"$mock_bin/omarchy-boot-cmdline" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_CMDLINE_LOG"
SH
cat >"$mock_bin/omarchy-boot-sync" <<'SH'
#!/bin/bash
[[ ${TEST_INSPECT_FAIL:-0} == 0 ]] || exit 1
printf '%s\n' "${TEST_EFFECTIVE_CMDLINE:-quiet}"
SH
cat >"$mock_bin/limine-entry-tool" <<'SH'
#!/bin/bash
[[ ${TEST_INSPECT_FAIL:-0} == 0 ]] || exit 1
printf '%s\n' "${TEST_EFFECTIVE_CMDLINE:-quiet}"
SH
chmod +x "$mock_bin"/*

run_boot_leaf() {
  OMARCHY_HP_OMNIBOOK_ULTRA_14_LIMINE_CONFIG_DIR="${TEST_LIMINE_DIR:-$test_tmp/empty-limine}" \
  OMARCHY_HP_OMNIBOOK_ULTRA_14_CMDLINE_DIR="${TEST_CMDLINE_DIR:-$test_tmp/empty-cmdline}" \
  OMARCHY_HP_OMNIBOOK_ULTRA_14_PROC_CMDLINE="${TEST_PROC_CMDLINE:-$test_tmp/proc-cmdline}" \
  OMARCHY_HP_OMNIBOOK_ULTRA_14_LIMINE_FUNCTIONS="${TEST_LIMINE_FUNCTIONS:-$test_tmp/no-limine-functions}" \
  OMARCHY_HP_OMNIBOOK_ULTRA_14_MODULES_DIR="${TEST_MODULES_DIR:-$test_tmp/empty-modules}" \
    PATH="$mock_bin:$PATH" bash -c 'source "$1"' _ "$ROOT/install/hardware/hp/fix-hp-omnibook-ultra-14-boot.sh"
}

cmdline_log="$test_tmp/cmdline.log"
: >"$cmdline_log"
TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ $(<"$cmdline_log") == "set hp-omnibook-ultra-14-psr msm.psr_enabled=1" ]] ||
  fail "boot leaf enables PSR on HP OmniBook Ultra 14" "$(<"$cmdline_log")"
pass "boot leaf enables PSR on HP OmniBook Ultra 14"

: >"$cmdline_log"
TEST_DT="lenovo,thinkpad-t14s-gen7" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ ! -s $cmdline_log ]] || fail "boot leaf skips other device trees" "$(<"$cmdline_log")"
pass "boot leaf skips other device trees"

: >"$cmdline_log"
TEST_QCOM=0 TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ ! -s $cmdline_log ]] || fail "boot leaf skips non-Qualcomm hosts" "$(<"$cmdline_log")"
pass "boot leaf skips non-Qualcomm hosts"

optout_dir="$test_tmp/optout-limine"
mkdir -p "$optout_dir"
printf 'KERNEL_CMDLINE[default]+=" msm.psr_enabled=0"\n' >"$optout_dir/hp-omnibook-ultra-14-psr.conf"
: >"$cmdline_log"
TEST_LIMINE_DIR="$optout_dir" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ -e $optout_dir/hp-omnibook-ultra-14-psr.conf && ! -s $cmdline_log ]] ||
  fail "boot leaf preserves group PSR opt-out on rerun" "$(<"$cmdline_log")"
pass "boot leaf preserves group PSR opt-out on rerun"

custom_dir="$test_tmp/custom-limine"
mkdir -p "$custom_dir"
printf 'KERNEL_CMDLINE[default]+=" msm.psr_enabled=1 foo=bar"\n' >"$custom_dir/hp-omnibook-ultra-14-psr.conf"
: >"$cmdline_log"
TEST_LIMINE_DIR="$custom_dir" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ -e $custom_dir/hp-omnibook-ultra-14-psr.conf && ! -s $cmdline_log ]] ||
  fail "boot leaf preserves customized PSR drop-in on rerun" "$(<"$cmdline_log")"
pass "boot leaf preserves customized PSR drop-in on rerun"

masked_dir="$test_tmp/masked-cmdline"
mkdir -p "$masked_dir"
ln -s /dev/null "$masked_dir/hp-omnibook-ultra-14-psr.conf"
: >"$cmdline_log"
TEST_BACKENDS="systemd-boot" TEST_CMDLINE_DIR="$masked_dir" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ -L $masked_dir/hp-omnibook-ultra-14-psr.conf && ! -s $cmdline_log ]] ||
  fail "boot leaf preserves masked PSR drop-in on rerun" "$(<"$cmdline_log")"
pass "boot leaf preserves masked PSR drop-in on rerun"

: >"$cmdline_log"
TEST_BACKENDS="systemd-boot" TEST_EFFECTIVE_CMDLINE='quiet "msm.psr_enabled=0"' TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ ! -s $cmdline_log ]] || fail "boot leaf preserves quoted effective cmdline PSR opt-out" "$(<"$cmdline_log")"
pass "boot leaf preserves quoted effective cmdline PSR opt-out"

unmanaged_limine="$test_tmp/unmanaged-limine"
managed_cmdline="$test_tmp/managed-cmdline"
mkdir -p "$unmanaged_limine" "$managed_cmdline"
printf 'KERNEL_CMDLINE[default]+=" custom=1"\n' >"$unmanaged_limine/hp-omnibook-ultra-14-psr.conf"
printf 'msm.psr_enabled=1\n' >"$managed_cmdline/hp-omnibook-ultra-14-psr.conf"
: >"$cmdline_log"
TEST_BACKENDS="systemd-boot" TEST_LIMINE_DIR="$unmanaged_limine" TEST_CMDLINE_DIR="$managed_cmdline" \
  TEST_EFFECTIVE_CMDLINE='quiet msm.psr_enabled=0' TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ -e $unmanaged_limine/hp-omnibook-ultra-14-psr.conf && ! -e $managed_cmdline/hp-omnibook-ultra-14-psr.conf && ! -s $cmdline_log ]] ||
  fail "boot leaf removes only verified managed drop-in and keeps unmanaged custom file"
pass "boot leaf removes only verified managed drop-in and keeps unmanaged custom file"

printf 'quiet msm.psr_enabled=0\n' >"$test_tmp/proc-cmdline-optout"
: >"$cmdline_log"
TEST_BACKENDS="systemd-boot" TEST_PROC_CMDLINE="$test_tmp/proc-cmdline-optout" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ ! -s $cmdline_log ]] || fail "boot leaf preserves running-kernel PSR opt-out on rerun" "$(<"$cmdline_log")"
pass "boot leaf preserves running-kernel PSR opt-out on rerun"

: >"$cmdline_log"
TEST_BACKENDS="systemd-boot" TEST_INSPECT_FAIL=1 TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ ! -s $cmdline_log ]] || fail "boot leaf skips enabling PSR when cmdline inspection fails" "$(<"$cmdline_log")"
pass "boot leaf skips enabling PSR when cmdline inspection fails"
