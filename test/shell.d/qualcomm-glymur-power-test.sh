#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# ── 1. install/hardware/qualcomm/glymur-power.sh ─────────────────────────────

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
[[ ${TEST_IS_QUALCOMM:-1} == 1 ]]
SH
cat >"$mock_bin/omarchy-hw-match-device-tree" <<'SH'
#!/bin/bash
local_arg=""
for local_arg in "$@"; do
  [[ $local_arg == "${TEST_DT_SOC:-qcom,glymur}" ]] && exit 0
done
exit 1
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

run_udev="$test_tmp/run-udev"
mkdir -p "$run_udev"

dt_ready="$test_tmp/dt-ready"
mkdir -p "$dt_ready/gpio-keys/switch-lid"

dt_old_lid="$test_tmp/dt-old-lid"
mkdir -p "$dt_old_lid/gpio-keys/switch-lid"
: >"$dt_old_lid/gpio-keys/switch-lid/wakeup-event-action"

# 1a. Non-Glymur (X1E) skips all files and udevadm.
x1e_dir="$test_tmp/x1e"
x1e_log="$test_tmp/x1e.log"
: >"$x1e_log"
PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
  TEST_IS_QUALCOMM=1 TEST_DT_SOC=qcom,x1e80100 TEST_IN_CHROOT=0 TEST_UDEVADM_LOG="$x1e_log" \
  OMARCHY_GLYMUR_POWER_UDEV_RULES_DIR="$x1e_dir/udev" \
  OMARCHY_GLYMUR_POWER_SLEEP_CONF_DIR="$x1e_dir/sleep.conf.d" \
  OMARCHY_GLYMUR_POWER_SLEEP_HOOK_DIR="$x1e_dir/system-sleep" \
  OMARCHY_GLYMUR_POWER_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_GLYMUR_POWER_ARCHISO_BOOTMNT="$test_tmp/no-archiso" \
  OMARCHY_GLYMUR_POWER_DT_ROOT="$dt_ready" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/qualcomm/glymur-power.sh"
[[ ! -e $x1e_dir/udev/90-omarchy-qualcomm-glymur-power.rules &&
   ! -e $x1e_dir/sleep.conf.d/60-omarchy-qualcomm-glymur.conf &&
   ! -e $x1e_dir/system-sleep/omarchy-qualcomm-glymur-sleep &&
   ! -s $x1e_log ]] ||
  fail "non-Glymur platform must skip all Glymur power/sleep files"
pass "non-Glymur platform skips rules, sleep hook, sleep.conf, and udevadm"

# 1b. Glymur with old switch-lid wakeup-event-action installs udev + hook but defers sleep.conf.
old_dir="$test_tmp/old-lid"
old_log="$test_tmp/old-lid.log"
: >"$old_log"
PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
  TEST_IS_QUALCOMM=1 TEST_DT_SOC=qcom,glymur TEST_IN_CHROOT=1 TEST_UDEVADM_LOG="$old_log" \
  OMARCHY_GLYMUR_POWER_UDEV_RULES_DIR="$old_dir/udev" \
  OMARCHY_GLYMUR_POWER_SLEEP_CONF_DIR="$old_dir/sleep.conf.d" \
  OMARCHY_GLYMUR_POWER_SLEEP_HOOK_DIR="$old_dir/system-sleep" \
  OMARCHY_GLYMUR_POWER_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_GLYMUR_POWER_ARCHISO_BOOTMNT="$test_tmp/no-archiso" \
  OMARCHY_GLYMUR_POWER_DT_ROOT="$dt_old_lid" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/qualcomm/glymur-power.sh"
[[ -f $old_dir/udev/90-omarchy-qualcomm-glymur-power.rules &&
   -x $old_dir/system-sleep/omarchy-qualcomm-glymur-sleep &&
   ! -e $old_dir/sleep.conf.d/60-omarchy-qualcomm-glymur.conf &&
   ! -s $old_log ]] ||
  fail "old switch-lid DTB in chroot must install udev + hook, defer sleep.conf, and skip udevadm"
pass "Glymur with old switch-lid wakeup-event-action defers sleep.conf and chroot skips udevadm"

