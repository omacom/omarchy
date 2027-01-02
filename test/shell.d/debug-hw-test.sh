#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# 1. --help succeeds and documents options, including via omarchy CLI dispatch.
help_out=$("$ROOT/bin/omarchy-debug-hw" --help)
grep -Fq -- '--audit' <<<"$help_out" || fail "help mentions --audit" "$help_out"
grep -Fq -- '--stress' <<<"$help_out" || fail "help mentions --stress" "$help_out"
grep -Fq -- '--sleep' <<<"$help_out" || fail "help mentions --sleep" "$help_out"
grep -Fq -- '--redact' <<<"$help_out" || fail "help mentions --redact" "$help_out"
pass "omarchy-debug-hw --help prints usage"

routed_help=$(PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy" debug hw --help)
grep -Fq -- 'omarchy debug hw' <<<"$routed_help" || fail "omarchy debug hw prints dispatcher help" "$routed_help"
grep -Fq -- 'omarchy-debug-hw' <<<"$routed_help" || fail "omarchy debug hw resolves to omarchy-debug-hw" "$routed_help"
pass "omarchy debug hw routes through omarchy dispatcher"

# 2. Invalid options and values exit non-zero.
! "$ROOT/bin/omarchy-debug-hw" --bogus-flag >/dev/null 2>&1 || fail "rejects unknown flag"
! "$ROOT/bin/omarchy-debug-hw" --duration 0 >/dev/null 2>&1 || fail "rejects zero duration"
! "$ROOT/bin/omarchy-debug-hw" --duration abc >/dev/null 2>&1 || fail "rejects non-numeric duration"
! "$ROOT/bin/omarchy-debug-hw" --sleep --no-sudo >/dev/null 2>&1 || fail "rejects --sleep without sudo"
pass "omarchy-debug-hw rejects invalid flags and arguments"

# 3. Mocked sysfs + large (>100 KiB) dmesg with early Unknown panel warning
#    exercises pipefail safety, EDID capture, devlinks, and --redact behavior.
sys="$test_tmp/sys[1]"
states="$sys/firmware/devicetree/base/cpus/domain-idle-states"
mkdir -p \
  "$states/cluster-sleep-0" \
  "$sys/block/nvme0n1/queue" \
  "$sys/devices/system/cpu/cpu0/cpuidle/state0" \
  "$sys/class/devlink" \
  "$sys/class/drm/card1-eDP-1"

printf 'lenovo,thinkpad-t14s-gen7\0qcom,mahua\0qcom,glymur\0' >"$sys/firmware/devicetree/base/compatible"
printf 'Lenovo ThinkPad T14s Gen 7\0' >"$sys/firmware/devicetree/base/model"
printf '\0\0\0\0' >"$states/cluster-sleep-0/min-residency-us"
printf '\x01\x00\x00\x54' >"$states/cluster-sleep-0/arm,psci-suspend-param"
: >"$states/cluster-sleep-0/system-state"
printf '512\n' >"$sys/block/nvme0n1/queue/max_hw_sectors_kb"
printf '512\n' >"$sys/block/nvme0n1/queue/max_sectors_kb"
printf 'WFI\n' >"$sys/devices/system/cpu/cpu0/cpuidle/state0/name"
printf '42\n' >"$sys/devices/system/cpu/cpu0/cpuidle/state0/usage"
printf '\x00\xff\xff\xff\xff\xff\xff\x00\x0d\xae\xa2\x14\x00\x00\x00\x00' >"$sys/class/drm/card1-eDP-1/edid"

cmdline="$test_tmp/cmdline"
printf 'root=/dev/mapper/root rd.luks.name=secret-uuid=root iommu.passthrough=0\n' >"$cmdline"

dmesg_log="$test_tmp/dmesg.log"
{
  echo "[    0.100] GICv3: SPI 4115 out of range (use ESPI?)"
  echo "[    0.900] panel-simple-dp-aux aux-af6c000.displayport-controller: Unknown panel CMN 0x14a2, using conservative timings"
  echo "[    1.250] pcieport 0005:00:00.0: AER: enabled with IRQ 235"
  for _ in $(seq 1 2000); do
    echo "[    2.000] normal kernel boot padding line to exceed pipe buffer size safely"
  done
} >"$dmesg_log"

mock_hw="$test_tmp/mock-hw"
mkdir -p "$mock_hw"
cat >"$mock_hw/omarchy-hw-platform" <<'SH'
#!/bin/bash
echo "aarch64-qualcomm"
SH
cat >"$mock_hw/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$mock_hw"/*

audit_out=$(
  PATH="$mock_hw:$PATH" \
  OMARCHY_DEBUG_HW_SYSFS="$sys" \
  OMARCHY_DEBUG_HW_PROC_CMDLINE="$cmdline" \
  OMARCHY_DEBUG_HW_DMESG_FILE="$dmesg_log" \
  "$ROOT/bin/omarchy-debug-hw" --audit --no-sudo
)

grep -Fq 'DT compatible: lenovo,thinkpad-t14s-gen7,qcom,mahua,qcom,glymur' <<<"$audit_out" ||
  fail "audit prints DT compatible" "$audit_out"
grep -Fq 'nvme0n1: max_hw_sectors_kb=512 max_sectors_kb=512' <<<"$audit_out" ||
  fail "audit prints NVMe sector limits" "$audit_out"
grep -Fq 'DT cluster_cl5 system-state: yes' <<<"$audit_out" ||
  fail "audit checks cluster_cl5 system-state" "$audit_out"
grep -Fq 'Macro->macro links: MISSING' <<<"$audit_out" ||
  fail "audit flags missing Macro->macro devlinks" "$audit_out"
grep -Fq 'GICv3: SPI 4115 out of range (use ESPI?)' <<<"$audit_out" ||
  fail "audit surfaces GICv3 ESPI warning" "$audit_out"
! grep -Fq 'AER: enabled with IRQ 235' <<<"$audit_out" ||
  fail "audit ignores benign AER enabled line" "$audit_out"
grep -Fq '00 ff ff ff ff ff ff 00 0d ae a2 14 00 00 00 00' <<<"$audit_out" ||
  fail "audit dumps raw EDID even on large (>100 KiB) kernel log" "$audit_out"
pass "omarchy-debug-hw --audit handles large logs, devlinks, warnings, and unknown panel EDID"

check_cluster() {
  local result
  result=$(PATH="$mock_hw:$ROOT/bin:$PATH" OMARCHY_DEBUG_HW_SYSFS="$sys" OMARCHY_DEBUG_HW_DMESG_FILE="$dmesg_log" \
    "$ROOT/bin/omarchy-debug-hw" --audit --redact --no-sudo | sed -n 's/^DT cluster_cl5 system-state: //p')
  [[ $result == "$1" ]] || fail "$2" "$result"
}

printf 'asus,zenbook-14-ux3480qa\0qcom,x1p42100\0' >"$sys/firmware/devicetree/base/compatible"
mv "$states/cluster-sleep-0" "$states/cluster-sleep-1"
mkdir "$states/cluster-sleep-0"
printf '\x01\x00\x00\x44' >"$states/cluster-sleep-0/arm,psci-suspend-param"
: >"$states/cluster-sleep-0/min-residency-us"
check_cluster "yes" "Snapdragon X finds CL5 after CL4"
mv "$states/cluster-sleep-1/system-state" "$states/cluster-sleep-0/"
check_cluster "no" "CL4 system-state does not count for CL5"
pass "omarchy-debug-hw identifies CL5 by its PSCI suspend parameter"

(
  require_platform_fixtures "CL5 fallback by device tree"
  rm "$states/cluster-sleep-1/arm,psci-suspend-param"
  check_cluster "unknown" "missing PSCI parameter leaves CL5 unknown"
  printf 'qcom,sc8280xp\0' >"$sys/firmware/devicetree/base/compatible"
  check_cluster "" "older Snapdragon without CL5 omits the check"
  pass "omarchy-debug-hw distinguishes an unknown CL5 state from an older platform"
)

# 4. --redact hides cmdline and raw EDID.
redacted_out=$(
  PATH="$mock_hw:$PATH" \
  OMARCHY_DEBUG_HW_SYSFS="$sys" \
  OMARCHY_DEBUG_HW_PROC_CMDLINE="$cmdline" \
  OMARCHY_DEBUG_HW_DMESG_FILE="$dmesg_log" \
  "$ROOT/bin/omarchy-debug-hw" --audit --redact --no-sudo
)
! grep -Fq 'secret-uuid' <<<"$redacted_out" || fail "--redact omits cmdline" "$redacted_out"
! grep -Fq 'Unknown Panel Raw EDID' <<<"$redacted_out" || fail "--redact omits raw EDID" "$redacted_out"
pass "omarchy-debug-hw --redact omits cmdline and raw EDID"

# 5. Unavailable kernel log warns instead of reporting clean.
missing_out=$(
  PATH="$mock_hw:$PATH" \
  OMARCHY_DEBUG_HW_SYSFS="$sys" \
  OMARCHY_DEBUG_HW_PROC_CMDLINE="$cmdline" \
  OMARCHY_DEBUG_HW_DMESG_FILE="$test_tmp/does-not-exist.log" \
  "$ROOT/bin/omarchy-debug-hw" --audit --no-sudo
)
grep -Fq '[WARN] kernel log unavailable' <<<"$missing_out" ||
  fail "missing log reports warning instead of none" "$missing_out"
pass "omarchy-debug-hw distinguishes unavailable kernel log from clean log"

# 6. Healthy devlinks + clean log + stress mode with mocked tools preserves unrelated env work_dir.
touch "$sys/class/devlink/platform:7660000.codec--platform:6c90000.codec"
touch "$sys/class/devlink/platform:6c90000.codec--platform:6c80000.soundwire"
printf '[    1.000] clean boot\n' >"$dmesg_log"

guard_dir="$test_tmp/must-survive"
mkdir -p "$guard_dir"
io_dir="$test_tmp/io-cache"
mkdir -p "$io_dir"

mock_bin="$test_tmp/mock-bin"
mkdir -p "$mock_bin"
cat >"$mock_bin/pw-play" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$mock_bin/pw-play"

# Match the two fixture CPUs so spawning workers doesn't consume the sampling window on quota-limited runners.
export PYTHON_CPU_COUNT=2
cpu="$sys/devices/system/cpu"
mkdir -p "$cpu"/cpu{0,1}/cpufreq "$sys/class/thermal"/thermal_zone{0,1}
echo 67500 >"$sys/class/thermal/thermal_zone0/temp"
echo unavailable >"$sys/class/thermal/thermal_zone1/temp"
echo 1438000 >"$cpu/cpu0/cpufreq/cpuinfo_avg_freq"
echo 3417000 >"$cpu/cpu0/cpufreq/scaling_cur_freq"
echo 0 >"$cpu/cpu1/cpufreq/cpuinfo_avg_freq"
echo 2200000 >"$cpu/cpu1/cpufreq/scaling_cur_freq"

stress_out=$(
  work_dir="$guard_dir" \
  PATH="$mock_bin:$mock_hw:$PATH" \
  OMARCHY_DEBUG_HW_SYSFS="$sys" \
  OMARCHY_DEBUG_HW_PROC_CMDLINE="$cmdline" \
  OMARCHY_DEBUG_HW_DMESG_FILE="$dmesg_log" \
  OMARCHY_DEBUG_HW_IO_DIR="$io_dir" \
  "$ROOT/bin/omarchy-debug-hw" --stress --duration 1 --no-sudo
)
[[ -d $guard_dir ]] || fail "stress run did not delete unrelated work_dir from environment"
grep -Fq '[PASS] CPU fork churn:' <<<"$stress_out" || fail "stress ran fork churn" "$stress_out"
grep -Fq 'peak_temp=67.5C' <<<"$stress_out" || fail "stress reads thermal zones from the selected sysfs root" "$stress_out"
grep -Fq 'min_load_freq=1438MHz' <<<"$stress_out" || fail "stress measures the clock under load" "$stress_out"
grep -Fq 'post_max_freq=2200MHz' <<<"$stress_out" || fail "stress prefers measured clocks and falls back per CPU" "$stress_out"
grep -Fq '[PASS] Quiet audio playback (sink=' <<<"$stress_out" || fail "stress ran audio check" "$stress_out"
grep -Fq '[PASS] 0 matching kernel warnings/errors during stress' <<<"$stress_out" || fail "stress checked kernel log delta" "$stress_out"
pass "omarchy-debug-hw --stress succeeds cleanly and preserves unrelated env work_dir"

# 7. Failed audio playback fails the stress run instead of reporting false PASS.
cat >"$mock_bin/pw-play" <<'SH'
#!/bin/bash
echo "mock audio error" >&2
exit 1
SH
chmod +x "$mock_bin/pw-play"

rm "$cpu/cpu1/cpufreq/cpuinfo_avg_freq"
echo 1200000 >"$cpu/cpu1/cpufreq/scaling_cur_freq"
if PATH="$mock_bin:$mock_hw:$PATH" \
  OMARCHY_DEBUG_HW_SYSFS="$sys" \
  OMARCHY_DEBUG_HW_PROC_CMDLINE="$cmdline" \
  OMARCHY_DEBUG_HW_DMESG_FILE="$dmesg_log" \
  OMARCHY_DEBUG_HW_IO_DIR="$io_dir" \
  "$ROOT/bin/omarchy-debug-hw" --stress --duration 1 --no-sudo >"$test_tmp/failed-stress.log" 2>&1; then
  fail "stress fails when pw-play fails"
fi
grep -Fq 'min_load_freq=1200MHz' "$test_tmp/failed-stress.log" || fail "stress falls back when the average clock is missing"
grep -Fq '[FAIL] Quiet audio playback' "$test_tmp/failed-stress.log" || fail "stress reports the playback failure"
pass "omarchy-debug-hw --stress fails on audio playback error"

# 8. omarchy-debug --print --no-sudo integrates redacted hardware audit cleanly.
dbg_bin="$test_tmp/dbg-bin"
mkdir -p "$dbg_bin"
cat >"$dbg_bin/inxi" <<'SH'
#!/bin/bash
echo "mock inxi"
SH
cat >"$dbg_bin/journalctl" <<'SH'
#!/bin/bash
echo "mock journal"
SH
cat >"$dbg_bin/pacman" <<'SH'
#!/bin/bash
echo "omarchy 1.0"
SH
cat >"$dbg_bin/expac" <<'SH'
#!/bin/bash
echo "pkg 1.0"
SH
cat >"$dbg_bin/omarchy-battery-status" <<'SH'
#!/bin/bash
echo "battery ok"
SH
cat >"$dbg_bin/omarchy-debug-hw" <<'SH'
#!/bin/bash
printf 'mock hw audit args:%s\n' "$*"
SH
cat >"$dbg_bin/mv" <<'SH'
#!/bin/bash
exit 1
SH
chmod +x "$dbg_bin"/*

dbg_out=$(PATH="$dbg_bin:$PATH" "$ROOT/bin/omarchy-debug" --print --no-sudo)
grep -Fq 'HARDWARE & KERNEL AUDIT' <<<"$dbg_out" || fail "omarchy-debug includes audit header" "$dbg_out"
grep -Fq 'mock hw audit args:--audit --redact --no-sudo' <<<"$dbg_out" ||
  fail "omarchy-debug passes --audit --redact --no-sudo" "$dbg_out"
pass "omarchy-debug --print --no-sudo includes redacted hardware audit"

# 9. UFS storage is reported in audit and selected for raw O_DIRECT reads while
#    non-UFS sd* devices (e.g. USB sticks) and undersized/RO UFS LUNs are ignored.
#    The non-UFS USB disk (sda) and read-only UFS LUN (sdd) are both larger than
#    the valid UFS target (sdc), so removing the UFS or ro filter breaks selection.
ufs_sys="$test_tmp/ufshc-parent/sys"
ufs_dev="$test_tmp/ufs-dev"
mkdir -p \
  "$ufs_sys/bus/platform/drivers/ufshcd-pci" \
  "$ufs_sys/devices/platform/soc@0/a600000.usb/usb1/host0/target0:0:0/0:0:0:0" \
  "$ufs_sys/devices/platform/soc@0/1d84000.ufshc/host1/target1:0:0/1:0:0:0" \
  "$ufs_sys/devices/pci0000:00/0000:00:12.0/host2/target2:0:0/2:0:0:0" \
  "$ufs_sys/devices/pci0000:00/0000:00:12.0/host2/target2:0:0/2:0:0:1" \
  "$ufs_sys/block/sda/queue" \
  "$ufs_sys/block/sdb/queue" \
  "$ufs_sys/block/sdc/queue" \
  "$ufs_sys/block/sdd/queue" \
  "$ufs_sys/class/devlink" \
  "$ufs_sys/power" \
  "$ufs_dev"
ln -s "$ufs_sys/bus/platform/drivers/ufshcd-pci" "$ufs_sys/devices/pci0000:00/0000:00:12.0/driver"
ln -s "$ufs_sys/devices/platform/soc@0/a600000.usb/usb1/host0/target0:0:0/0:0:0:0" "$ufs_sys/block/sda/device"
ln -s "$ufs_sys/devices/platform/soc@0/1d84000.ufshc/host1/target1:0:0/1:0:0:0" "$ufs_sys/block/sdb/device"
ln -s "$ufs_sys/devices/pci0000:00/0000:00:12.0/host2/target2:0:0/2:0:0:0" "$ufs_sys/block/sdc/device"
ln -s "$ufs_sys/devices/pci0000:00/0000:00:12.0/host2/target2:0:0/2:0:0:1" "$ufs_sys/block/sdd/device"
printf '120\n' >"$ufs_sys/block/sda/queue/max_hw_sectors_kb"
printf '120\n' >"$ufs_sys/block/sda/queue/max_sectors_kb"
printf '4194304\n' >"$ufs_sys/block/sda/size"
printf '0\n' >"$ufs_sys/block/sda/ro"
printf '1024\n' >"$ufs_sys/block/sdb/queue/max_hw_sectors_kb"
printf '1024\n' >"$ufs_sys/block/sdb/queue/max_sectors_kb"
printf '524288\n' >"$ufs_sys/block/sdb/size"
printf '0\n' >"$ufs_sys/block/sdb/ro"
printf '1024\n' >"$ufs_sys/block/sdc/queue/max_hw_sectors_kb"
printf '1024\n' >"$ufs_sys/block/sdc/queue/max_sectors_kb"
printf '2097152\n' >"$ufs_sys/block/sdc/size"
printf '0\n' >"$ufs_sys/block/sdc/ro"
printf '1024\n' >"$ufs_sys/block/sdd/queue/max_hw_sectors_kb"
printf '1024\n' >"$ufs_sys/block/sdd/queue/max_sectors_kb"
printf '4194304\n' >"$ufs_sys/block/sdd/size"
printf '1\n' >"$ufs_sys/block/sdd/ro"
: >"$ufs_dev/sda"
: >"$ufs_dev/sdb"
: >"$ufs_dev/sdc"
: >"$ufs_dev/sdd"

ufs_audit=$(
  PATH="$mock_hw:$PATH" \
  OMARCHY_DEBUG_HW_SYSFS="$ufs_sys" \
  OMARCHY_DEBUG_HW_PROC_CMDLINE="$cmdline" \
  OMARCHY_DEBUG_HW_DMESG_FILE="$dmesg_log" \
  "$ROOT/bin/omarchy-debug-hw" --audit --no-sudo
)
! grep -Fq 'sda:' <<<"$ufs_audit" ||
  fail "audit skips non-UFS sd* even when parent sysfs path contains ufshc" "$ufs_audit"
grep -Fq 'sdb: max_hw_sectors_kb=1024 max_sectors_kb=1024' <<<"$ufs_audit" ||
  fail "audit reports platform UFS block device limits" "$ufs_audit"
grep -Fq 'sdc: max_hw_sectors_kb=1024 max_sectors_kb=1024' <<<"$ufs_audit" ||
  fail "audit reports PCIe ufshcd* block device limits" "$ufs_audit"
pass "omarchy-debug-hw --audit reports UFS storage (ufshc and ufshcd*) and skips non-UFS sd*"

ufs_mock_bin="$test_tmp/ufs-mock-bin"
dd_log="$test_tmp/dd-args.log"
mkdir -p "$ufs_mock_bin"
cat >"$ufs_mock_bin/pw-play" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$ufs_mock_bin/sudo" <<'SH'
#!/bin/bash
[[ ${1:-} == "-n" ]] && shift
case "${1:-}" in
  true) exit 0 ;;
  dd)
    printf '%s\n' "$*" >"${DD_LOG:?}"
    printf '268435456 bytes (268 MB, 256 MiB) copied, 0.25 s, 1.0 GB/s\n' >&2
    exit 0
    ;;
  bash)
    shift
    exec bash "$@"
    ;;
  *)
    exit 1
    ;;
esac
SH
chmod +x "$ufs_mock_bin"/*

sleep_conf="$test_tmp/sleep.conf"
run_ufs_hw() {
  DD_LOG="$dd_log" \
  PATH="$ufs_mock_bin:$mock_hw:$PATH" \
  OMARCHY_DEBUG_HW_SYSFS="$ufs_sys" \
  OMARCHY_DEBUG_HW_DEV="$ufs_dev" \
  OMARCHY_DEBUG_HW_SLEEP_CONF="$sleep_conf" \
  OMARCHY_DEBUG_HW_PROC_CMDLINE="$cmdline" \
  OMARCHY_DEBUG_HW_DMESG_FILE="$dmesg_log" \
  OMARCHY_DEBUG_HW_IO_DIR="$io_dir" \
  "$ROOT/bin/omarchy-debug-hw" "$@"
}

ufs_stress=$(run_ufs_hw --stress --duration 1)
grep -Fq "[INFO] Raw UFS O_DIRECT read ($ufs_dev/sdc) (256 MiB): 268435456 bytes" <<<"$ufs_stress" ||
  fail "stress reads largest writable >=256 MiB UFS block device when no NVMe is present" "$ufs_stress"
[[ -f $dd_log ]] && grep -Fxq "dd if=$ufs_dev/sdc of=/dev/null bs=1M count=256 iflag=direct" "$dd_log" ||
  fail "stress requests a 256 MiB direct read from the selected UFS device" "$(cat "$dd_log" 2>/dev/null || true)"

# Leave the only writable UFS LUN one sector short of the requested read.
printf '524287\n' >"$ufs_sys/block/sdb/size"
rm -f "$dd_log" "$ufs_dev/sdc"
ufs_small_stress=$(run_ufs_hw --stress --duration 1)
grep -Fq '[SKIP] Raw NVMe/UFS O_DIRECT read' <<<"$ufs_small_stress" ||
  fail "stress skips raw read when only undersized/RO UFS LUNs or USB disks exist" "$ufs_small_stress"
[[ ! -f $dd_log ]] || fail "stress did not invoke dd when no eligible UFS LUN exists" "$(cat "$dd_log")"
pass "omarchy-debug-hw --stress runs raw O_DIRECT read on largest writable UFS LUN and skips ineligible disks"

# 10. --sleep honors configured MemorySleepMode=s2idle (writes freeze instead of mem),
#     respects [s2idle]-only mem_sleep when sleep.conf has no override, and uses mem
#     for deep.
printf 's2idle [deep]\n' >"$ufs_sys/power/mem_sleep"
printf '[none] core processors platform devices freezer\n' >"$ufs_sys/power/pm_test"
: >"$ufs_sys/power/state"

cat >"$sleep_conf" <<'CONF'
[Sleep]
MemorySleepMode=s2idle
CONF

sleep_s2idle=$(run_ufs_hw --sleep)
grep -Fq 'configured: s2idle, target: freeze' <<<"$sleep_s2idle" ||
  fail "--sleep targets freeze when MemorySleepMode=s2idle" "$sleep_s2idle"
[[ $(<"$ufs_sys/power/state") == "freeze" ]] ||
  fail "--sleep wrote freeze to /sys/power/state" "$(<"$ufs_sys/power/state")"
[[ $(<"$ufs_sys/power/pm_test") == "none" ]] ||
  fail "--sleep restored pm_test to none" "$(<"$ufs_sys/power/pm_test")"

printf '[s2idle]\n' >"$ufs_sys/power/mem_sleep"
printf '[none] core processors platform devices freezer\n' >"$ufs_sys/power/pm_test"
: >"$sleep_conf"

sleep_s2idle_only=$(run_ufs_hw --sleep)
grep -Fq 'configured: default, target: freeze' <<<"$sleep_s2idle_only" ||
  fail "--sleep targets freeze when mem_sleep only exposes [s2idle]" "$sleep_s2idle_only"
[[ $(<"$ufs_sys/power/state") == "freeze" ]] ||
  fail "--sleep wrote freeze for [s2idle]-only platform" "$(<"$ufs_sys/power/state")"

printf 's2idle [deep]\n' >"$ufs_sys/power/mem_sleep"
printf '[none] core processors platform devices freezer\n' >"$ufs_sys/power/pm_test"
cat >"$sleep_conf" <<'CONF'
[Sleep]
MemorySleepMode=deep
[Other]
MemorySleepMode=s2idle
CONF

sleep_deep=$(run_ufs_hw --sleep)
grep -Fq 'configured: deep, target: mem' <<<"$sleep_deep" ||
  fail "--sleep targets mem when [Sleep] MemorySleepMode=deep" "$sleep_deep"
[[ $(<"$ufs_sys/power/state") == "mem" ]] ||
  fail "--sleep wrote mem to /sys/power/state" "$(<"$ufs_sys/power/state")"
[[ $(<"$ufs_sys/power/pm_test") == "none" ]] ||
  fail "--sleep restored pm_test to none after deep dry-run" "$(<"$ufs_sys/power/pm_test")"
pass "omarchy-debug-hw --sleep respects [Sleep] MemorySleepMode and [s2idle]-only platforms"

# 11. Hung audio playback reports [FAIL] cleanly instead of an unhandled TimeoutExpired traceback.
timeout_mock_bin="$test_tmp/timeout-mock-bin"
mkdir -p "$timeout_mock_bin"
cat >"$timeout_mock_bin/pw-play" <<'SH'
#!/bin/bash
sleep 5
SH
chmod +x "$timeout_mock_bin/pw-play"

if PATH="$timeout_mock_bin:$mock_hw:$PATH" \
  OMARCHY_DEBUG_HW_SYSFS="$sys" \
  OMARCHY_DEBUG_HW_PROC_CMDLINE="$cmdline" \
  OMARCHY_DEBUG_HW_DMESG_FILE="$dmesg_log" \
  OMARCHY_DEBUG_HW_IO_DIR="$io_dir" \
  OMARCHY_DEBUG_HW_AUDIO_TIMEOUT="0.2" \
  "$ROOT/bin/omarchy-debug-hw" --stress --duration 1 --no-sudo >"$test_tmp/timeout-stress.log" 2>&1; then
  fail "stress fails when pw-play times out"
fi
grep -Fq '[FAIL] Quiet audio playback attempt 1/3 timed out after 0.2s' "$test_tmp/timeout-stress.log" ||
  fail "stress reports clean audio timeout failure" "$(cat "$test_tmp/timeout-stress.log")"
! grep -Fq 'Traceback (most recent call last)' "$test_tmp/timeout-stress.log" ||
  fail "stress does not emit a Python traceback on pw-play timeout" "$(cat "$test_tmp/timeout-stress.log")"
pass "omarchy-debug-hw --stress reports hung pw-play cleanly without a traceback"

# 12. --wifi falls back to nmcli when wpa_cli is unavailable and to iwctl when nmcli does not manage the interface.
wifi_nm_bin="$test_tmp/wifi-nm-bin"
nm_log="$test_tmp/nm-actions.log"
mkdir -p "$wifi_nm_bin"
cat >"$wifi_nm_bin/iw" <<'SH'
#!/bin/bash
printf 'phy#0\n\tInterface wlan0\n'
SH
cat >"$wifi_nm_bin/wpa_cli" <<'SH'
#!/bin/bash
echo "Failed to connect to non-global ctrl_ifname: wlan0" >&2
exit 1
SH
cat >"$wifi_nm_bin/nmcli" <<'SH'
#!/bin/bash
if [[ "$*" == *"device show wlan0"* ]]; then
  if [[ "$*" == *"GENERAL.CON-UUID"* ]]; then
    printf '100 (connected)\n11111111-2222-3333-4444-555555555555\n'
  else
    printf '100 (connected)\n'
  fi
  exit 0
fi
{ printf '%d' "$#"; printf '|%s' "$@"; printf '\n'; } >>"${NM_LOG:?}"
exit 0
SH
chmod +x "$wifi_nm_bin"/*

wifi_nm_out=$(
  NM_LOG="$nm_log" \
  PATH="$wifi_nm_bin:$mock_hw:$PATH" \
  OMARCHY_DEBUG_HW_SYSFS="$sys" \
  OMARCHY_DEBUG_HW_PROC_CMDLINE="$cmdline" \
  OMARCHY_DEBUG_HW_DMESG_FILE="$dmesg_log" \
  "$ROOT/bin/omarchy-debug-hw" --wifi --no-sudo
)
grep -Fq '[PASS] wlan0: completed 5 NetworkManager reconnect cycles' <<<"$wifi_nm_out" ||
  fail "--wifi succeeds via nmcli when wpa_cli is unavailable" "$wifi_nm_out"
[[ $(grep -cx '4|connection|down|uuid|11111111-2222-3333-4444-555555555555' "$nm_log") -eq 5 ]] ||
  fail "--wifi ran 5 nmcli connection down calls with exact argv" "$(cat "$nm_log")"
[[ $(grep -cx '4|connection|up|uuid|11111111-2222-3333-4444-555555555555' "$nm_log") -eq 5 ]] ||
  fail "--wifi ran 5 nmcli connection up calls with exact argv" "$(cat "$nm_log")"

wifi_iwd_bin="$test_tmp/wifi-iwd-bin"
iwd_log="$test_tmp/iwd-actions.log"
mkdir -p "$wifi_iwd_bin"
cp "$wifi_nm_bin/iw" "$wifi_nm_bin/wpa_cli" "$wifi_iwd_bin/"
cat >"$wifi_iwd_bin/nmcli" <<'SH'
#!/bin/bash
printf '10 (unmanaged)\n\n'
SH
cat >"$wifi_iwd_bin/iwctl" <<'SH'
#!/bin/bash
if [[ "$*" == "station wlan0 show" ]]; then
  printf '                                 Station: wlan0\n'
  printf '  State                 connected\n'
  printf '  Connected network     Coffee Shop Wi-Fi\n'
  exit 0
fi
{ printf '%d' "$#"; printf '|%s' "$@"; printf '\n'; } >>"${IWD_LOG:?}"
exit 0
SH
chmod +x "$wifi_iwd_bin"/*

wifi_iwd_out=$(
  IWD_LOG="$iwd_log" \
  PATH="$wifi_iwd_bin:$mock_hw:$PATH" \
  OMARCHY_DEBUG_HW_SYSFS="$sys" \
  OMARCHY_DEBUG_HW_PROC_CMDLINE="$cmdline" \
  OMARCHY_DEBUG_HW_DMESG_FILE="$dmesg_log" \
  "$ROOT/bin/omarchy-debug-hw" --wifi --no-sudo
)
grep -Fq '[PASS] wlan0: completed 5 iwd reconnect cycles' <<<"$wifi_iwd_out" ||
  fail "--wifi falls back to iwctl when nmcli reports unmanaged" "$wifi_iwd_out"
[[ $(grep -cx '3|station|wlan0|disconnect' "$iwd_log") -eq 5 ]] ||
  fail "--wifi ran 5 iwctl disconnect calls with exact argv" "$(cat "$iwd_log")"
[[ $(grep -cx '4|station|wlan0|connect|Coffee Shop Wi-Fi' "$iwd_log") -eq 5 ]] ||
  fail "--wifi passed iwd SSID with spaces as a single argument across 5 connect calls" "$(cat "$iwd_log")"

# Managed-but-disconnected nmcli interface skips without falling through to iwctl.
cat >"$wifi_iwd_bin/nmcli" <<'SH'
#!/bin/bash
printf '30 (disconnected)\n\n'
SH
rm -f "$iwd_log"
wifi_nm_skip_out=$(
  IWD_LOG="$iwd_log" \
  PATH="$wifi_iwd_bin:$mock_hw:$PATH" \
  OMARCHY_DEBUG_HW_SYSFS="$sys" \
  OMARCHY_DEBUG_HW_PROC_CMDLINE="$cmdline" \
  OMARCHY_DEBUG_HW_DMESG_FILE="$dmesg_log" \
  "$ROOT/bin/omarchy-debug-hw" --wifi --no-sudo
)
grep -Fq '[SKIP] wlan0: not currently connected (NetworkManager state: 30 (disconnected))' <<<"$wifi_nm_skip_out" ||
  fail "--wifi skips managed disconnected nmcli interface" "$wifi_nm_skip_out"
[[ ! -f $iwd_log ]] || fail "--wifi did not fall through to iwctl when nmcli manages interface" "$(cat "$iwd_log")"
pass "omarchy-debug-hw --wifi supports NetworkManager (nmcli) and standalone iwd (iwctl)"
