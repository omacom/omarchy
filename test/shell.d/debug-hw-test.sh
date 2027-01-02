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