# 1c. Glymur live run with ready DT installs all files, validates udev rules, and triggers USB/PHY drivers.
live_dir="$test_tmp/live"
live_log="$test_tmp/live.log"
: >"$live_log"
PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
  TEST_IS_QUALCOMM=1 TEST_DT_SOC=qcom,glymur TEST_IN_CHROOT=0 TEST_UDEVADM_LOG="$live_log" \
  OMARCHY_GLYMUR_POWER_UDEV_RULES_DIR="$live_dir/udev" \
  OMARCHY_GLYMUR_POWER_SLEEP_CONF_DIR="$live_dir/sleep.conf.d" \
  OMARCHY_GLYMUR_POWER_SLEEP_HOOK_DIR="$live_dir/system-sleep" \
  OMARCHY_GLYMUR_POWER_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_GLYMUR_POWER_ARCHISO_BOOTMNT="$test_tmp/no-archiso" \
  OMARCHY_GLYMUR_POWER_DT_ROOT="$dt_ready" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/qualcomm/glymur-power.sh"
[[ -f $live_dir/udev/90-omarchy-qualcomm-glymur-power.rules &&
   -x $live_dir/system-sleep/omarchy-qualcomm-glymur-sleep &&
   -f $live_dir/sleep.conf.d/60-omarchy-qualcomm-glymur.conf ]] ||
  fail "live Glymur run must install udev rules, sleep hook, and sleep.conf"
grep -qx 'MemorySleepMode=s2idle' "$live_dir/sleep.conf.d/60-omarchy-qualcomm-glymur.conf" ||
  fail "sleep.conf must set MemorySleepMode=s2idle"
if command -v udevadm >/dev/null 2>&1; then
  udevadm verify --no-style "$live_dir/udev/90-omarchy-qualcomm-glymur-power.rules" >/dev/null ||
    fail "generated udev rules must pass udevadm verify"
fi
grep -qxF "control --reload" "$live_log" || fail "live run must reload udev" "$(cat "$live_log")"
for drv in dwc3-qcom xhci-hcd qcom-qmp-combo-phy qcom-qmp-usb-phy; do
  grep -qxF "trigger --action=change --subsystem-match=platform --property-match=DRIVER=$drv" "$live_log" ||
    fail "live run must trigger $drv" "$(cat "$live_log")"
done
pass "live Glymur run installs all files, verifies udev rules, and triggers USB/PHY drivers"

# 1d. Live ISO session skips udevadm triggers.
iso_dir="$test_tmp/iso"
iso_log="$test_tmp/iso.log"
iso_mnt="$test_tmp/archiso-bootmnt"
mkdir -p "$iso_mnt"
: >"$iso_log"
PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
  TEST_IS_QUALCOMM=1 TEST_DT_SOC=qcom,glymur TEST_IN_CHROOT=0 TEST_UDEVADM_LOG="$iso_log" \
  OMARCHY_GLYMUR_POWER_UDEV_RULES_DIR="$iso_dir/udev" \
  OMARCHY_GLYMUR_POWER_SLEEP_CONF_DIR="$iso_dir/sleep.conf.d" \
  OMARCHY_GLYMUR_POWER_SLEEP_HOOK_DIR="$iso_dir/system-sleep" \
  OMARCHY_GLYMUR_POWER_RUN_UDEV_DIR="$run_udev" \
  OMARCHY_GLYMUR_POWER_ARCHISO_BOOTMNT="$iso_mnt" \
  OMARCHY_GLYMUR_POWER_DT_ROOT="$dt_ready" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/qualcomm/glymur-power.sh"
[[ ! -s $iso_log ]] || fail "live ISO must skip udevadm USB/PHY triggers" "$(cat "$iso_log")"
pass "live ISO skips udevadm USB/PHY triggers"

# ── 2. default/systemd/system-sleep/omarchy-qualcomm-glymur-sleep ────────────

sleep_hook="$ROOT/default/systemd/system-sleep/omarchy-qualcomm-glymur-sleep"
bash -n "$sleep_hook" || fail "omarchy-qualcomm-glymur-sleep must have valid bash syntax"

