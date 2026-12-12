#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

leaf="$ROOT/install/hardware/apple/fix-mbp133-amdgpu.sh"
helper="$ROOT/install/hardware/apple/mbp133-amdgpu-stability"
monitor="$ROOT/install/hardware/apple/mbp133-amdgpu-stability-monitor"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
calls="$test_tmp/calls.log"
dmi_product="$test_tmp/product_name"
pci_devices="$test_tmp/sys/bus/pci/devices"
gpu="$pci_devices/0000:01:00.0"
installed_helper="$test_tmp/etc/omarchy/hardware/mbp133-amdgpu-stability"
installed_monitor="$test_tmp/etc/omarchy/hardware/mbp133-amdgpu-stability-monitor"
unit_file="$test_tmp/etc/systemd/system/omarchy-mbp133-amdgpu-stability.service"
timer_file="$test_tmp/etc/systemd/system/omarchy-mbp133-amdgpu-stability.timer"
mkdir -p "$stub_bin" "$gpu" "$(dirname "$unit_file")"
: >"$calls"

cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash

printf 'sudo' >>"$TEST_LOG"
printf '\t%s' "$@" >>"$TEST_LOG"
printf '\n' >>"$TEST_LOG"
"$@"
SH

cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash

printf 'systemctl' >>"$TEST_LOG"
printf '\t%s' "$@" >>"$TEST_LOG"
printf '\n' >>"$TEST_LOG"
SH

cat >"$stub_bin/logger" <<'SH'
#!/bin/bash
:
SH

cat >"$stub_bin/install" <<'SH'
#!/bin/bash

mode=0755
while (($#)); do
  case "$1" in
    -D) shift ;;
    -m) mode=$2; shift 2 ;;
    *) break ;;
  esac
done
source=$1
target=$2
mkdir -p "$(dirname "$target")"
cp "$source" "$target"
chmod "$mode" "$target"
SH

