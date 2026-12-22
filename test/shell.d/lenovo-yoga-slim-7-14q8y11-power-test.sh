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
cat >"$mock_bin/omarchy-boot-rebuild" <<'SH'
#!/bin/bash
printf 'rebuild\n' >>"$TEST_REBUILD_LOG"
SH
cat >"$mock_bin/omarchy-state" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_STATE_LOG"
SH
cat >"$mock_bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
[[ ${TEST_PKG_PRESENT:-0} == 1 ]]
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
  -Si)
    [[ ${2:-} == "qualcomm-glymur-power" && -n ${TEST_POWER_VER:-} ]] || exit 1
    printf 'Name            : qualcomm-glymur-power\nVersion         : %s\n' "$TEST_POWER_VER"
    ;;
  *) exit 1 ;;
esac
SH
cat >"$mock_bin/sudo" <<'SH'
#!/bin/bash
if [[ ${1:-} == "env" ]]; then
  shift
  exec env "$@"
fi
exec "$@"
SH
cat >"$mock_bin/udevadm" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_UDEV_LOG"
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

# 3. PSR migration applies once, rebuilds UKI, sets reboot-required, then skips
marker="$test_tmp/marker-1797949266"
rebuild_log="$test_tmp/rebuild.log"
state_log="$test_tmp/state.log"
: >"$cmdline_log"; : >"$rebuild_log"; : >"$state_log"
PATH="$mock_bin:$PATH" OMARCHY_PATH="$ROOT" \
  OMARCHY_LIMINE_REBUILD_MARKER="$marker" \
  TEST_CMDLINE_LOG="$cmdline_log" TEST_REBUILD_LOG="$rebuild_log" TEST_STATE_LOG="$state_log" \
  bash "$ROOT/migrations/1797949266.sh" >/dev/null
[[ $(<"$cmdline_log") == "set lenovo-yoga-slim-7-14q8y11 msm.psr_enabled=1" &&
   $(<"$rebuild_log") == "rebuild" &&
   $(<"$state_log") == "set reboot-required" &&
   -e $marker ]] ||
  fail "PSR migration sets cmdline, rebuilds UKI, marks reboot-required, and writes marker"
pass "PSR migration sets cmdline, rebuilds UKI, marks reboot-required, and writes marker"

: >"$cmdline_log"; : >"$rebuild_log"
PATH="$mock_bin:$PATH" OMARCHY_PATH="$ROOT" \
  OMARCHY_LIMINE_REBUILD_MARKER="$marker" \
  TEST_CMDLINE_LOG="$cmdline_log" TEST_REBUILD_LOG="$rebuild_log" TEST_STATE_LOG="$state_log" \
  bash "$ROOT/migrations/1797949266.sh" >/dev/null
[[ ! -s $cmdline_log && ! -s $rebuild_log ]] ||
  fail "PSR migration skips on repeat run after marker exists"
pass "PSR migration skips on repeat run after marker exists"

# 4. Sleep migration defers (exit 75) until dtbs >= 7.3-191 is booted and qualcomm-glymur-power >= 1-2 is in repo
udev_log="$test_tmp/udev.log"
: >"$pkg_log"; : >"$state_log"; : >"$udev_log"
rc=0
PATH="$mock_bin:$PATH" OMARCHY_DT_ROOT="$dt_clean" TEST_DTBS_VER="7.3-190" TEST_POWER_VER="1-2" \
  TEST_PKG_LOG="$pkg_log" TEST_STATE_LOG="$state_log" TEST_UDEV_LOG="$udev_log" \
  bash "$ROOT/migrations/1797949267.sh" >/dev/null || rc=$?
[[ $rc -eq 75 ]] || fail "sleep migration defers when dtbs < 7.3-191" "rc=$rc"
pass "sleep migration defers when dtbs < 7.3-191"

rc=0
PATH="$mock_bin:$PATH" OMARCHY_DT_ROOT="$dt_old" TEST_DTBS_VER="7.3-191" TEST_POWER_VER="1-2" \
  TEST_PKG_LOG="$pkg_log" TEST_STATE_LOG="$state_log" TEST_UDEV_LOG="$udev_log" \
  bash "$ROOT/migrations/1797949267.sh" >/dev/null || rc=$?
[[ $rc -eq 75 ]] || fail "sleep migration defers when old DT is still booted" "rc=$rc"
pass "sleep migration defers when old DT is still booted"

rc=0
PATH="$mock_bin:$PATH" OMARCHY_DT_ROOT="$dt_clean" TEST_DTBS_VER="7.3-191" TEST_POWER_VER="1-1" \
  TEST_PKG_LOG="$pkg_log" TEST_STATE_LOG="$state_log" TEST_UDEV_LOG="$udev_log" \
  bash "$ROOT/migrations/1797949267.sh" >/dev/null || rc=$?
[[ $rc -eq 75 ]] || fail "sleep migration defers when qualcomm-glymur-power < 1-2" "rc=$rc"
pass "sleep migration defers when qualcomm-glymur-power < 1-2"

PATH="$mock_bin:$PATH" OMARCHY_DT_ROOT="$dt_clean" TEST_DTBS_VER="7.3-191" TEST_POWER_VER="1-2" \
  TEST_PKG_LOG="$pkg_log" TEST_STATE_LOG="$state_log" TEST_UDEV_LOG="$udev_log" \
  bash "$ROOT/migrations/1797949267.sh" >/dev/null
[[ $(<"$pkg_log") == "0:qualcomm-glymur-power" ]] ||
  fail "sleep migration installs qualcomm-glymur-power when prerequisites are met" "$(<"$pkg_log")"
pass "sleep migration installs qualcomm-glymur-power when prerequisites are met"