make_sleep_fixture() {
  local dir=$1 compat=$2 bt0=$3 bt1=${4:-}
  mkdir -p \
    "$dir/sys/firmware/devicetree/base" \
    "$dir/sys/devices/pci0004:00/0004:00:00.0/power" \
    "$dir/sys/devices/pci0004:00/0004:00:00.0/0004:01:00.0/power" \
    "$dir/sys/devices/pci0007:00/0007:00:00.0/power" \
    "$dir/sys/devices/pci0007:00/0007:00:00.0/0007:01:00.0/power" \
    "$dir/sys/bus/pci/devices" \
    "$dir/sys/bus/platform/devices/a400000.usb/power" \
    "$dir/sys/bus/platform/devices/a400000.usb/xhci-hcd.3.auto/power" \
    "$dir/sys/bus/platform/devices/a600000.usb/power" \
    "$dir/sys/bus/platform/devices/a600000.usb/xhci-hcd.5.auto/power" \
    "$dir/sys/bus/platform/devices/a800000.usb/power" \
    "$dir/sys/bus/platform/drivers/dwc3-qcom" \
    "$dir/sys/devices/platform/soc@0/ac0000.geniqup/a98000.serial/power" \
    "$dir/sys/devices/platform/soc@0/ac0000.geniqup/a98000.serial/serial0/serial0-0" \
    "$dir/sys/class/bluetooth/hci0" \
    "$dir/run"

  if [[ -n $compat ]]; then
    printf 'asus,zenbook-a14-ux3407na\0%s\0' "$compat" >"$dir/sys/firmware/devicetree/base/compatible"
  fi

  # PCIe4 Qualcomm Wi-Fi endpoint + root port
  ln -s "$dir/sys/devices/pci0004:00/0004:00:00.0" "$dir/sys/bus/pci/devices/0004:00:00.0"
  ln -s "$dir/sys/devices/pci0004:00/0004:00:00.0/0004:01:00.0" "$dir/sys/bus/pci/devices/0004:01:00.0"
  printf '0x17cb\n' >"$dir/sys/devices/pci0004:00/0004:00:00.0/vendor"
  printf '0x060400\n' >"$dir/sys/devices/pci0004:00/0004:00:00.0/class"
  printf 'enabled\n' >"$dir/sys/devices/pci0004:00/0004:00:00.0/power/wakeup"
  printf '0x17cb\n' >"$dir/sys/devices/pci0004:00/0004:00:00.0/0004:01:00.0/vendor"
  printf '0x028000\n' >"$dir/sys/devices/pci0004:00/0004:00:00.0/0004:01:00.0/class"
  printf 'enabled\n' >"$dir/sys/devices/pci0004:00/0004:00:00.0/0004:01:00.0/power/wakeup"

  # PCIe7 NVMe endpoint + root port (must not be touched)
  ln -s "$dir/sys/devices/pci0007:00/0007:00:00.0" "$dir/sys/bus/pci/devices/0007:00:00.0"
  ln -s "$dir/sys/devices/pci0007:00/0007:00:00.0/0007:01:00.0" "$dir/sys/bus/pci/devices/0007:01:00.0"
  printf '0x17cb\n' >"$dir/sys/devices/pci0007:00/0007:00:00.0/vendor"
  printf '0x060400\n' >"$dir/sys/devices/pci0007:00/0007:00:00.0/class"
  printf 'enabled\n' >"$dir/sys/devices/pci0007:00/0007:00:00.0/power/wakeup"
  printf '0x1f99\n' >"$dir/sys/devices/pci0007:00/0007:00:00.0/0007:01:00.0/vendor"
  printf '0x010802\n' >"$dir/sys/devices/pci0007:00/0007:00:00.0/0007:01:00.0/class"
  printf 'enabled\n' >"$dir/sys/devices/pci0007:00/0007:00:00.0/0007:01:00.0/power/wakeup"

  # DWC3 USB controllers bound to dwc3-qcom + non-device driver attr (bind)
  : >"$dir/sys/bus/platform/drivers/dwc3-qcom/bind"
  for usb in a400000.usb a600000.usb a800000.usb; do
    ln -s "$dir/sys/bus/platform/devices/$usb" "$dir/sys/bus/platform/drivers/dwc3-qcom/$usb"
  done
  printf 'enabled\n' >"$dir/sys/bus/platform/devices/a400000.usb/power/wakeup"
  printf 'enabled\n' >"$dir/sys/bus/platform/devices/a400000.usb/xhci-hcd.3.auto/power/wakeup"
  printf 'disabled\n' >"$dir/sys/bus/platform/devices/a600000.usb/power/wakeup"
  printf 'enabled\n' >"$dir/sys/bus/platform/devices/a600000.usb/xhci-hcd.5.auto/power/wakeup"
  printf 'enabled\n' >"$dir/sys/bus/platform/devices/a800000.usb/power/wakeup"

  # Bluetooth UART discovered via /sys/class/bluetooth/hci0/device ancestor walk
  ln -s "$dir/sys/bus/platform" "$dir/sys/devices/platform/soc@0/ac0000.geniqup/a98000.serial/subsystem"
  ln -s "$dir/sys/devices/platform/soc@0/ac0000.geniqup/a98000.serial/serial0/serial0-0" "$dir/sys/class/bluetooth/hci0/device"
  printf 'active\n' >"$dir/sys/devices/platform/soc@0/ac0000.geniqup/a98000.serial/power/runtime_status"

  printf '%s\n' "$bt0" >"$dir/bt_0"
  [[ -n $bt1 ]] && printf '%s\n' "$bt1" >"$dir/bt_1"
  cat >"$dir/rfkill" <<EOF
#!/bin/bash
if [[ \${1:-} == "-n" ]]; then
  if [[ \${LC_ALL:-} != "C" ]]; then
    echo "0 bluetooth localized_unblocked"
    exit 0
  fi
  echo "0 bluetooth \$(<"$dir/bt_0")"
  [[ -f "$dir/bt_1" ]] && echo "1 bluetooth \$(<"$dir/bt_1")"
  echo "2 wlan unblocked"
elif [[ \${1:-} == "block" ]]; then
  echo "blocked" >"$dir/bt_\$2"
  echo "suspended" >"$dir/sys/devices/platform/soc@0/ac0000.geniqup/a98000.serial/power/runtime_status"
  echo "block \$2" >>"$dir/rfkill.log"
elif [[ \${1:-} == "unblock" ]]; then
  echo "unblocked" >"$dir/bt_\$2"
  echo "active" >"$dir/sys/devices/platform/soc@0/ac0000.geniqup/a98000.serial/power/runtime_status"
  echo "unblock \$2" >>"$dir/rfkill.log"
fi
EOF
  chmod +x "$dir/rfkill"
}

