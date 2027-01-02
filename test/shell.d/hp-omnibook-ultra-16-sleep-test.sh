#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-aarch64-n1x" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$mock_bin/omarchy-hw-match" <<'SH'
#!/bin/bash
[[ ${1:-} == "OmniBook Ultra Laptop 16-bk0" ]]
SH
cat >"$mock_bin/udevadm" <<'SH'
#!/bin/bash
printf "%s\n" "$*" >>"$TEST_UDEVADM_LOG"
SH
cat >"$mock_bin/systemd-detect-virt" <<'SH'
#!/bin/bash
[[ ${TEST_IN_CHROOT:-0} == 1 ]]
SH
chmod +x "$mock_bin"/*

i2c_devices="$test_tmp/i2c"
mkdir -p "$i2c_devices/i2c-SYNA3581:00" "$i2c_devices/i2c-MKB0001:00"

run_udev="$test_tmp/run-udev"
mkdir -p "$run_udev"

dmi_match="$test_tmp/dmi-match"
mkdir -p "$dmi_match"
printf 'HP\n' >"$dmi_match/sys_vendor"
printf '8E6A\n' >"$dmi_match/board_name"

dmi_other="$test_tmp/dmi-other"
mkdir -p "$dmi_other"
printf 'HP\n' >"$dmi_other/sys_vendor"
printf '8E33\n' >"$dmi_other/board_name"

run_leaf() {
  local in_chroot="$1" dmi_dir="$2" udev_dir="$3" log_file="$4"
  PATH="$mock_bin:$ROOT/bin:$PATH" \
    TEST_IN_CHROOT="$in_chroot" TEST_UDEVADM_LOG="$log_file" \
    OMARCHY_HP_OMNIBOOK_ULTRA_16_DMI_DIR="$dmi_dir" \
    OMARCHY_HP_OMNIBOOK_ULTRA_16_UDEV_RULES_DIR="$udev_dir" \
    OMARCHY_HP_OMNIBOOK_ULTRA_16_RUN_UDEV_DIR="$run_udev" \
    OMARCHY_HP_OMNIBOOK_ULTRA_16_I2C_DEVICES_DIR="$i2c_devices" \
    bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-ultra-16-sleep.sh"
}

# 1. Non-8E6A board skips writing udev rules even when product name matches.
other_udev="$test_tmp/other-udev"
other_log="$test_tmp/other-udevadm.log"
: >"$other_log"
run_leaf 0 "$dmi_other" "$other_udev" "$other_log"
[[ ! -e $other_udev/90-hp-omnibook-ultra-16-sleep.rules ]] || fail "non-8E6A board must skip udev rules"
[[ ! -s $other_log ]] || fail "non-8E6A board must not call udevadm"
pass "non-8E6A board skips rules"

# 2. Install chroot writes the DMI-guarded rule and skips live udev reload/trigger.
chroot_udev="$test_tmp/chroot-udev"
chroot_log="$test_tmp/chroot-udevadm.log"
: >"$chroot_log"
run_leaf 1 "$dmi_match" "$chroot_udev" "$chroot_log"
rules="$chroot_udev/90-hp-omnibook-ultra-16-sleep.rules"
[[ -f $rules ]] || fail "chroot install must write udev rules"
grep -qF 'ATTR{[dmi/id]sys_vendor}=="HP", ATTR{[dmi/id]board_name}=="8E6A"' "$rules" \
  || fail "udev rules must include HP 8E6A DMI guard"
grep -qF 'KERNEL=="i2c-SYNA3581:00", TEST=="power/wakeup", ATTR{power/wakeup}="disabled"' "$rules" \
  || fail "udev rules must disable Synaptics I2C touchpad wakeup"
grep -qF 'KERNEL=="i2c-MKB0001:00", TEST=="power/wakeup", ATTR{power/wakeup}="disabled"' "$rules" \
  || fail "udev rules must disable internal I2C keyboard wakeup"
[[ ! -s $chroot_log ]] || fail "chroot install must not call udevadm"
pass "chroot writes DMI-guarded rules without calling udevadm"

# 3. Live system reloads udev and triggers both I2C devices.
live_udev="$test_tmp/live-udev"
live_log="$test_tmp/live-udevadm.log"
: >"$live_log"
run_leaf 0 "$dmi_match" "$live_udev" "$live_log"
[[ -f $live_udev/90-hp-omnibook-ultra-16-sleep.rules ]] || fail "live run must write udev rules"
grep -qF "control --reload" "$live_log" || fail "live run must reload udev rules"
grep -qF "trigger --action=change --sysname-match=i2c-SYNA3581:00 --subsystem-match=i2c" "$live_log" \
  || fail "live run must trigger i2c-SYNA3581:00"
grep -qF "trigger --action=change --sysname-match=i2c-MKB0001:00 --subsystem-match=i2c" "$live_log" \
  || fail "live run must trigger i2c-MKB0001:00"
pass "live run reloads and triggers both I2C wakeup devices"

# 4. An incomplete write leaves no rule for the migration to mistake for success.
cat >"$mock_bin/cat" <<'SH'
#!/bin/bash
printf '# Incomplete udev rule\n'
exit 1
SH
chmod +x "$mock_bin/cat"

failed_udev="$test_tmp/failed-udev"
failed_log="$test_tmp/failed-udevadm.log"
if run_leaf 0 "$dmi_match" "$failed_udev" "$failed_log"; then
  fail "failed rule write must fail setup"
fi
[[ ! -e $failed_udev/90-hp-omnibook-ultra-16-sleep.rules ]] || fail "failed write must leave the rule absent"
[[ ! -e $failed_log ]] || fail "failed write must not call udevadm"
pass "failed write leaves no installed rule and skips udevadm"