chmod +x "$stub_bin"/*

provide_gpu() {
  mkdir -p "$gpu"
  printf '0x1002\n' >"$gpu/vendor"
  printf '0x67ef\n' >"$gpu/device"
  printf '0x106b\n' >"$gpu/subsystem_vendor"
  printf '0x0160\n' >"$gpu/subsystem_device"
  printf 'auto\n' >"$gpu/power_dpm_force_performance_level"
  printf '0: 214Mhz *\n1: 320Mhz\n7: 907Mhz\n' >"$gpu/pp_dpm_sclk"
  printf '0: 300Mhz *\n1: 1270Mhz\n' >"$gpu/pp_dpm_mclk"
  printf '0: 2.5GT/s, x8 *\n1: 8.0GT/s, x16\n' >"$gpu/pp_dpm_pcie"
}

invoke_leaf() {
  PATH="$stub_bin:$PATH" TEST_LOG="$calls" \
    OMARCHY_INSTALL="$ROOT/install" \
    OMARCHY_MBP133_DMI_PRODUCT="$dmi_product" \
    OMARCHY_MBP133_PCI_DEVICES="$pci_devices" \
    OMARCHY_MBP133_HELPER="$installed_helper" \
    OMARCHY_MBP133_MONITOR="$installed_monitor" \
    OMARCHY_MBP133_UNIT="$unit_file" \
    OMARCHY_MBP133_TIMER="$timer_file" \
    bash -euo pipefail -c 'source "$1"' bash "$leaf" >/dev/null
}

provide_gpu
printf 'MacBookPro13,3\n' >"$dmi_product"
invoke_leaf

[[ -x $installed_helper ]] || fail "Radeon workaround helper is installed"
[[ -x $installed_monitor ]] || fail "Radeon watchdog is installed"
grep -Fxq "ExecStartPre=/usr/bin/timeout --kill-after=2s 10s $installed_helper" "$unit_file" ||
  fail "Radeon service bounds its initial mask apply before starting the watchdog"
grep -Fxq 'Restart=no' "$unit_file" || fail "startup failure must not restart the GPU apply"
grep -Fxq 'TimeoutStartSec=15s' "$unit_file" || fail "startup has a service-level timeout"
grep -Fxq 'TimeoutStopSec=5s' "$unit_file" || fail "service stop is bounded"
grep -Fxq "ExecStart=$installed_monitor" "$unit_file" ||
  fail "Radeon service continuously watches for driver resets"
grep -Fxq 'Before=display-manager.service' "$unit_file" ||
  fail "Radeon workaround applies before the display manager"
if grep -Eq $'^systemctl\t(enable|start|restart|disable|stop)\t' "$calls"; then
  fail "the experimental watchdog must require explicit activation"
fi
[[ $(<"$gpu/power_dpm_force_performance_level") == auto ]] || fail "setup changed the GPU"
pass "the Radeon watchdog is installed without activating it or changing the GPU"

printf '# local policy\n' >>"$unit_file"
: >"$calls"
invoke_leaf
[[ ! -s $calls ]] && grep -Fxq '# local policy' "$unit_file" || fail "replay changed the local service"
pass "repeated setup leaves an existing watchdog alone"

apply_stub="$stub_bin/apply-mclk"
cat >"$apply_stub" <<SH
#!/bin/bash
echo apply >>"$test_tmp/watchdog-applies"
printf 'manual\n' >"$gpu/power_dpm_force_performance_level"
printf '0: 300Mhz\n1: 1270Mhz *\n' >"$gpu/pp_dpm_mclk"
SH
chmod +x "$apply_stub"

provide_gpu
: >"$test_tmp/watchdog-applies"
(
  sleep 0.4
  printf 'auto\n' >"$gpu/power_dpm_force_performance_level"
  printf '0: 300Mhz *\n1: 1270Mhz\n' >"$gpu/pp_dpm_mclk"
) &
reset_pid=$!
set +e
PATH="$stub_bin:$PATH" \
  OMARCHY_MBP133_DMI_PRODUCT="$dmi_product" \
  OMARCHY_MBP133_PCI_DEVICES="$pci_devices" \
  OMARCHY_MBP133_APPLY_HELPER="$apply_stub" \
  timeout 1.2 "$installed_monitor" >/dev/null 2>&1
monitor_status=$?
set -e
wait "$reset_pid"
(( monitor_status == 124 )) || fail "Radeon watchdog stays active"
(( $(wc -l <"$test_tmp/watchdog-applies") >= 2 )) ||
  fail "Radeon watchdog catches a compositor-style mask reset"
pass "Radeon watchdog closes the compositor reset window"

failing_apply_stub="$stub_bin/failing-apply-mclk"
cat >"$failing_apply_stub" <<SH
#!/bin/bash
echo apply >>"$test_tmp/watchdog-failed-applies"
exit 1
SH
chmod +x "$failing_apply_stub"

provide_gpu
: >"$test_tmp/watchdog-failed-applies"
set +e
PATH="$stub_bin:$PATH" \
  OMARCHY_MBP133_DMI_PRODUCT="$dmi_product" \
  OMARCHY_MBP133_PCI_DEVICES="$pci_devices" \
  OMARCHY_MBP133_APPLY_HELPER="$failing_apply_stub" \
  "$installed_monitor" >/dev/null 2>&1
failed_monitor_status=$?
set -e
(( failed_monitor_status == 0 )) || fail "Radeon watchdog stops cleanly after a DPM I/O failure"
(( $(wc -l <"$test_tmp/watchdog-failed-applies") == 1 )) ||
  fail "Radeon watchdog does not retry an unavailable GPU"
pass "Radeon watchdog contains a failed GPU recovery without a retry storm"

# Exercise the startup command generated by the service, without starting a
# real service or touching sysfs. Restart=no above covers the no-retry policy.
startup_line=$(sed -n 's/^ExecStartPre=//p' "$unit_file")
read -r -a startup_command <<<"$startup_line"
startup_command[${#startup_command[@]}-1]=$failing_apply_stub
: >"$test_tmp/watchdog-failed-applies"
set +e
"${startup_command[@]}" >/dev/null 2>&1
startup_status=$?
set -e
(( startup_status == 1 )) || fail "startup propagates the first apply failure"
(( $(wc -l <"$test_tmp/watchdog-failed-applies") == 1 )) ||
  fail "startup runs the failing apply only once"
pass "startup apply failure is bounded and not automatically restarted"

slow_apply_stub="$stub_bin/slow-apply-mclk"
cat >"$slow_apply_stub" <<SH
#!/bin/bash
echo apply >>"$test_tmp/watchdog-slow-applies"
exec sleep 30
SH
chmod +x "$slow_apply_stub"
startup_command[${#startup_command[@]}-1]=$slow_apply_stub
: >"$test_tmp/watchdog-slow-applies"
startup_started=$SECONDS
set +e
timeout --kill-after=2s 15s "${startup_command[@]}" >/dev/null 2>&1
startup_status=$?
set -e
(( startup_status == 124 )) || fail "startup terminates a stalled apply"
(( SECONDS - startup_started < 15 )) || fail "the inner startup deadline fires first"
(( $(wc -l <"$test_tmp/watchdog-slow-applies") == 1 )) ||
  fail "startup does not repeat a stalled apply"
pass "startup apply timeout stops a stalled helper before the service deadline"

OMARCHY_MBP133_DMI_PRODUCT="$dmi_product" \
  OMARCHY_MBP133_PCI_DEVICES="$pci_devices" \
  OMARCHY_MBP133_VERIFY_DPM=0 \
  "$installed_helper" >/dev/null

[[ $(<"$gpu/power_dpm_force_performance_level") == manual ]] ||
  fail "Radeon helper selects manual DPM masks"
[[ $(<"$gpu/pp_dpm_sclk") == "0 1 7" ]] || fail "Radeon core retains every clock level"
[[ $(<"$gpu/pp_dpm_mclk") == 1 ]] || fail "Radeon VRAM is pinned to its highest level"
[[ $(<"$gpu/pp_dpm_pcie") == "0 1" ]] || fail "Radeon PCIe retains every link level"
pass "Radeon helper pins only the highest VRAM clock"

printf 'MacBookPro14,3\n' >"$dmi_product"
rm -f "$unit_file" "$timer_file" "$installed_helper" "$installed_monitor"
: >"$calls"
invoke_leaf
[[ ! -e $unit_file && ! -e $timer_file && ! -e $installed_monitor ]] ||
  fail "other MacBook models are left unchanged"
[[ ! -s $calls ]] || fail "other MacBook models invoke no privileged commands"
pass "Radeon workaround is limited to MacBookPro13,3"

printf 'MacBookPro13,3\n' >"$dmi_product"
printf '0x0161\n' >"$gpu/subsystem_device"
: >"$calls"
invoke_leaf
[[ ! -e $unit_file && ! -e $timer_file && ! -e $installed_monitor ]] ||
  fail "different Radeon boards are left unchanged"
[[ ! -s $calls ]] || fail "different Radeon boards invoke no privileged commands"
pass "Radeon workaround is limited to the validated Apple board"

provide_gpu
touch "$timer_file"
: >"$calls"
invoke_leaf
[[ -f $timer_file && ! -e $unit_file && ! -s $calls ]] || fail "legacy timer was modified"
pass "setup preserves a local timer"
