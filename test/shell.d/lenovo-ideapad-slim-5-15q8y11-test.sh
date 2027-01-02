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
local_dt=${TEST_DT:-lenovo,ideapad-slim5x-15q8y11}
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

# 1. Boot leaf configures early PWM backlight modules, DMI-guarded webcam udev
# rule, and usbcore.quirks only on Lenovo IdeaPad Slim 5 15Q8Y11.
mkinitcpio_dir="$test_tmp/mkinitcpio.conf.d"
udev_dir="$test_tmp/udev/rules.d"
cmdline_log="$test_tmp/cmdline.log"
: >"$cmdline_log"

PATH="$mock_bin:$PATH" TEST_CMDLINE_LOG="$cmdline_log" \
  OMARCHY_LENOVO_IDEAPAD_SLIM_5_15Q8Y11_MKINITCPIO_DIR="$mkinitcpio_dir" \
  OMARCHY_LENOVO_IDEAPAD_SLIM_5_15Q8Y11_UDEV_RULES_DIR="$udev_dir" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-boot.sh"

initramfs_conf="$mkinitcpio_dir/lenovo-ideapad-slim-5-15q8y11-initramfs.conf"
grep -Fq 'leds_qcom_lpg? pwm_bl?' "$initramfs_conf" ||
  fail "boot leaf writes early PWM backlight modules" "$(<"$initramfs_conf")"

webcam_rule="$udev_dir/90-lenovo-ideapad-slim-5-15q8y11-webcam.rules"
grep -Fq 'ATTR{[dmi/id]sys_vendor}!="LENOVO"' "$webcam_rule" ||
  fail "boot leaf guards webcam udev rule by sys_vendor" "$(<"$webcam_rule")"
grep -Fq 'ATTR{[dmi/id]product_family}!="IdeaPad Slim 5 15Q8Y11"' "$webcam_rule" ||
  fail "boot leaf guards webcam udev rule by product_family" "$(<"$webcam_rule")"
grep -Fq 'DRIVER=="uvcvideo"' "$webcam_rule" ||
  fail "boot leaf covers uvcvideo interface bind" "$(<"$webcam_rule")"

[[ $(<"$cmdline_log") == "set lenovo-ideapad-slim-5-15q8y11-webcam usbcore.quirks=5986:2183:b" ]] ||
  fail "boot leaf persists webcam RESET_RESUME quirk" "$(<"$cmdline_log")"
pass "boot leaf configures Lenovo IdeaPad Slim 5 15Q8Y11 backlight and webcam"

other_mk="$test_tmp/other-mk"
other_udev="$test_tmp/other-udev"
: >"$cmdline_log"
PATH="$mock_bin:$PATH" TEST_DT="lenovo,thinkpad-t14s-gen7" TEST_CMDLINE_LOG="$cmdline_log" \
  OMARCHY_LENOVO_IDEAPAD_SLIM_5_15Q8Y11_MKINITCPIO_DIR="$other_mk" \
  OMARCHY_LENOVO_IDEAPAD_SLIM_5_15Q8Y11_UDEV_RULES_DIR="$other_udev" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-boot.sh"
[[ ! -d $other_mk && ! -d $other_udev && ! -s $cmdline_log ]] ||
  fail "boot leaf skips other device trees"
pass "boot leaf skips other device trees"

# 2. Audio leaf defers lenovo-ideapad-slim-5-15q8y11-audio only on Lenovo IdeaPad Slim 5 15Q8Y11.
pkg_log="$test_tmp/pkg.log"
: >"$pkg_log"
PATH="$mock_bin:$PATH" TEST_PKG_LOG="$pkg_log" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-audio.sh"
[[ $(<"$pkg_log") == "1:lenovo-ideapad-slim-5-15q8y11-audio" ]] ||
  fail "audio leaf defers topology package on Lenovo IdeaPad Slim 5 15Q8Y11" "$(<"$pkg_log")"

: >"$pkg_log"
PATH="$mock_bin:$PATH" TEST_DT="lenovo,thinkpad-t14s-gen7" TEST_PKG_LOG="$pkg_log" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-audio.sh"
[[ ! -s $pkg_log ]] || fail "audio leaf skips other device trees" "$(<"$pkg_log")"
pass "audio leaf installs topology only on Lenovo IdeaPad Slim 5 15Q8Y11"

# 3. Sleep leaf gates qualcomm-glymur-power on dtbs >= 7.3-225 and clean switch-lid.
dt_old="$test_tmp/dt-old"
mkdir -p "$dt_old/gpio-keys/switch-lid"
touch "$dt_old/gpio-keys/switch-lid/wakeup-event-action"

dt_clean="$test_tmp/dt-clean"
mkdir -p "$dt_clean/gpio-keys/switch-lid"

: >"$pkg_log"
PATH="$mock_bin:$PATH" TEST_DTBS_VER="7.3-220" TEST_PKG_LOG="$pkg_log" \
  OMARCHY_LENOVO_IDEAPAD_SLIM_5_15Q8Y11_DT_ROOT="$dt_clean" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-sleep.sh"
[[ ! -s $pkg_log ]] || fail "sleep leaf skips when linux-omarchy-dtbs < 7.3-225" "$(<"$pkg_log")"
pass "sleep leaf skips when linux-omarchy-dtbs < 7.3-225"

: >"$pkg_log"
PATH="$mock_bin:$PATH" TEST_DTBS_VER="7.3-225" TEST_PKG_LOG="$pkg_log" \
  OMARCHY_LENOVO_IDEAPAD_SLIM_5_15Q8Y11_DT_ROOT="$dt_old" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-sleep.sh"
[[ ! -s $pkg_log ]] || fail "sleep leaf skips when booted DT still has switch-lid wakeup-event-action" "$(<"$pkg_log")"
pass "sleep leaf skips when booted DT still has switch-lid wakeup-event-action"

: >"$pkg_log"
PATH="$mock_bin:$PATH" TEST_DTBS_VER="7.3-225" TEST_PKG_LOG="$pkg_log" \
  OMARCHY_LENOVO_IDEAPAD_SLIM_5_15Q8Y11_DT_ROOT="$dt_clean" \
  bash -c 'source "$1"' _ "$ROOT/install/hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-sleep.sh"
[[ $(<"$pkg_log") == "1:qualcomm-glymur-power" ]] ||
  fail "sleep leaf defers qualcomm-glymur-power install when fixed DT is installed and booted" "$(<"$pkg_log")"
pass "sleep leaf defers qualcomm-glymur-power install when fixed DT is installed and booted"

# 4. All three setup leaves are registered under the aarch64-qualcomm platform filter.
source "$ROOT/install/helpers/logging.sh"
for leaf in \
  hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-boot.sh \
  hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-audio.sh \
  hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-sleep.sh; do
  platform=""
  omarchy_leaf_platform "$leaf" platform || fail "leaf $leaf registered in omarchy_leaf_platform"
  [[ $platform == "aarch64-qualcomm" ]] || fail "leaf $leaf maps to aarch64-qualcomm" "$platform"
done
pass "all three setup leaves map to aarch64-qualcomm in logging.sh"
