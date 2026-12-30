#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin" "$test_tmp/empty-limine" "$test_tmp/empty-cmdline"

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
if [[ ${1:-} == "get" ]]; then
  printf '%s\n' "${TEST_EXISTING_GROUP:-}"
  exit 0
fi
printf '%s\n' "$*" >>"$TEST_CMDLINE_LOG"
SH
chmod +x "$mock_bin"/*

run_boot_leaf() {
  OMARCHY_HP_OMNIBOOK_ULTRA_14_LIMINE_DEFAULT="${TEST_LIMINE_DEFAULT:-$test_tmp/no-limine}" \
  OMARCHY_HP_OMNIBOOK_ULTRA_14_LIMINE_CONFIG_DIR="${TEST_LIMINE_DIR:-$test_tmp/empty-limine}" \
  OMARCHY_HP_OMNIBOOK_ULTRA_14_KERNEL_CMDLINE="${TEST_KERNEL_CMDLINE:-$test_tmp/no-kernel-cmdline}" \
  OMARCHY_HP_OMNIBOOK_ULTRA_14_CMDLINE_DIR="${TEST_CMDLINE_DIR:-$test_tmp/empty-cmdline}" \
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

: >"$cmdline_log"
TEST_EXISTING_GROUP="msm.psr_enabled=0" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ ! -s $cmdline_log ]] || fail "boot leaf preserves group PSR opt-out on rerun" "$(<"$cmdline_log")"
pass "boot leaf preserves group PSR opt-out on rerun"

printf 'quiet msm.psr_enabled=0\n' >"$test_tmp/kernel-cmdline-optout"
: >"$cmdline_log"
TEST_KERNEL_CMDLINE="$test_tmp/kernel-cmdline-optout" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ ! -s $cmdline_log ]] || fail "boot leaf preserves /etc/kernel/cmdline PSR opt-out" "$(<"$cmdline_log")"
pass "boot leaf preserves /etc/kernel/cmdline PSR opt-out"

printf 'quiet msm.psr_enabled="0"\n' >"$test_tmp/kernel-cmdline-quoted-optout"
: >"$cmdline_log"
TEST_KERNEL_CMDLINE="$test_tmp/kernel-cmdline-quoted-optout" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ ! -s $cmdline_log ]] || fail "boot leaf preserves quoted PSR opt-out" "$(<"$cmdline_log")"
pass "boot leaf preserves quoted PSR opt-out"

printf 'quiet msm.psr-enabled=0\n' >"$test_tmp/kernel-cmdline-hyphen-optout"
: >"$cmdline_log"
TEST_KERNEL_CMDLINE="$test_tmp/kernel-cmdline-hyphen-optout" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ ! -s $cmdline_log ]] || fail "boot leaf preserves hyphenated PSR opt-out" "$(<"$cmdline_log")"
pass "boot leaf preserves hyphenated PSR opt-out"

: >"$cmdline_log"
TEST_EXISTING_GROUP="msm.psr_enabled=1" TEST_KERNEL_CMDLINE="$test_tmp/kernel-cmdline-optout" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ $(<"$cmdline_log") == "unset hp-omnibook-ultra-14-psr" ]] ||
  fail "boot leaf removes managed PSR enablement on external opt-out" "$(<"$cmdline_log")"
pass "boot leaf removes managed PSR enablement on external opt-out"

dual_limine="$test_tmp/dual-limine"
dual_cmdline="$test_tmp/dual-cmdline"
mkdir -p "$dual_limine" "$dual_cmdline"
printf 'KERNEL_CMDLINE[default]+=" msm.psr_enabled=0"\n' >"$dual_limine/hp-omnibook-ultra-14-psr.conf"
printf 'msm.psr_enabled=1\n' >"$dual_cmdline/hp-omnibook-ultra-14-psr.conf"
: >"$cmdline_log"
TEST_LIMINE_DIR="$dual_limine" TEST_CMDLINE_DIR="$dual_cmdline" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ -e $dual_limine/hp-omnibook-ultra-14-psr.conf && ! -e $dual_cmdline/hp-omnibook-ultra-14-psr.conf && ! -s $cmdline_log ]] ||
  fail "boot leaf removes stale enablement on other loader while keeping group opt-out"
pass "boot leaf removes stale enablement on other loader while keeping group opt-out"

printf 'KERNEL_CMDLINE[default]+=" quiet" # msm.psr_enabled=0\n' >"$test_tmp/limine-inline-comment"
: >"$cmdline_log"
TEST_LIMINE_DEFAULT="$test_tmp/limine-inline-comment" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ $(<"$cmdline_log") == "set hp-omnibook-ultra-14-psr msm.psr_enabled=1" ]] ||
  fail "boot leaf ignores inline Limine comment opt-out" "$(<"$cmdline_log")"
pass "boot leaf ignores inline Limine comment opt-out"

printf 'KERNEL_CMDLINE[default]=msm.psr_enabled=0\n' >"$test_tmp/limine-unquoted-optout"
: >"$cmdline_log"
TEST_LIMINE_DEFAULT="$test_tmp/limine-unquoted-optout" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ ! -s $cmdline_log ]] || fail "boot leaf preserves unquoted Limine PSR opt-out" "$(<"$cmdline_log")"
pass "boot leaf preserves unquoted Limine PSR opt-out"

custom_cmdline="$test_tmp/custom-cmdline"
mkdir -p "$custom_cmdline"
printf 'foo=bar\n' >"$custom_cmdline/hp-omnibook-ultra-14-psr.conf"
: >"$cmdline_log"
TEST_CMDLINE_DIR="$custom_cmdline" TEST_KERNEL_CMDLINE="$test_tmp/kernel-cmdline-optout" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ -e $custom_cmdline/hp-omnibook-ultra-14-psr.conf && ! -s $cmdline_log ]] ||
  fail "boot leaf preserves custom drop-in parameters on external opt-out"
pass "boot leaf preserves custom drop-in parameters on external opt-out"

: >"$cmdline_log"
TEST_CMDLINE_DIR="$custom_cmdline" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ $(<"$custom_cmdline/hp-omnibook-ultra-14-psr.conf") == "foo=bar" && ! -s $cmdline_log ]] ||
  fail "boot leaf preserves custom drop-in parameters on rerun" "$(<"$cmdline_log")"
pass "boot leaf preserves custom drop-in parameters on rerun"