run_sleep_hook() {
  local dir=$1
  shift
  OMARCHY_GLYMUR_SLEEP_SYSFS="$dir/sys" \
    OMARCHY_GLYMUR_SLEEP_RUN_DIR="$dir/run" \
    OMARCHY_GLYMUR_SLEEP_RFKILL="$dir/rfkill" \
    OMARCHY_GLYMUR_SLEEP_BT_WAIT_MS=100 \
    OMARCHY_GLYMUR_SLEEP_BT_POLL_MS=10 \
    OMARCHY_GLYMUR_SLEEP_BT_SETTLE=0 \
    bash "$sleep_hook" "$@"
}

# 2a. Full pre/post cycle with dynamic Wi-Fi, USB + child xHCI, and mixed BT adapters
f_ok="$test_tmp/sleep-ok"
make_sleep_fixture "$f_ok" qcom,glymur unblocked blocked
run_sleep_hook "$f_ok" pre suspend
[[ $(<"$f_ok/sys/devices/pci0004:00/0004:00:00.0/power/wakeup") == "disabled" &&
   $(<"$f_ok/sys/devices/pci0004:00/0004:00:00.0/0004:01:00.0/power/wakeup") == "disabled" &&
   $(<"$f_ok/sys/devices/pci0007:00/0007:00:00.0/power/wakeup") == "enabled" &&
   $(<"$f_ok/sys/devices/pci0007:00/0007:00:00.0/0007:01:00.0/power/wakeup") == "enabled" ]] ||
  fail "pre suspend must disable only Qualcomm Wi-Fi endpoint and parent root port"
