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
local_dt=${TEST_DT:-lenovo,yoga-slim7x-gen11-kalambo}
for arg in "$@"; do
  [[ $arg == "$local_dt" ]] && exit 0
done
exit 1
SH
cat >"$mock_bin/omarchy-boot-cmdline" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_CMDLINE_LOG"
SH
cat >"$mock_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf '%s:%s\n' "${OMARCHY_PKG_DEFER:-0}" "$*" >>"$TEST_PKG_LOG"
SH
cat >"$mock_bin/pacman" <<'SH'
#!/bin/bash
case "${1:-}" in
  -Q)
    [[ ${2:-} == "linux-omarchy-dtbs" && -n ${TEST_DTBS_VER:-} ]] || exit 1
    printf 'linux-omarchy-dtbs %s\n' "$TEST_DTBS_VER"
    ;;
  *) exit 1 ;;
esac
SH
chmod +x "$mock_bin"/*

# 1. Boot leaf sets msm.psr_enabled=1 only on lenovo,yoga-slim7x-gen11-kalambo
cmdline_log="$test_tmp/cmdline.log"
: >"$cmdline_log"
PATH="$mock_bin:$PATH" TEST_CMDLINE_LOG="$cmdline_log" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/lenovo/fix-lenovo-yoga-slim-7-14q8y11-boot.sh"
[[ $(<"$cmdline_log") == "set lenovo-yoga-slim-7-14q8y11 msm.psr_enabled=1" ]] ||
  fail "boot leaf enables PSR on Kalambo Yoga Slim 7 14Q8Y11" "$(<"$cmdline_log")"
pass "boot leaf enables PSR on Kalambo Yoga Slim 7 14Q8Y11"

: >"$cmdline_log"
PATH="$mock_bin:$PATH" TEST_DT="lenovo,yoga-slim7x-gen11" TEST_CMDLINE_LOG="$cmdline_log" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/lenovo/fix-lenovo-yoga-slim-7-14q8y11-boot.sh"
[[ ! -s $cmdline_log ]] || fail "boot leaf skips other device trees" "$(<"$cmdline_log")"
pass "boot leaf skips other device trees"

# 2. Sleep leaf gates qualcomm-glymur-power on dtbs >= 7.3-191 and clean switch-lid
dt_old="$test_tmp/dt-old"
mkdir -p "$dt_old/gpio-keys/switch-lid"
touch "$dt_old/gpio-keys/switch-lid/wakeup-event-action"

dt_clean="$test_tmp/dt-clean"
mkdir -p "$dt_clean/gpio-keys/switch-lid"

pkg_log="$test_tmp/pkg.log"
: >"$pkg_log"
PATH="$mock_bin:$PATH" TEST_DTBS_VER="7.3-190" TEST_PKG_LOG="$pkg_log" \
  OMARCHY_YOGA_SLIM7_14Q8Y11_DT_ROOT="$dt_clean" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/lenovo/fix-lenovo-yoga-slim-7-14q8y11-sleep.sh"
[[ ! -s $pkg_log ]] || fail "sleep leaf skips when linux-omarchy-dtbs < 7.3-191" "$(<"$pkg_log")"
pass "sleep leaf skips when linux-omarchy-dtbs < 7.3-191"

: >"$pkg_log"
PATH="$mock_bin:$PATH" TEST_DTBS_VER="7.3-191" TEST_PKG_LOG="$pkg_log" \
  OMARCHY_YOGA_SLIM7_14Q8Y11_DT_ROOT="$dt_old" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/lenovo/fix-lenovo-yoga-slim-7-14q8y11-sleep.sh"
[[ ! -s $pkg_log ]] || fail "sleep leaf skips when booted DT still has switch-lid wakeup-event-action" "$(<"$pkg_log")"
pass "sleep leaf skips when booted DT still has switch-lid wakeup-event-action"

: >"$pkg_log"
PATH="$mock_bin:$PATH" TEST_DTBS_VER="7.3-191" TEST_PKG_LOG="$pkg_log" \
  OMARCHY_YOGA_SLIM7_14Q8Y11_DT_ROOT="$dt_clean" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/lenovo/fix-lenovo-yoga-slim-7-14q8y11-sleep.sh"
[[ $(<"$pkg_log") == "1:qualcomm-glymur-power" ]] ||
  fail "sleep leaf defers qualcomm-glymur-power install when fixed DT is installed and booted" "$(<"$pkg_log")"
pass "sleep leaf defers qualcomm-glymur-power install when fixed DT is installed and booted"
