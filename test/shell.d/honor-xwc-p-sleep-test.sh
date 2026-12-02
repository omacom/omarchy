#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-x86" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$mock_bin/omarchy-hw-match" <<'SH'
#!/bin/bash
[[ ${TEST_MATCH:-1} == 1 && ${1:-} == "XWC-P" ]]
SH
cat >"$mock_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf "pkg:%s\n" "$*" >>"$TEST_CALL_LOG"
SH
cat >"$mock_bin/systemctl" <<'SH'
#!/bin/bash
printf "systemctl:%s\n" "$*" >>"$TEST_CALL_LOG"
SH
cat >"$mock_bin/omarchy-boot-cmdline" <<'SH'
#!/bin/bash
printf "cmdline:%s:%s\n" "${OMARCHY_BOOT_LIMINE_DROPINS:-}" "$*" >>"$TEST_CALL_LOG"
SH
chmod +x "$mock_bin"/*

# 1. Matching HONOR XWC-P installs package, modules-load, unit, sleep hook, and cmdline.
log="$test_tmp/match.log"
: >"$log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_PATH="$ROOT" \
  TEST_MATCH=1 TEST_CALL_LOG="$log" \
  OMARCHY_HONOR_XWC_P_LIMINE_CONFIG_DIR="$test_tmp/limine" \
  OMARCHY_HONOR_XWC_P_MODULES_LOAD_DIR="$test_tmp/modules" \
  OMARCHY_HONOR_XWC_P_SYSTEMD_DIR="$test_tmp/systemd" \
  OMARCHY_HONOR_XWC_P_SLEEP_HOOK_DIR="$test_tmp/sleep" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/honor/fix-honor-xwc-p-sleep.sh"

grep -qxF "pkg:acpi_call-dkms" "$log" || fail "must install acpi_call-dkms" "$(cat "$log")"
grep -qxF "systemctl:enable omarchy-honor-xwc-p-sleep.service" "$log" || fail "must enable sleep service" "$(cat "$log")"
grep -qxF "cmdline:$test_tmp/limine:set honor-xwc-p-sleep pcie_aspm.policy=powersupersave" "$log" ||
  fail "must set pcie_aspm.policy=powersupersave" "$(cat "$log")"
[[ -f $test_tmp/modules/omarchy-honor-xwc-p.conf ]] || fail "missing modules-load dropin"
[[ $(cat "$test_tmp/modules/omarchy-honor-xwc-p.conf") == "acpi_call" ]] || fail "unexpected modules-load content"
[[ -f $test_tmp/systemd/omarchy-honor-xwc-p-sleep.service ]] || fail "missing systemd unit"
[[ -x $test_tmp/sleep/omarchy-honor-xwc-p-sleep ]] || fail "sleep hook must be executable"
pass "HONOR XWC-P match installs S0ix sleep fix"

# 2. Non-matching hardware makes no changes.
nomatch_log="$test_tmp/nomatch.log"
: >"$nomatch_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_PATH="$ROOT" \
  TEST_MATCH=0 TEST_CALL_LOG="$nomatch_log" \
  OMARCHY_HONOR_XWC_P_LIMINE_CONFIG_DIR="$test_tmp/limine-nm" \
  OMARCHY_HONOR_XWC_P_MODULES_LOAD_DIR="$test_tmp/modules-nm" \
  OMARCHY_HONOR_XWC_P_SYSTEMD_DIR="$test_tmp/systemd-nm" \
  OMARCHY_HONOR_XWC_P_SLEEP_HOOK_DIR="$test_tmp/sleep-nm" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/honor/fix-honor-xwc-p-sleep.sh"

[[ ! -s $nomatch_log ]] || fail "non-matching host must not invoke setup" "$(cat "$nomatch_log")"
[[ ! -e $test_tmp/modules-nm ]] || fail "non-matching host must not create modules-load dir"
pass "non-matching hardware is a no-op"