[[ $(<"$f_ok/sys/bus/platform/devices/a400000.usb/power/wakeup") == "disabled" &&
   $(<"$f_ok/sys/bus/platform/devices/a400000.usb/xhci-hcd.3.auto/power/wakeup") == "disabled" &&
   $(<"$f_ok/sys/bus/platform/devices/a600000.usb/power/wakeup") == "disabled" &&
   $(<"$f_ok/sys/bus/platform/devices/a600000.usb/xhci-hcd.5.auto/power/wakeup") == "disabled" &&
   $(<"$f_ok/sys/bus/platform/devices/a800000.usb/power/wakeup") == "disabled" ]] ||
  fail "pre suspend must disable wakeup on all dwc3-qcom controllers and child xhci-hcd devices"
[[ $(<"$f_ok/bt_0") == "blocked" && $(<"$f_ok/bt_1") == "blocked" &&
   $(<"$f_ok/rfkill.log") == "block 0" ]] ||
  fail "pre suspend must soft-block only unblocked BT adapter 0"

# Repeated pre (failed suspend retry) must preserve saved state
run_sleep_hook "$f_ok" pre suspend
run_sleep_hook "$f_ok" post suspend
[[ $(<"$f_ok/sys/bus/platform/devices/a400000.usb/power/wakeup") == "enabled" &&
   $(<"$f_ok/sys/bus/platform/devices/a400000.usb/xhci-hcd.3.auto/power/wakeup") == "enabled" &&
   $(<"$f_ok/sys/bus/platform/devices/a600000.usb/power/wakeup") == "disabled" &&
   $(<"$f_ok/sys/bus/platform/devices/a600000.usb/xhci-hcd.5.auto/power/wakeup") == "enabled" &&
   $(<"$f_ok/sys/bus/platform/devices/a800000.usb/power/wakeup") == "enabled" ]] ||
  fail "post resume must restore only previously enabled USB and child xhci-hcd wakeups"
[[ $(<"$f_ok/bt_0") == "unblocked" && $(<"$f_ok/bt_1") == "blocked" && -z $(ls -A "$f_ok/run") ]] ||
  fail "post resume must restore only previously unblocked BT adapter 0 and clean state"
pass "Glymur sleep hook dynamically handles PCIe Wi-Fi, dwc3-qcom/xHCI, repeated pre, and BT UART suspend"

# 2b. Unplugged child xhci-hcd during sleep does not fail post_resume
f_unplug="$test_tmp/sleep-unplug"
make_sleep_fixture "$f_unplug" qcom,glymur blocked
run_sleep_hook "$f_unplug" pre suspend
rm -rf "$f_unplug/sys/bus/platform/devices/a600000.usb/xhci-hcd.5.auto"
run_sleep_hook "$f_unplug" post suspend
[[ $(<"$f_unplug/sys/bus/platform/devices/a400000.usb/xhci-hcd.3.auto/power/wakeup") == "enabled" &&
   -z $(ls -A "$f_unplug/run") ]] ||
  fail "post resume must tolerate child xhci-hcd removed while suspended"
pass "Glymur sleep hook tolerates child xhci-hcd unplugged during sleep"

# 2c. Non-Glymur board and hibernate are no-ops
f_other="$test_tmp/sleep-other"
make_sleep_fixture "$f_other" qcom,x1e80100 unblocked
run_sleep_hook "$f_other" pre suspend
[[ $(<"$f_other/sys/bus/platform/devices/a400000.usb/power/wakeup") == "enabled" &&
   $(<"$f_other/bt_0") == "unblocked" && ! -e $f_other/rfkill.log ]] ||
  fail "non-Glymur board must be left untouched"

f_hib="$test_tmp/sleep-hib"
make_sleep_fixture "$f_hib" qcom,glymur unblocked
run_sleep_hook "$f_hib" pre hibernate
[[ $(<"$f_hib/sys/bus/platform/devices/a400000.usb/power/wakeup") == "enabled" &&
   $(<"$f_hib/bt_0") == "unblocked" && ! -e $f_hib/rfkill.log ]] ||
  fail "hibernate must skip s2idle sleep hook"
pass "non-Glymur boards and hibernate are safe no-ops"
