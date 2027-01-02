#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT
export OMARCHY_DMI_PATH="$tmp_dir/no-dmi"

mkdir -p "$tmp_dir/bin"
# Apple Silicon: a battery not called BAT*, power_now signed by direction, and
# the thresholds and cycle count only under the native path.
mkdir -p "$tmp_dir/power/macsmc-battery"
printf '%s\n' '-10800000' >"$tmp_dir/power/macsmc-battery/power_now"
printf '75\n' >"$tmp_dir/power/macsmc-battery/charge_control_start_threshold"
printf '80\n' >"$tmp_dir/power/macsmc-battery/charge_control_end_threshold"
printf '212\n' >"$tmp_dir/power/macsmc-battery/cycle_count"
cat >"$tmp_dir/bin/upower" <<'STUB'
#!/bin/bash

# A wireless mouse enumerates first, as a battery_ device that is not a power
# supply; the machine's own battery follows it.
if [[ $1 == "-e" ]]; then
  echo "/org/freedesktop/UPower/devices/line_power_macsmc_ac"
  echo "/org/freedesktop/UPower/devices/battery_hidpp_battery_0"
  echo "/org/freedesktop/UPower/devices/battery_${OMARCHY_TEST_NATIVE_PATH//-/_}"
  exit 0
fi

if [[ $1 == "-i" && $2 == */battery_hidpp_battery_0 ]]; then
  cat <<'INFO'
  native-path:          hidpp_battery_0
  model:                Wireless Mouse
  power supply:         no
  state:                discharging
  percentage:           5%
INFO
  exit 0
fi

if [[ $1 == "-i" ]]; then
  cat <<'INFO'
  native-path:          macsmc-battery
  power supply:         yes
  state:                discharging
  energy:               28.3 Wh
  energy-full:          56.7 Wh
  energy-rate:          7.3 W
  time to empty:        2.5 hours
  percentage:           51%
INFO
  exit 0
fi

exit 1
STUB
chmod +x "$tmp_dir/bin/upower"

shell_output=$(OMARCHY_TEST_NATIVE_PATH=macsmc-battery OMARCHY_POWER_SUPPLY_PATH="$tmp_dir/power" PATH="$tmp_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)

grep -Fx $'percentage\t51%' <<<"$shell_output" >/dev/null || fail "battery status reports the machine's battery, not the mouse's"
grep -Fx $'state\tdischarging' <<<"$shell_output" >/dev/null || fail "battery status reports state"
grep -Fx $'rate\t10.8W' <<<"$shell_output" >/dev/null || fail "battery status reports live sysfs power rate"
grep -Fx $'size\t56Wh' <<<"$shell_output" >/dev/null || fail "battery status reports full capacity"
grep -Fx $'time\t2h 37m' <<<"$shell_output" >/dev/null || fail "battery status works the time left out from the draw it shows"
grep -Fx $'cycles\t212' <<<"$shell_output" >/dev/null || fail "battery status reports native-path cycle count"
grep -Fx $'threshold\t75-80%' <<<"$shell_output" >/dev/null || fail "battery status reports native-path charge thresholds"
line_output=$(OMARCHY_TEST_NATIVE_PATH=macsmc-battery OMARCHY_POWER_SUPPLY_PATH="$tmp_dir/power" PATH="$tmp_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status")
[[ $line_output == *$' '"10.8W"$' / '"56Wh" ]] || fail "a draw signed negative still shows in the status line" "$line_output"

# The BAT* name the script used to key on is one of many; CMB0 is another.
mkdir -p "$tmp_dir/power/CMB0"
printf '7300000\n' >"$tmp_dir/power/CMB0/power_now"
sed -i 's/native-path:          macsmc-battery/native-path:          CMB0/' "$tmp_dir/bin/upower"
generic_output=$(OMARCHY_TEST_NATIVE_PATH=CMB0 OMARCHY_POWER_SUPPLY_PATH="$tmp_dir/power" PATH="$tmp_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'rate\t7.3W' <<<"$generic_output" >/dev/null || fail "battery status accepts arbitrary UPower battery paths"
grep -Fx $'time\t3h 53m' <<<"$generic_output" >/dev/null || fail "battery status time left follows the live draw"
pass "battery status supports Apple Silicon and arbitrary native battery paths"

# Firmware that doesn't know the present rate leaves current_now in place but
# gives nothing on read; UPower's rate, from the falling charge, stands.
rm "$tmp_dir/power/CMB0/power_now"
: >"$tmp_dir/power/CMB0/current_now"
printf '12900000\n' >"$tmp_dir/power/CMB0/voltage_now"
unknown_rate_output=$(OMARCHY_TEST_NATIVE_PATH=CMB0 OMARCHY_POWER_SUPPLY_PATH="$tmp_dir/power" PATH="$tmp_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'rate\t7.3W' <<<"$unknown_rate_output" >/dev/null || fail "an unreadable current_now leaves UPower's rate in place" "$unknown_rate_output"
pass "battery status keeps UPower's rate when the battery has no live reading"

# The Surface Pro 11's battery reads 0 cycles; its support package writes the
# Surface EC's count to a file, which stands in for a 0 but never a real count.
surface_dir="$tmp_dir/surface-pro-11-battery"
mkdir -p "$surface_dir"
cycles_output() {
  OMARCHY_SURFACE_BATTERY_DIR="$surface_dir" OMARCHY_TEST_NATIVE_PATH=CMB0 OMARCHY_POWER_SUPPLY_PATH="$tmp_dir/power" \
    PATH="$tmp_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell
}
printf '0\n' >"$tmp_dir/power/CMB0/cycle_count"
grep -Fx $'cycles\t0' <<<"$(cycles_output)" >/dev/null || fail "a battery's 0 cycles stand without the Surface EC's count"
printf '148\n' >"$surface_dir/cycle-count"
grep -Fx $'cycles\t148' <<<"$(cycles_output)" >/dev/null || fail "the Surface EC's cycle count replaces the battery's 0"
rm "$tmp_dir/power/CMB0/cycle_count"
grep -Fx $'cycles\t148' <<<"$(cycles_output)" >/dev/null || fail "the Surface EC's cycle count stands in for a missing one"
printf '212\n' >"$tmp_dir/power/CMB0/cycle_count"
grep -Fx $'cycles\t212' <<<"$(cycles_output)" >/dev/null || fail "a battery's own cycle count wins over the Surface EC's"
printf '0\n' >"$tmp_dir/power/CMB0/cycle_count"
printf 'unknown\n' >"$surface_dir/cycle-count"
grep -Fx $'cycles\t0' <<<"$(cycles_output)" >/dev/null || fail "an unreadable Surface EC count is ignored"
rm -r "$surface_dir" "$tmp_dir/power/CMB0/cycle_count"
pass "battery status takes the Surface EC's cycle count when the battery reports none"

# An 80% hold threshold doesn't trip while the battery is still below it.
hold_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir" "$hold_dir"' EXIT

mkdir -p "$hold_dir/bin" "$hold_dir/power/BAT0" "$hold_dir/power/ac"
printf 'Mains\n' >"$hold_dir/power/ac/type"
printf '1\n' >"$hold_dir/power/ac/online"
printf '80\n' >"$hold_dir/power/BAT0/charge_control_end_threshold"
cat >"$hold_dir/bin/upower" <<'STUB'
#!/bin/bash

if [[ $1 == "-e" ]]; then
  echo "/org/freedesktop/UPower/devices/battery_BAT0"
  exit 0
fi

if [[ $1 == "-i" ]]; then
  cat <<'INFO'
  native-path:          BAT0
  power supply:         yes
  state:                charging
  energy-full:          69.6 Wh
  energy-rate:          0.1 W
  time to full:         0.2 hours
  percentage:           79.5%
  charge-end-threshold: 80%
INFO
  exit 0
fi

exit 1
STUB
chmod +x "$hold_dir/bin/upower"

hold_output=$(OMARCHY_POWER_SUPPLY_PATH="$hold_dir/power" PATH="$hold_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)

grep -Fx $'state\tcharging' <<<"$hold_output" >/dev/null || fail "a hold below its threshold is still charging"
pass "battery status doesn't trip a hold early"

# Once the battery reaches the threshold, idle charging is holding.
sed -i 's/percentage:           79.5%/percentage:           80.0%/' "$hold_dir/bin/upower"
held_output=$(OMARCHY_POWER_SUPPLY_PATH="$hold_dir/power" PATH="$hold_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'percentage\t80%' <<<"$held_output" >/dev/null || fail "threshold percentage still displays as 80%"
grep -Fx $'state\tholding' <<<"$held_output" >/dev/null || fail "idle charging at the threshold is holding"
pass "battery status reports holding once the raw percentage reaches the threshold"

# Charging counts up to the charge limit, not to a full battery.
printf '27800000\n' >"$hold_dir/power/BAT0/power_now"
sed -i 's/percentage:           80.0%/percentage:           40.0%/; s/energy-full:          69.6 Wh/energy:               27.84 Wh\n  energy-full:          69.6 Wh/' "$hold_dir/bin/upower"
charging_output=$(OMARCHY_POWER_SUPPLY_PATH="$hold_dir/power" PATH="$hold_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'time\t1h' <<<"$charging_output" >/dev/null || fail "time to full counts up to the charge limit" "$charging_output"
pass "battery status times charging to the charge limit"

# UPower's own estimate stands in when the draw is too small to divide by...
printf '100000\n' >"$hold_dir/power/BAT0/power_now"
idle_output=$(OMARCHY_POWER_SUPPLY_PATH="$hold_dir/power" PATH="$hold_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'time\t12m' <<<"$idle_output" >/dev/null || fail "a negligible draw falls back to UPower's time" "$idle_output"

# ...and when the energy reading is missing.
printf '27800000\n' >"$hold_dir/power/BAT0/power_now"
sed -i '/energy:               27.84 Wh/d' "$hold_dir/bin/upower"
unread_output=$(OMARCHY_POWER_SUPPLY_PATH="$hold_dir/power" PATH="$hold_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'time\t12m' <<<"$unread_output" >/dev/null || fail "a missing energy reading falls back to UPower's time" "$unread_output"
pass "battery status falls back to UPower's time when it cannot work it out"

# Another battery's charge limit does not shorten this one's time to full.
sed -i 's/energy-full:          69.6 Wh/energy:               27.84 Wh\n  energy-full:          69.6 Wh/' "$hold_dir/bin/upower"
rm "$hold_dir/power/BAT0/charge_control_end_threshold"
sed -i '/charge-end-threshold: 80%/d' "$hold_dir/bin/upower"
mkdir -p "$hold_dir/power/BAT1"
printf '60\n' >"$hold_dir/power/BAT1/charge_control_end_threshold"
unlimited_output=$(OMARCHY_POWER_SUPPLY_PATH="$hold_dir/power" PATH="$hold_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'time\t1h 30m' <<<"$unlimited_output" >/dev/null || fail "time to full ignores another battery's charge limit" "$unlimited_output"
pass "battery status times charging to its own battery's limit"

# The status line and its durations follow the Omarchy language.
echo "da" >"$tmp_dir/language"
danish_output=$(OMARCHY_LANGUAGE_FILE="$tmp_dir/language" OMARCHY_POWER_SUPPLY_PATH="$hold_dir/power" PATH="$hold_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status")
[[ $danish_output == "Batteri 40%  ·  1 t 30 min til fuld  ·  "* ]] || fail "battery status reads in the Omarchy language" "$danish_output"
danish_time=$(OMARCHY_LANGUAGE_FILE="$tmp_dir/language" OMARCHY_POWER_SUPPLY_PATH="$hold_dir/power" PATH="$hold_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'time\t1 t 30 min' <<<"$danish_time" >/dev/null || fail "battery status durations follow the Omarchy language" "$danish_time"
pass "battery status reads in the Omarchy language"

# A full battery says so, with no time to count and no 0W draw.
cat >"$hold_dir/bin/upower" <<'STUB'
#!/bin/bash

if [[ $1 == "-e" ]]; then
  echo "/org/freedesktop/UPower/devices/battery_BAT0"
  exit 0
fi

if [[ $1 == "-i" ]]; then
  cat <<'INFO'
  native-path:          BAT0
  power supply:         yes
  state:                fully-charged
  energy:               53.2 Wh
  energy-full:          53.2 Wh
  energy-rate:          0 W
  percentage:           100%
INFO
  exit 0
fi

exit 1
STUB
printf '0\n' >"$hold_dir/power/BAT0/power_now"
full_output=$(OMARCHY_POWER_SUPPLY_PATH="$hold_dir/power" PATH="$hold_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status")
[[ $full_output == "Battery 100%  ·  Fully charged  ·  53Wh" ]] || fail "a full battery shows no time or draw" "$full_output"

# A load bigger than the adapter drains a battery still reading 100%.
sed -i 's/state:                fully-charged/state:                discharging/' "$hold_dir/bin/upower"
printf '10000000\n' >"$hold_dir/power/BAT0/power_now"
draining_output=$(OMARCHY_POWER_SUPPLY_PATH="$hold_dir/power" PATH="$hold_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status")
[[ $draining_output == "Battery 100%  ·  5h 19m left  ·  "*"10W"*"53Wh" ]] || fail "a battery draining on AC at 100% is not fully charged" "$draining_output"
sed -i 's/state:                discharging/state:                fully-charged/' "$hold_dir/bin/upower"

# A battery with no time estimate and no capacity reading leaves both out.
sed -i 's/state:                fully-charged/state:                discharging/; s/percentage:           100%/percentage:           60%/; /energy/d' "$hold_dir/bin/upower"
printf '0\n' >"$hold_dir/power/ac/online"
printf '9000000\n' >"$hold_dir/power/BAT0/power_now"
sparse_output=$(OMARCHY_POWER_SUPPLY_PATH="$hold_dir/power" PATH="$hold_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status")
[[ $sparse_output == "Battery 60%  ·  "$' '"9W" ]] || fail "missing readings drop out of the status line" "$sparse_output"
pass "battery status leaves out readings it doesn't have"

# UPower 1.91+ prints hwdb 75/80% thresholds even when disabled (sysfs is 100%).
# Battery health and charge limit state must reflect reality, not hwdb defaults.
hwdb_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir" "$hold_dir" "$hwdb_dir"' EXIT
mkdir -p "$hwdb_dir/bin" "$hwdb_dir/power/BAT1" "$hwdb_dir/power/ACAD" "$hwdb_dir/sleep-run" "$hwdb_dir/sleep-state" "$hwdb_dir/bat-state"
printf 'Mains\n' >"$hwdb_dir/power/ACAD/type"
printf '0\n' >"$hwdb_dir/power/ACAD/online"
printf 'Battery\n' >"$hwdb_dir/power/BAT1/type"
printf '1\n' >"$hwdb_dir/power/BAT1/present"
printf '100\n' >"$hwdb_dir/power/BAT1/charge_control_end_threshold"
printf '0\n' >"$hwdb_dir/power/BAT1/charge_control_start_threshold"
printf '300000\n' >"$hwdb_dir/power/BAT1/current_now"
printf '17000000\n' >"$hwdb_dir/power/BAT1/voltage_now"
cat >"$hwdb_dir/bin/upower" <<'STUB'
#!/bin/bash
if [[ $1 == "-e" ]]; then
  echo "/org/freedesktop/UPower/devices/battery_BAT1"
  exit 0
fi
if [[ $1 == "-i" ]]; then
  cat <<'INFO'
  native-path:          BAT1
  power supply:         yes
  state:                discharging
  energy:               55.0 Wh
  energy-full:          63.5 Wh
  energy-full-design:   72.6 Wh
  energy-rate:          5.1 W
  percentage:           87%
  charge-start-threshold:        75%
  charge-end-threshold:          80%
  charge-threshold-supported:    yes
  charge-threshold-enabled:      yes
INFO
  exit 0
fi
exit 1
STUB
chmod +x "$hwdb_dir/bin/upower"

hwdb_out=$(OMARCHY_POWER_SUPPLY_PATH="$hwdb_dir/power" OMARCHY_SLEEP_RUN_DIR="$hwdb_dir/sleep-run" OMARCHY_SLEEP_STATE_DIR="$hwdb_dir/sleep-state" OMARCHY_BATTERY_STATE_DIR="$hwdb_dir/bat-state" PATH="$hwdb_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'health\t87%' <<<"$hwdb_out" >/dev/null || fail "battery status computes health from full/design energy" "$hwdb_out"
grep -Fx $'limit_supported\t1' <<<"$hwdb_out" >/dev/null || fail "battery status reports charge limit support" "$hwdb_out"
grep -Fx $'limit_state\toff' <<<"$hwdb_out" >/dev/null || fail "sysfs 100% overrides UPower hwdb default threshold" "$hwdb_out"
grep -Fx $'limit_end\t80' <<<"$hwdb_out" >/dev/null || fail "battery status keeps UPower target limit for the 80% button" "$hwdb_out"
! grep -q '^threshold'$'\t' <<<"$hwdb_out" || fail "disabled hwdb threshold is not emitted as active" "$hwdb_out"

# Top-up-once marker reports limit_state=once when limit is off.
printf '1795760000\n' >"$hwdb_dir/bat-state/top-up-once"
once_out=$(OMARCHY_POWER_SUPPLY_PATH="$hwdb_dir/power" OMARCHY_SLEEP_RUN_DIR="$hwdb_dir/sleep-run" OMARCHY_SLEEP_STATE_DIR="$hwdb_dir/sleep-state" OMARCHY_BATTERY_STATE_DIR="$hwdb_dir/bat-state" PATH="$hwdb_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'limit_state\tonce' <<<"$once_out" >/dev/null || fail "top-up-once marker sets limit_state=once" "$once_out"
pass "battery status reports health, accurate limit state, and top-up-once"

# Sleep drain hook: charge-based battery (voltage_min_design), S0ix wrap guard,
# and battery-status --shell exposure.
mkdir -p "$hwdb_dir/suspend_stats" "$hwdb_dir/cpuidle"
printf '[s2idle]\n' >"$hwdb_dir/mem_sleep"
printf '1000.00 0.00\n' >"$hwdb_dir/uptime"
printf '4000000\n' >"$hwdb_dir/power/BAT1/charge_now"
printf '4640000\n' >"$hwdb_dir/power/BAT1/charge_full"
printf '15640000\n' >"$hwdb_dir/power/BAT1/voltage_min_design"
printf '10000000\n' >"$hwdb_dir/cpuidle/low_power_idle_system_residency_us"

sleep_env=(
  OMARCHY_POWER_SUPPLY_PATH="$hwdb_dir/power"
  OMARCHY_SLEEP_RUN_DIR="$hwdb_dir/sleep-run"
  OMARCHY_SLEEP_STATE_DIR="$hwdb_dir/sleep-state"
  OMARCHY_SUSPEND_STATS_PATH="$hwdb_dir/suspend_stats"
  OMARCHY_CPUIDLE_PATH="$hwdb_dir/cpuidle"
  OMARCHY_MEM_SLEEP_PATH="$hwdb_dir/mem_sleep"
  OMARCHY_UPTIME_PATH="$hwdb_dir/uptime"
  OMARCHY_PMC_DEBUG_PATH="$hwdb_dir/no-pmc"
  OMARCHY_AMD_PMC_DEBUG_PATH="$hwdb_dir/no-amd"
  OMARCHY_QCOM_STATS_DEBUG_PATH="$hwdb_dir/no-qcom"
)

env "${sleep_env[@]}" "$ROOT/default/systemd/system-sleep/omarchy-sleep-stats" pre suspend

# Simulate 2-hour battery sleep with ~2% drain and 95% S0ix residency.
printf '8200.00 0.00\n' >"$hwdb_dir/uptime"
printf '3907200\n' >"$hwdb_dir/power/BAT1/charge_now"
printf '6840000000\n' >"$hwdb_dir/suspend_stats/last_hw_sleep"
printf '10000000\n' >"$hwdb_dir/cpuidle/low_power_idle_system_residency_us"
env "${sleep_env[@]}" "$ROOT/default/systemd/system-sleep/omarchy-sleep-stats" post suspend

sleep_out=$(OMARCHY_POWER_SUPPLY_PATH="$hwdb_dir/power" OMARCHY_SLEEP_RUN_DIR="$hwdb_dir/sleep-run" OMARCHY_SLEEP_STATE_DIR="$hwdb_dir/sleep-state" OMARCHY_BATTERY_STATE_DIR="$hwdb_dir/bat-state" PATH="$hwdb_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'sleep_duration\t2h' <<<"$sleep_out" >/dev/null || fail "battery status formats last sleep duration" "$sleep_out"
grep -Fx $'sleep_drain_pct_hr\t1.0%/h' <<<"$sleep_out" >/dev/null || fail "battery status reports sleep drain rate in %/h" "$sleep_out"
grep -Fx $'sleep_drain_w\t0.7W' <<<"$sleep_out" >/dev/null || fail "battery status reports sleep drain in watts" "$sleep_out"
grep -Fx $'sleep_s0ix\t95%' <<<"$sleep_out" >/dev/null || fail "battery status reports S0ix residency" "$sleep_out"
grep -Fx $'sleep_mode\ts2idle' <<<"$sleep_out" >/dev/null || fail "battery status reports sleep mode" "$sleep_out"
grep -Fx $'sleep_standby_hours\t87.3' <<<"$sleep_out" >/dev/null || fail "battery status computes remaining standby hours from sysfs energy and sleep draw" "$sleep_out"

# Dual-battery standby sums remaining energy across all present system batteries.
dual_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir" "$hold_dir" "$hwdb_dir" "$dual_dir"' EXIT
mkdir -p "$dual_dir/power/BAT0" "$dual_dir/power/BAT1" "$dual_dir/sleep-run" "$dual_dir/sleep-state" "$dual_dir/bat-state"
printf 'Battery\n' >"$dual_dir/power/BAT0/type"
printf '1\n' >"$dual_dir/power/BAT0/present"
printf '20000000\n' >"$dual_dir/power/BAT0/energy_now"
printf 'Battery\n' >"$dual_dir/power/BAT1/type"
printf '1\n' >"$dual_dir/power/BAT1/present"
printf '20000000\n' >"$dual_dir/power/BAT1/energy_now"
cat >"$dual_dir/sleep-run/last-sleep" <<'SLEEP'
mode	s2idle
duration_s	3600
ac_plugged	0
delta_pct	2.0
drain_pct_hr	2.0
drain_w	1.0
SLEEP
dual_out=$(OMARCHY_POWER_SUPPLY_PATH="$dual_dir/power" OMARCHY_SLEEP_RUN_DIR="$dual_dir/sleep-run" OMARCHY_SLEEP_STATE_DIR="$dual_dir/sleep-state" OMARCHY_BATTERY_STATE_DIR="$dual_dir/bat-state" PATH="$hwdb_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'sleep_standby_hours\t40.0' <<<"$dual_out" >/dev/null || fail "battery status sums remaining energy across dual batteries for standby" "$dual_out"

# After a reboot clears /run/omarchy/last-sleep, fall back to persistent sleep history.
rm -f "$hwdb_dir/sleep-run/last-sleep"
reboot_sleep_out=$(OMARCHY_POWER_SUPPLY_PATH="$hwdb_dir/power" OMARCHY_SLEEP_RUN_DIR="$hwdb_dir/sleep-run" OMARCHY_SLEEP_STATE_DIR="$hwdb_dir/sleep-state" OMARCHY_BATTERY_STATE_DIR="$hwdb_dir/bat-state" PATH="$hwdb_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'sleep_drain_w\t0.7W' <<<"$reboot_sleep_out" >/dev/null || fail "battery status falls back to persistent sleep history after reboot" "$reboot_sleep_out"
grep -Fx $'sleep_s0ix\t95%' <<<"$reboot_sleep_out" >/dev/null || fail "persistent sleep history preserves S0ix residency" "$reboot_sleep_out"

# Stale (>7d) sleep history is ignored after a reboot.
stale_dir=$(mktemp -d)
mkdir -p "$stale_dir/sleep-run" "$stale_dir/sleep-state"
printf '1000000\ts2idle\t7200\t0\t2.0\t1.40\t1.0\t0.7\t95\n' >"$stale_dir/sleep-state/sleep-history.tsv"
stale_out=$(OMARCHY_POWER_SUPPLY_PATH="$hwdb_dir/power" OMARCHY_SLEEP_RUN_DIR="$stale_dir/sleep-run" OMARCHY_SLEEP_STATE_DIR="$stale_dir/sleep-state" OMARCHY_BATTERY_STATE_DIR="$hwdb_dir/bat-state" PATH="$hwdb_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
! grep -q '^sleep_drain_w'$'\t' <<<"$stale_out" || fail "stale sleep history older than 7 days is ignored" "$stale_out"
rm -rf "$stale_dir"

# Wrapped PMC counter (>105% of wall time) is rejected instead of emitting >100% S0ix.
printf '8200.00 0.00\n' >"$hwdb_dir/uptime"
env "${sleep_env[@]}" "$ROOT/default/systemd/system-sleep/omarchy-sleep-stats" pre suspend
printf '11800.00 0.00\n' >"$hwdb_dir/uptime"
printf '3850000\n' >"$hwdb_dir/power/BAT1/charge_now"
printf '523986009990\n' >"$hwdb_dir/suspend_stats/last_hw_sleep"
printf '999999999999\n' >"$hwdb_dir/cpuidle/low_power_idle_system_residency_us"
env "${sleep_env[@]}" "$ROOT/default/systemd/system-sleep/omarchy-sleep-stats" post suspend

wrap_out=$(OMARCHY_POWER_SUPPLY_PATH="$hwdb_dir/power" OMARCHY_SLEEP_RUN_DIR="$hwdb_dir/sleep-run" OMARCHY_SLEEP_STATE_DIR="$hwdb_dir/sleep-state" OMARCHY_BATTERY_STATE_DIR="$hwdb_dir/bat-state" PATH="$hwdb_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
! grep -q '^sleep_s0ix'$'\t' <<<"$wrap_out" || fail "wrapped S0ix counter is suppressed" "$wrap_out"

# On sleeps longer than 2^32 us (~71.6m), Intel's 32-bit last_hw_sleep counter
# wraps modulo 2^32 (e.g. 3.76e9 us out of 29.55e9 us = bogus 13%). When the
# valid 64-bit cpuidle LPI counter proves deep idle exceeded 2^32 us, fall back
# to LPI instead of reporting the wrapped remainder.
wrap32_dir=$(mktemp -d)
mkdir -p "$wrap32_dir/sleep-run" "$wrap32_dir/sleep-state"
printf '1000.00 0.00\n' >"$hwdb_dir/uptime"
printf '100000000\n' >"$hwdb_dir/cpuidle/low_power_idle_system_residency_us"
printf '4800000\n' >"$hwdb_dir/power/BAT1/charge_now"
env "${sleep_env[@]}" OMARCHY_SLEEP_RUN_DIR="$wrap32_dir/sleep-run" OMARCHY_SLEEP_STATE_DIR="$wrap32_dir/sleep-state" \
  "$ROOT/default/systemd/system-sleep/omarchy-sleep-stats" pre suspend
printf '30549.00 0.00\n' >"$hwdb_dir/uptime"
printf '4680000\n' >"$hwdb_dir/power/BAT1/charge_now"
printf '3759352432\n' >"$hwdb_dir/suspend_stats/last_hw_sleep"
printf '29629000000\n' >"$hwdb_dir/cpuidle/low_power_idle_system_residency_us"
env "${sleep_env[@]}" OMARCHY_SLEEP_RUN_DIR="$wrap32_dir/sleep-run" OMARCHY_SLEEP_STATE_DIR="$wrap32_dir/sleep-state" \
  "$ROOT/default/systemd/system-sleep/omarchy-sleep-stats" post suspend
grep -Fx $'s0ix_pct\t100' "$wrap32_dir/sleep-run/last-sleep" >/dev/null || fail "32-bit wrapped last_hw_sleep on >71.6m sleep falls back to 64-bit LPI" "$(cat "$wrap32_dir/sleep-run/last-sleep")"
rm -rf "$wrap32_dir"

# AC-plugged sleep is not reported as battery drain when no qualifying battery
# sleep exists in history.
ac_only_dir=$(mktemp -d)
mkdir -p "$ac_only_dir/sleep-run" "$ac_only_dir/sleep-state"
printf '1\n' >"$hwdb_dir/power/ACAD/online"
printf '11800.00 0.00\n' >"$hwdb_dir/uptime"
env "${sleep_env[@]}" OMARCHY_SLEEP_RUN_DIR="$ac_only_dir/sleep-run" OMARCHY_SLEEP_STATE_DIR="$ac_only_dir/sleep-state" \
  "$ROOT/default/systemd/system-sleep/omarchy-sleep-stats" pre suspend
printf '15400.00 0.00\n' >"$hwdb_dir/uptime"
printf '4640000\n' >"$hwdb_dir/power/BAT1/charge_now"
env "${sleep_env[@]}" OMARCHY_SLEEP_RUN_DIR="$ac_only_dir/sleep-run" OMARCHY_SLEEP_STATE_DIR="$ac_only_dir/sleep-state" \
  "$ROOT/default/systemd/system-sleep/omarchy-sleep-stats" post suspend
ac_only_out=$(OMARCHY_POWER_SUPPLY_PATH="$hwdb_dir/power" OMARCHY_SLEEP_RUN_DIR="$ac_only_dir/sleep-run" OMARCHY_SLEEP_STATE_DIR="$ac_only_dir/sleep-state" OMARCHY_BATTERY_STATE_DIR="$hwdb_dir/bat-state" PATH="$hwdb_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
! grep -q '^sleep_duration'$'\t' <<<"$ac_only_out" || fail "AC-plugged sleep is not reported as battery drain" "$ac_only_out"
rm -rf "$ac_only_dir"

# A subsequent AC sleep or brief (<5m) sleep preserves the last qualifying
# battery sleep from history instead of clearing Deep sleep / Stand-by to empty.
printf '11800.00 0.00\n' >"$hwdb_dir/uptime"
env "${sleep_env[@]}" "$ROOT/default/systemd/system-sleep/omarchy-sleep-stats" pre suspend
printf '15400.00 0.00\n' >"$hwdb_dir/uptime"
printf '4640000\n' >"$hwdb_dir/power/BAT1/charge_now"
env "${sleep_env[@]}" "$ROOT/default/systemd/system-sleep/omarchy-sleep-stats" post suspend
ac_fallback_out=$(OMARCHY_POWER_SUPPLY_PATH="$hwdb_dir/power" OMARCHY_SLEEP_RUN_DIR="$hwdb_dir/sleep-run" OMARCHY_SLEEP_STATE_DIR="$hwdb_dir/sleep-state" OMARCHY_BATTERY_STATE_DIR="$hwdb_dir/bat-state" PATH="$hwdb_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'sleep_duration\t1h' <<<"$ac_fallback_out" >/dev/null || fail "AC sleep falls back to the last qualifying battery sleep in history" "$ac_fallback_out"

printf '0\n' >"$hwdb_dir/power/ACAD/online"
printf '15400.00 0.00\n' >"$hwdb_dir/uptime"
env "${sleep_env[@]}" "$ROOT/default/systemd/system-sleep/omarchy-sleep-stats" pre suspend
printf '15520.00 0.00\n' >"$hwdb_dir/uptime"
printf '4639000\n' >"$hwdb_dir/power/BAT1/charge_now"
env "${sleep_env[@]}" "$ROOT/default/systemd/system-sleep/omarchy-sleep-stats" post suspend
short_fallback_out=$(OMARCHY_POWER_SUPPLY_PATH="$hwdb_dir/power" OMARCHY_SLEEP_RUN_DIR="$hwdb_dir/sleep-run" OMARCHY_SLEEP_STATE_DIR="$hwdb_dir/sleep-state" OMARCHY_BATTERY_STATE_DIR="$hwdb_dir/bat-state" PATH="$hwdb_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'sleep_duration\t1h' <<<"$short_fallback_out" >/dev/null || fail "brief (<5m) sleep falls back to the last qualifying battery sleep in history" "$short_fallback_out"

# USB-C external power (e.g. Qualcomm qcom-battmgr-usb where Mains stays offline)
# counts as external power for both omarchy-sleep-stats and charge holding.
usbc_dir=$(mktemp -d)
mkdir -p "$usbc_dir/power/qcom-battmgr-ac" "$usbc_dir/power/qcom-battmgr-usb" "$usbc_dir/power/qcom-battmgr-bat" \
  "$usbc_dir/sleep-run" "$usbc_dir/sleep-state" "$usbc_dir/bat-state" "$usbc_dir/bin"
printf 'Mains\n' >"$usbc_dir/power/qcom-battmgr-ac/type"
printf '0\n' >"$usbc_dir/power/qcom-battmgr-ac/online"
printf 'USB\n' >"$usbc_dir/power/qcom-battmgr-usb/type"
printf '1\n' >"$usbc_dir/power/qcom-battmgr-usb/online"
printf 'Battery\n' >"$usbc_dir/power/qcom-battmgr-bat/type"
printf '1\n' >"$usbc_dir/power/qcom-battmgr-bat/present"
printf 'Not charging\n' >"$usbc_dir/power/qcom-battmgr-bat/status"
printf '40000000\n' >"$usbc_dir/power/qcom-battmgr-bat/energy_now"
printf '50000000\n' >"$usbc_dir/power/qcom-battmgr-bat/energy_full"
printf '80\n' >"$usbc_dir/power/qcom-battmgr-bat/charge_control_end_threshold"
printf 's2idle [deep]\n' >"$usbc_dir/mem_sleep"
printf '1000.00 0.00\n' >"$usbc_dir/uptime"
usbc_env=(
  OMARCHY_POWER_SUPPLY_PATH="$usbc_dir/power"
  OMARCHY_SLEEP_RUN_DIR="$usbc_dir/sleep-run"
  OMARCHY_SLEEP_STATE_DIR="$usbc_dir/sleep-state"
  OMARCHY_MEM_SLEEP_PATH="$usbc_dir/mem_sleep"
  OMARCHY_UPTIME_PATH="$usbc_dir/uptime"
  OMARCHY_SUSPEND_STATS_PATH="$usbc_dir/suspend_stats"
  OMARCHY_CPUIDLE_PATH="$usbc_dir/no-cpuidle"
  OMARCHY_PMC_DEBUG_PATH="$usbc_dir/no-pmc"
  OMARCHY_AMD_PMC_DEBUG_PATH="$usbc_dir/no-amd"
  OMARCHY_QCOM_STATS_DEBUG_PATH="$usbc_dir/qcom_stats"
)
env "${usbc_env[@]}" "$ROOT/default/systemd/system-sleep/omarchy-sleep-stats" pre suspend
printf '4600.00 0.00\n' >"$usbc_dir/uptime"
env "${usbc_env[@]}" "$ROOT/default/systemd/system-sleep/omarchy-sleep-stats" post suspend
grep -Fx $'ac_plugged\t1' "$usbc_dir/sleep-run/last-sleep" >/dev/null || fail "USB-C external power marks sleep as ac_plugged=1 even when Mains is offline" "$(cat "$usbc_dir/sleep-run/last-sleep")"

cat >"$usbc_dir/bin/upower" <<'STUB'
#!/bin/bash
if [[ $1 == "-e" ]]; then
  echo "/org/freedesktop/UPower/devices/battery_qcom_battmgr_bat"
  exit 0
fi
if [[ $1 == "-i" ]]; then
  cat <<'INFO'
  native-path:          qcom-battmgr-bat
  power supply:         yes
  state:                charging
  energy:               40.0 Wh
  energy-full:          50.0 Wh
  energy-rate:          0.0 W
  percentage:           80%
  charge-end-threshold: 80%
INFO
  exit 0
fi
exit 1
STUB
chmod +x "$usbc_dir/bin/upower"
usbc_hold_out=$(OMARCHY_POWER_SUPPLY_PATH="$usbc_dir/power" OMARCHY_SLEEP_RUN_DIR="$usbc_dir/sleep-run" OMARCHY_SLEEP_STATE_DIR="$usbc_dir/sleep-state" OMARCHY_BATTERY_STATE_DIR="$usbc_dir/bat-state" PATH="$usbc_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'state\tholding' <<<"$usbc_hold_out" >/dev/null || fail "USB-C external power counts as AC online for charge holding" "$usbc_hold_out"
! grep -q '^sleep_duration'$'\t' <<<"$usbc_hold_out" || fail "USB-C plugged sleep is not reported as battery drain" "$usbc_hold_out"

# Active USB-PD PPS supplies report online=2 rather than 1.
printf '2\n' >"$usbc_dir/power/qcom-battmgr-usb/online"
printf '4600.00 0.00\n' >"$usbc_dir/uptime"
env "${usbc_env[@]}" "$ROOT/default/systemd/system-sleep/omarchy-sleep-stats" pre suspend
printf '8200.00 0.00\n' >"$usbc_dir/uptime"
env "${usbc_env[@]}" "$ROOT/default/systemd/system-sleep/omarchy-sleep-stats" post suspend
grep -Fx $'ac_plugged\t1' "$usbc_dir/sleep-run/last-sleep" >/dev/null || fail "USB-PD PPS (online=2) marks sleep as ac_plugged=1" "$(cat "$usbc_dir/sleep-run/last-sleep")"
pps_hold_out=$(OMARCHY_POWER_SUPPLY_PATH="$usbc_dir/power" OMARCHY_SLEEP_RUN_DIR="$usbc_dir/sleep-run" OMARCHY_SLEEP_STATE_DIR="$usbc_dir/sleep-state" OMARCHY_BATTERY_STATE_DIR="$usbc_dir/bat-state" PATH="$usbc_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'state\tholding' <<<"$pps_hold_out" >/dev/null || fail "USB-PD PPS (online=2) counts as AC online for charge holding" "$pps_hold_out"

# Reuse the unplugged Qualcomm battery for 1000-second sleeps. CXSD ticks at 19.2 MHz.
printf '0\n' >"$usbc_dir/power/qcom-battmgr-usb/online"
printf 'Discharging\n' >"$usbc_dir/power/qcom-battmgr-bat/status"
mkdir "$usbc_dir/qcom_stats" "$usbc_dir/suspend_stats"
cxsd_sleep() {
  local mode=$1 seconds=$2 expected=$3
  local cxsd="$usbc_dir/qcom_stats/cxsd" hook="$ROOT/default/systemd/system-sleep/omarchy-sleep-stats"
  printf '[%s]\n' "$mode" >"$usbc_dir/mem_sleep"
  printf '1000.00 0.00\n' >"$usbc_dir/uptime"
  if [[ $seconds == "missing" ]]; then
    rm -f "$cxsd"
  else
    printf 'Count: 10\nAccumulated Duration: 100000000000\n' >"$cxsd"
  fi
  env "${usbc_env[@]}" "$hook" pre suspend
  printf '2000.00 0.00\n' >"$usbc_dir/uptime"
  if [[ -f $cxsd ]]; then
    printf 'Count: 11\nAccumulated Duration: %s\n' "$(( 100000000000 + seconds * 19200000 ))" >"$cxsd"
  fi
  env "${usbc_env[@]}" "$hook" post suspend
  grep -Fx $'cxsd_pct\t'"$expected" "$usbc_dir/sleep-run/last-sleep" >/dev/null || fail "$mode with $seconds seconds of CXSD expected '$expected'" "$(cat "$usbc_dir/sleep-run/last-sleep")"
}

cxsd_sleep deep 986 99
printf '0\n' >"$usbc_dir/suspend_stats/last_hw_sleep"
cxsd_sleep s2idle 950 95
cxsd_out=$(env "${usbc_env[@]}" PATH="$usbc_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'sleep_cxsd\t95%' <<<"$cxsd_out" >/dev/null || fail "zero last_hw_sleep does not mask CXSD" "$cxsd_out"
! grep -q '^sleep_s0ix' <<<"$cxsd_out" || fail "CXSD is not S0ix" "$cxsd_out"
printf '600000000\n' >"$usbc_dir/suspend_stats/last_hw_sleep"
cxsd_sleep s2idle 950 ""
grep -Fx $'s0ix_pct\t60' "$usbc_dir/sleep-run/last-sleep" >/dev/null || fail "positive s2idle residency takes priority"
cxsd_sleep deep 986 99
rm "$usbc_dir/sleep-run/last-sleep"
cxsd_out=$(env "${usbc_env[@]}" PATH="$usbc_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'sleep_cxsd\t99%' <<<"$cxsd_out" >/dev/null || fail "persistent history preserves deep CXSD" "$cxsd_out"
rm "$usbc_dir/suspend_stats/last_hw_sleep"
cxsd_sleep s2idle 1020 100
cxsd_sleep s2idle 1200 ""
cxsd_sleep s2idle -1 ""
cxsd_sleep s2idle missing ""
rm -rf "$usbc_dir"
pass "omarchy-sleep-stats tracks battery drain, detects USB-C AC, clamps wrapped S0ix, and falls back across AC/short sleeps"

# omarchy-battery-limit CLI transitions (on/off/once/toggle/status) via stubbed busctl.
printf 'false\n' >"$hwdb_dir/upower-enabled"
cat >"$hwdb_dir/bin/busctl" <<STUB
#!/bin/bash
if [[ \$* == *"tree --list org.freedesktop.UPower"* ]]; then
  echo "/org/freedesktop/UPower/devices/battery_BAT1"
  exit 0
fi
if [[ \$1 == "get-property" ]]; then
  case "\$5" in
    PowerSupply|ChargeThresholdSupported) echo "b true" ;;
    ChargeThresholdEnabled) echo "b \$(cat "$hwdb_dir/upower-enabled")" ;;
    ChargeThresholdSettingsSupported) echo "u 3" ;;
    ChargeEndThreshold) echo "u 80" ;;
    ChargeStartThreshold) echo "u 75" ;;
    NativePath) echo 's "BAT1"' ;;
  esac
  exit 0
fi
if [[ \$1 == "call" && \$5 == "EnableChargeThreshold" ]]; then
  printf '%s\n' "\$7" >"$hwdb_dir/upower-enabled"
  [[ -f "$hwdb_dir/power/BAT1/charge_control_end_threshold" ]] || exit 0
  if [[ \$7 == "true" && ! -f "$hwdb_dir/driver-rejects" ]]; then
    printf '80\n' >"$hwdb_dir/power/BAT1/charge_control_end_threshold"
  else
    printf '100\n' >"$hwdb_dir/power/BAT1/charge_control_end_threshold"
  fi
  exit 0
fi
exit 1
STUB
chmod +x "$hwdb_dir/bin/busctl"

limit_env=(OMARCHY_POWER_SUPPLY_PATH="$hwdb_dir/power" OMARCHY_BATTERY_STATE_DIR="$hwdb_dir/limit-state" PATH="$hwdb_dir/bin:$PATH")
[[ $(env "${limit_env[@]}" "$ROOT/bin/omarchy-battery-limit" status) == "off" ]] || fail "battery-limit reports initial off state"
env "${limit_env[@]}" "$ROOT/bin/omarchy-battery-limit" on
[[ $(env "${limit_env[@]}" "$ROOT/bin/omarchy-battery-limit" status) == "on" ]] || fail "battery-limit enables charge limit"
env "${limit_env[@]}" "$ROOT/bin/omarchy-battery-limit" once
[[ $(env "${limit_env[@]}" "$ROOT/bin/omarchy-battery-limit" status) == "once" ]] || fail "battery-limit sets one-time top-up state"
env "${limit_env[@]}" "$ROOT/bin/omarchy-battery-limit" toggle
[[ $(env "${limit_env[@]}" "$ROOT/bin/omarchy-battery-limit" status) == "off" ]] || fail "battery-limit toggle turns limit off from one-time top-up"
env "${limit_env[@]}" "$ROOT/bin/omarchy-battery-limit" toggle
[[ $(env "${limit_env[@]}" "$ROOT/bin/omarchy-battery-limit" status) == "on" ]] || fail "battery-limit toggle turns limit on from off"
env "${limit_env[@]}" "$ROOT/bin/omarchy-battery-limit" off
[[ $(env "${limit_env[@]}" "$ROOT/bin/omarchy-battery-limit" status) == "off" ]] || fail "battery-limit disables charge limit"
pass "omarchy-battery-limit handles status, on, off, once, and toggle"

# UPower reports the threshold enabled even when the driver refused its values.
touch "$hwdb_dir/driver-rejects"
! env "${limit_env[@]}" "$ROOT/bin/omarchy-battery-limit" on 2>/dev/null || fail "battery-limit on succeeds though the kernel kept charging to 100%"
[[ $(env "${limit_env[@]}" "$ROOT/bin/omarchy-battery-limit" status) == "off" ]] || fail "battery-limit reports on though the kernel kept charging to 100%"
rm "$hwdb_dir/driver-rejects"
pass "omarchy-battery-limit trusts the kernel threshold over UPower's enabled flag"

# Firmware-only limits have no sysfs threshold, so UPower's flag stands in.
rm "$hwdb_dir/power/BAT1/charge_control_end_threshold"
env "${limit_env[@]}" "$ROOT/bin/omarchy-battery-limit" on
[[ $(env "${limit_env[@]}" "$ROOT/bin/omarchy-battery-limit" status) == "on" ]] || fail "firmware-only limit follows UPower's enabled flag"
pass "omarchy-battery-limit follows UPower for firmware-only limits"

# omarchy-battery-usage soak wizard: heavy load, light load, deep sleep, and standby from full.
usage_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir" "$hold_dir" "$hwdb_dir" "$dual_dir" "$usage_dir"' EXIT
mkdir -p "$usage_dir/bin" "$usage_dir/power/BAT0" "$usage_dir/power/AC" "$usage_dir/suspend_stats" "$usage_dir/cpuidle" "$usage_dir/dmi"
printf 'Battery\n' >"$usage_dir/power/BAT0/type"
printf '1\n' >"$usage_dir/power/BAT0/present"
printf 'Discharging\n' >"$usage_dir/power/BAT0/status"
printf '40000000\n' >"$usage_dir/power/BAT0/energy_now"
printf '50000000\n' >"$usage_dir/power/BAT0/energy_full"
printf '12000000\n' >"$usage_dir/power/BAT0/power_now"
printf 'Mains\n' >"$usage_dir/power/AC/type"
printf '0\n' >"$usage_dir/power/AC/online"
printf 's2idle [deep]\n' >"$usage_dir/mem_sleep"
printf '1000.00 0.00\n' >"$usage_dir/uptime"
printf '1\n' >"$usage_dir/suspend_stats/success"
printf 'ASUS\n' >"$usage_dir/dmi/sys_vendor"
printf 'Zenbook 14\n' >"$usage_dir/dmi/product_name"

# Stub systemctl suspend to simulate a 1-hour deep sleep draining 0.25 Wh (0.25 W -> 200h = 8d 8h from 50 Wh).
cat >"$usage_dir/bin/systemctl" <<STUB
#!/bin/bash
if [[ \$1 == "suspend" ]]; then
  printf '4600.00 0.00\n' >"$usage_dir/uptime"
  printf '39750000\n' >"$usage_dir/power/BAT0/energy_now"
  printf '2\n' >"$usage_dir/suspend_stats/success"
  exit 0
fi
exit 1
STUB
chmod +x "$usage_dir/bin/systemctl"

usage_out=$(
  OMARCHY_POWER_SUPPLY_PATH="$usage_dir/power" \
  OMARCHY_MEM_SLEEP_PATH="$usage_dir/mem_sleep" \
  OMARCHY_SUSPEND_STATS_PATH="$usage_dir/suspend_stats" \
  OMARCHY_CPUIDLE_PATH="$usage_dir/cpuidle" \
  OMARCHY_UPTIME_PATH="$usage_dir/uptime" \
  OMARCHY_DMI_PATH="$usage_dir/dmi" \
  OMARCHY_BATTERY_USAGE_SAMPLE_INTERVAL=1 \
  PATH="$usage_dir/bin:$PATH" \
  "$ROOT/bin/omarchy-battery-usage" --heavy-seconds 1 --light-seconds 1 --yes
)

grep -q 'Heavy load.*12.0 W.*4h 10m from full' <<<"$usage_out" || fail "battery-usage reports heavy load watts and full-battery runtime" "$usage_out"
grep -q 'Light load.*12.0 W.*4h 10m from full' <<<"$usage_out" || fail "battery-usage reports light load watts and full-battery runtime" "$usage_out"
grep -q 'Deep sleep.*0.25 W.*0.5%/h over 1h' <<<"$usage_out" || fail "battery-usage reports deep sleep wattage and drain rate" "$usage_out"
grep -q 'Standby from full.*8d 8h' <<<"$usage_out" || fail "battery-usage reports estimated standby days and hours from full" "$usage_out"

# Reject --no-suspend combined with --yes (and invalid sample intervals) under stubbed env.
usage_env=(
  OMARCHY_POWER_SUPPLY_PATH="$usage_dir/power"
  OMARCHY_MEM_SLEEP_PATH="$usage_dir/mem_sleep"
  OMARCHY_SUSPEND_STATS_PATH="$usage_dir/suspend_stats"
  OMARCHY_CPUIDLE_PATH="$usage_dir/cpuidle"
  OMARCHY_UPTIME_PATH="$usage_dir/uptime"
  OMARCHY_DMI_PATH="$usage_dir/dmi"
  PATH="$usage_dir/bin:$PATH"
)
if env "${usage_env[@]}" "$ROOT/bin/omarchy-battery-usage" --no-suspend --yes >/dev/null 2>&1; then
  fail "battery-usage rejects --no-suspend combined with --yes"
fi
if env "${usage_env[@]}" OMARCHY_BATTERY_USAGE_SAMPLE_INTERVAL=0 "$ROOT/bin/omarchy-battery-usage" --skip-sleep --yes >/dev/null 2>&1; then
  fail "battery-usage rejects non-positive sample interval"
fi

# Zero energy delta during sleep reports unmeasured instead of a fabricated wattage ceiling.
cat >"$usage_dir/bin/systemctl" <<STUB
#!/bin/bash
if [[ \$1 == "suspend" ]]; then
  printf '8200.00 0.00\n' >"$usage_dir/uptime"
  printf '3\n' >"$usage_dir/suspend_stats/success"
  exit 0
fi
exit 1
STUB
chmod +x "$usage_dir/bin/systemctl"
zero_usage_out=$(env "${usage_env[@]}" "$ROOT/bin/omarchy-battery-usage" --skip-heavy --skip-light --yes)
grep -q 'Deep sleep.*unmeasured' <<<"$zero_usage_out" || fail "battery-usage reports zero-delta sleep as unmeasured" "$zero_usage_out"

# s2idle computes S0ix residency from total_hw_sleep delta across suspend.
printf '[s2idle] deep\n' >"$usage_dir/mem_sleep"
printf '1000000000\n' >"$usage_dir/suspend_stats/total_hw_sleep"
cat >"$usage_dir/bin/systemctl" <<STUB
#!/bin/bash
if [[ \$1 == "suspend" ]]; then
  printf '11800.00 0.00\n' >"$usage_dir/uptime"
  printf '39500000\n' >"$usage_dir/power/BAT0/energy_now"
  printf '4420000000\n' >"$usage_dir/suspend_stats/total_hw_sleep"
  printf '4\n' >"$usage_dir/suspend_stats/success"
  exit 0
fi
exit 1
STUB
chmod +x "$usage_dir/bin/systemctl"
s2idle_usage_out=$(env "${usage_env[@]}" "$ROOT/bin/omarchy-battery-usage" --skip-heavy --skip-light --yes)
grep -q 'Deep sleep.*0.25 W.*S0ix 95%' <<<"$s2idle_usage_out" || fail "battery-usage computes s2idle S0ix residency from total_hw_sleep delta" "$s2idle_usage_out"
pass "omarchy-battery-usage measures load, deep sleep, and standby from full"

# Framework native charge control
fw_tmp="$tmp_dir/framework"
fw_dmi="$fw_tmp/dmi-framework"
lenovo_dmi="$fw_tmp/dmi-lenovo"
cros_ec="$fw_tmp/cros_ec"
stub_bin="$fw_tmp/bin"
state_dir="$fw_tmp/bat-state"
sleep_run="$fw_tmp/sleep-run"
sleep_state="$fw_tmp/sleep-state"
power_dir="$fw_tmp/power"
fw_limit_file="$fw_tmp/fw-limit"
fw_call_log="$fw_tmp/fw-calls"

mkdir -p "$fw_dmi" "$lenovo_dmi" "$stub_bin" "$state_dir" "$sleep_run" "$sleep_state" \
  "$power_dir/BAT1" "$power_dir/ACAD"
printf '  Framework \r\n' >"$fw_dmi/sys_vendor"
printf 'LENOVO\n' >"$lenovo_dmi/sys_vendor"
: >"$cros_ec"
printf 'Mains\n' >"$power_dir/ACAD/type"
printf '1\n' >"$power_dir/ACAD/online"
printf 'Battery\n' >"$power_dir/BAT1/type"
printf '1\n' >"$power_dir/BAT1/present"

cat >"$stub_bin/omarchy-shell" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$stub_bin/omarchy-framework-charge-limit" <<'SH'
#!/bin/bash
if [[ -n ${FW_CALL_LOG:-} ]]; then
  printf '%s\n' "$*" >>"$FW_CALL_LOG"
fi
case "${1:-}" in
  get)
    exit_code=${FW_FAIL_GET:-0}
    (( exit_code == 0 )) || exit "$exit_code"
    cat "$FW_LIMIT_FILE"
    ;;
  on)
    printf '80\n' >"$FW_LIMIT_FILE"
    ;;
  off)
    printf '100\n' >"$FW_LIMIT_FILE"
    ;;
  *)
    exit 1
    ;;
esac
SH

cat >"$stub_bin/busctl" <<'SH'
#!/bin/bash
if [[ $* == *"tree --list org.freedesktop.UPower"* ]]; then
  echo "/org/freedesktop/UPower/devices/battery_BAT1"
  exit 0
fi
if [[ $1 == "get-property" ]]; then
  case "$5" in
    PowerSupply) echo "b true" ;;
    ChargeThresholdSupported)
      if [[ ${UPOWER_SUPPORTED:-0} == "1" ]]; then
        echo "b true"
      else
        echo "b false"
      fi
      ;;
    ChargeThresholdEnabled)
      if [[ ${UPOWER_ENABLED:-0} == "1" ]]; then
        echo "b true"
      else
        echo "b false"
      fi
      ;;
    ChargeThresholdSettingsSupported) echo "u 3" ;;
    ChargeEndThreshold) echo "u 80" ;;
    ChargeStartThreshold) echo "u 75" ;;
    NativePath) echo 's "BAT1"' ;;
  esac
  exit 0
fi
exit 1
SH

cat >"$stub_bin/upower" <<'SH'
#!/bin/bash
if [[ $1 == "-e" ]]; then
  echo "/org/freedesktop/UPower/devices/battery_BAT1"
  exit 0
fi
if [[ $1 == "-i" ]]; then
  cat <<INFO
  native-path:          BAT1
  power supply:         yes
  state:                ${UPOWER_STATE:-charging}
  energy:               44.0 Wh
  energy-full:          55.0 Wh
  energy-full-design:   55.0 Wh
  energy-rate:          ${UPOWER_RATE:-0.0 W}
  percentage:           ${UPOWER_PCT:-80%}
  charge-start-threshold:        75%
  charge-end-threshold:          80%
  charge-threshold-supported:    ${UPOWER_SUPPORTED_TEXT:-no}
  charge-threshold-enabled:      ${UPOWER_ENABLED_TEXT:-no}
INFO
  exit 0
fi
exit 1
SH

chmod +x "$stub_bin/omarchy-shell" "$stub_bin/omarchy-framework-charge-limit" \
  "$stub_bin/busctl" "$stub_bin/upower"

run_limit() {
  OMARCHY_DMI_PATH="$fw_dmi" \
  OMARCHY_CROS_EC_PATH="$cros_ec" \
  OMARCHY_POWER_SUPPLY_PATH="$power_dir" \
  OMARCHY_BATTERY_STATE_DIR="$state_dir" \
  FW_LIMIT_FILE="$fw_limit_file" \
  FW_CALL_LOG="$fw_call_log" \
  PATH="$stub_bin:$PATH" \
    "$ROOT/bin/omarchy-battery-limit" "$@"
}

run_status() {
  OMARCHY_DMI_PATH="$fw_dmi" \
  OMARCHY_CROS_EC_PATH="$cros_ec" \
  OMARCHY_POWER_SUPPLY_PATH="$power_dir" \
  OMARCHY_BATTERY_STATE_DIR="$state_dir" \
  OMARCHY_SLEEP_RUN_DIR="$sleep_run" \
  OMARCHY_SLEEP_STATE_DIR="$sleep_state" \
  FW_LIMIT_FILE="$fw_limit_file" \
  FW_CALL_LOG="$fw_call_log" \
  PATH="$stub_bin:$PATH" \
    "$ROOT/bin/omarchy-battery-status" "$@"
}

# 1. Framework EC controls omarchy-battery-limit even when UPower says unsupported.
printf '100\n' >"$fw_limit_file"
[[ $(run_limit status) == "off" ]] || fail "Framework EC limit 100 reports off"
out=$(run_limit status --shell)
grep -Fx $'state\toff' <<<"$out" >/dev/null || fail "Framework EC status --shell reports state=off" "$out"
grep -Fx $'supported\t1' <<<"$out" >/dev/null || fail "Framework EC status --shell reports supported=1" "$out"
grep -Fx $'mode\tthreshold' <<<"$out" >/dev/null || fail "Framework EC status --shell reports mode=threshold" "$out"
grep -Fx $'end\t80' <<<"$out" >/dev/null || fail "Framework EC status --shell reports default target end=80" "$out"
grep -Fx $'start\t75' <<<"$out" >/dev/null || fail "Framework EC status --shell reports default target start=75" "$out"

run_limit on
[[ $(<"$fw_limit_file") == "80" ]] || fail "omarchy-battery-limit on sets Framework EC to 80"
[[ $(run_limit status) == "on" ]] || fail "Framework EC limit 80 reports on"

run_limit once
[[ $(<"$fw_limit_file") == "100" ]] || fail "omarchy-battery-limit once sets Framework EC to 100"
[[ -f $state_dir/top-up-once ]] || fail "omarchy-battery-limit once writes top-up-once marker"
[[ $(run_limit status) == "once" ]] || fail "Framework EC limit 100 with marker reports once"

run_limit toggle
[[ $(run_limit status) == "off" && ! -e $state_dir/top-up-once ]] || fail "toggle from once turns limit off and clears marker"
run_limit toggle
[[ $(run_limit status) == "on" ]] || fail "toggle from off turns limit on"
run_limit off
[[ $(run_limit status) == "off" ]] || fail "off disables Framework EC limit"

# Custom BIOS limit (85%) and low limit clamping (22% -> start 20%).
printf '85\n' >"$fw_limit_file"
out=$(run_limit status --shell)
grep -Fx $'state\ton' <<<"$out" >/dev/null || fail "custom 85% BIOS limit reports on" "$out"
grep -Fx $'end\t85' <<<"$out" >/dev/null || fail "custom 85% BIOS limit reports end=85" "$out"
grep -Fx $'start\t80' <<<"$out" >/dev/null || fail "custom 85% BIOS limit reports start=80" "$out"

printf '22\n' >"$fw_limit_file"
out=$(run_limit status --shell)
grep -Fx $'end\t22' <<<"$out" >/dev/null || fail "low 22% limit reports end=22" "$out"
grep -Fx $'start\t20' <<<"$out" >/dev/null || fail "low 22% limit clamps start to 20" "$out"
pass "omarchy-battery-limit manages Framework EC across status, on, off, once, toggle, and custom limits"

# 2. Native Framework EC overrides stale cros_charge_control sysfs cache (80 vs real 100).
printf '80\n' >"$power_dir/BAT1/charge_control_end_threshold"
printf '75\n' >"$power_dir/BAT1/charge_control_start_threshold"
printf '100\n' >"$fw_limit_file"

stale_limit=$(UPOWER_SUPPORTED=1 UPOWER_ENABLED=1 run_limit status)
[[ $stale_limit == "off" ]] || fail "native EC 100 overrides stale sysfs 80 in omarchy-battery-limit" "$stale_limit"

stale_status=$(UPOWER_SUPPORTED_TEXT=yes UPOWER_ENABLED_TEXT=yes UPOWER_STATE=charging UPOWER_PCT=80% UPOWER_RATE="0.0 W" run_status --shell)
grep -Fx $'limit_supported\t1' <<<"$stale_status" >/dev/null || fail "Framework EC status reports limit_supported=1" "$stale_status"
grep -Fx $'limit_state\toff' <<<"$stale_status" >/dev/null || fail "native EC 100 overrides stale sysfs 80 in omarchy-battery-status" "$stale_status"
grep -Fx $'state\tcharging' <<<"$stale_status" >/dev/null || fail "native EC 100 does not report holding from stale sysfs 80" "$stale_status"
! grep -q '^threshold'$'\t' <<<"$stale_status" || fail "native EC 100 suppresses stale sysfs threshold" "$stale_status"
pass "native Framework EC overrides stale cros_charge_control sysfs cache"

# 3. omarchy-battery-status --shell and default output for Framework EC.
rm -f "$power_dir/BAT1/charge_control_end_threshold" "$power_dir/BAT1/charge_control_start_threshold"
printf '80\n' >"$fw_limit_file"
shell_out=$(UPOWER_STATE=charging UPOWER_PCT=80% UPOWER_RATE="0.0 W" run_status --shell)
grep -Fx $'state\tholding' <<<"$shell_out" >/dev/null || fail "Framework EC reports state=holding on AC at limit" "$shell_out"
grep -Fx $'threshold\t75-80%' <<<"$shell_out" >/dev/null || fail "Framework EC reports threshold=75-80%" "$shell_out"
grep -Fx $'limit_supported\t1' <<<"$shell_out" >/dev/null || fail "Framework EC reports limit_supported=1" "$shell_out"
grep -Fx $'limit_state\ton' <<<"$shell_out" >/dev/null || fail "Framework EC reports limit_state=on" "$shell_out"
grep -Fx $'limit_mode\tthreshold' <<<"$shell_out" >/dev/null || fail "Framework EC reports limit_mode=threshold" "$shell_out"
grep -Fx $'limit_end\t80' <<<"$shell_out" >/dev/null || fail "Framework EC reports limit_end=80" "$shell_out"
grep -Fx $'limit_start\t75' <<<"$shell_out" >/dev/null || fail "Framework EC reports limit_start=75" "$shell_out"

line_out=$(UPOWER_STATE=charging UPOWER_PCT=80% UPOWER_RATE="0.0 W" run_status)
holding_label=$(jq -er '."battery.holdingAt" | sub("%1"; "75-80%")' "$ROOT/default/i18n/en/cli.json")
[[ $line_out == *"$holding_label"* ]] || fail "Framework EC status shows the 75-80% holding range" "$line_out"

printf '85\n' >"$fw_limit_file"
custom_out=$(UPOWER_STATE=charging UPOWER_PCT=85% UPOWER_RATE="0.0 W" run_status --shell)
grep -Fx $'state\tholding' <<<"$custom_out" >/dev/null || fail "custom 85% limit holds at 85%" "$custom_out"
grep -Fx $'threshold\t80-85%' <<<"$custom_out" >/dev/null || fail "custom 85% limit reports threshold=80-85%" "$custom_out"
grep -Fx $'limit_end\t85' <<<"$custom_out" >/dev/null || fail "custom 85% limit reports limit_end=85" "$custom_out"
grep -Fx $'limit_start\t80' <<<"$custom_out" >/dev/null || fail "custom 85% limit reports limit_start=80" "$custom_out"

printf '100\n' >"$fw_limit_file"
printf '1795760000\n' >"$state_dir/top-up-once"
once_out=$(UPOWER_STATE=charging UPOWER_PCT=80% UPOWER_RATE="10.0 W" run_status --shell)
grep -Fx $'limit_state\tonce' <<<"$once_out" >/dev/null || fail "Framework EC with top-up-once marker reports limit_state=once" "$once_out"
grep -Fx $'limit_end\t80' <<<"$once_out" >/dev/null || fail "Framework EC off/once reports target limit_end=80" "$once_out"
grep -Fx $'limit_start\t75' <<<"$once_out" >/dev/null || fail "Framework EC off/once reports target limit_start=75" "$once_out"
rm -f "$state_dir/top-up-once"
pass "omarchy-battery-status reports Framework EC limit metadata and holding state"

# Only a controller without native support should fall back to UPower.
: >"$fw_call_log"
OMARCHY_DMI_PATH="$lenovo_dmi" OMARCHY_CROS_EC_PATH="$cros_ec" OMARCHY_POWER_SUPPLY_PATH="$power_dir" \
  OMARCHY_BATTERY_STATE_DIR="$state_dir" FW_LIMIT_FILE="$fw_limit_file" FW_CALL_LOG="$fw_call_log" \
  PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-battery-limit" status >/dev/null
OMARCHY_DMI_PATH="$lenovo_dmi" OMARCHY_CROS_EC_PATH="$cros_ec" OMARCHY_POWER_SUPPLY_PATH="$power_dir" \
  OMARCHY_BATTERY_STATE_DIR="$state_dir" OMARCHY_SLEEP_RUN_DIR="$sleep_run" OMARCHY_SLEEP_STATE_DIR="$sleep_state" \
  FW_LIMIT_FILE="$fw_limit_file" FW_CALL_LOG="$fw_call_log" \
  PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell >/dev/null
[[ ! -s $fw_call_log ]] || fail "non-Framework machine never invokes omarchy-framework-charge-limit" "$(cat "$fw_call_log")"

printf '80\n' >"$power_dir/BAT1/charge_control_end_threshold"
printf '75\n' >"$power_dir/BAT1/charge_control_start_threshold"
# A failed native read must not turn the stale 80% into a successful re-arm.
printf '1795760000\n' >"$state_dir/top-up-once"
[[ $(FW_FAIL_GET=1 UPOWER_SUPPORTED=1 run_limit status) == "unsupported" ]] || fail "a failed EC read hides the stale limit"
if FW_FAIL_GET=1 UPOWER_SUPPORTED=1 run_limit on 2>/dev/null; then
  fail "a failed EC read must not re-arm through UPower"
fi
[[ -s $state_dir/top-up-once ]] || fail "a failed re-arm keeps the marker"
failed_status=$(FW_FAIL_GET=1 UPOWER_SUPPORTED_TEXT=yes UPOWER_ENABLED_TEXT=yes run_status --shell)
grep -Fx $'limit_supported\t0' <<<"$failed_status" >/dev/null || fail "a failed EC read disables the control" "$failed_status"
! grep -q '^threshold'$'\t' <<<"$failed_status" || fail "a failed EC read hides stale thresholds" "$failed_status"
rm -f "$state_dir/top-up-once"

fb_limit=$(FW_FAIL_GET=3 UPOWER_SUPPORTED=1 UPOWER_ENABLED=1 run_limit status)
[[ $fb_limit == "on" ]] || fail "Framework fallback uses UPower/sysfs when the EC lacks native support" "$fb_limit"
fb_status=$(FW_FAIL_GET=3 UPOWER_SUPPORTED_TEXT=yes UPOWER_ENABLED_TEXT=yes run_status --shell)
grep -Fx $'limit_supported\t1' <<<"$fb_status" >/dev/null || fail "Framework status fallback preserves UPower/sysfs support" "$fb_status"
grep -Fx $'limit_state\ton' <<<"$fb_status" >/dev/null || fail "Framework status fallback preserves UPower/sysfs state" "$fb_status"

rm -f "$power_dir/BAT1/charge_control_end_threshold" "$power_dir/BAT1/charge_control_start_threshold"
[[ $(FW_FAIL_GET=1 UPOWER_SUPPORTED=0 run_limit status) == "unsupported" ]] || fail "Framework fallback reports unsupported when get and UPower both unavailable"
pass "non-Framework skips helper and Framework falls back cleanly when the EC lacks native support"

# 5. Exercise the real embedded Python EC_CMD_CHARGE_LIMIT_CONTROL code path.
python3 - "$ROOT/bin/omarchy-framework-charge-limit" <<'PY'
import struct
import sys

script_path = sys.argv[1]
with open(script_path, "r", encoding="utf-8") as fh:
  text = fh.read()

start_marker = "<<'PY'\n"
end_marker = "\nPY"
start = text.index(start_marker) + len(start_marker)
end = text.rindex(end_marker)
py_src = text[start:end]

ns = {"__name__": "omarchy_framework_charge_limit_test"}
exec(compile(py_src, script_path, "exec"), ns)

assert ns["CROS_EC_DEV_IOCXCMD"] == 0xC014EC00, hex(ns["CROS_EC_DEV_IOCXCMD"])
assert ns["EC_CMD_CHARGE_LIMIT_CONTROL"] == 0x3E03, hex(ns["EC_CMD_CHARGE_LIMIT_CONTROL"])

calls = []
responder = None


class MockFcntl:
  @staticmethod
  def ioctl(fd, req, buf, mutate=False):
    assert mutate is True
    assert req == 0xC014EC00, hex(req)
    version, command, outsize, insize, result = struct.unpack_from("<5I", buf, 0)
    payload = bytes(buf[20 : 20 + outsize])
    calls.append((fd, req, version, command, outsize, insize, result, payload))
    ec_result, resp_bytes = responder(version, command, outsize, insize, payload)
    struct.pack_into("<I", buf, 16, ec_result)
    if resp_bytes:
      buf[20 : 20 + len(resp_bytes)] = resp_bytes
    return len(resp_bytes)


ns["fcntl"] = MockFcntl

# GET packet packing and response decoding.
for raw_max, expected in [(0, 100), (0x80 | 80, 100), (80, 80), (85, 85), (100, 100), (20, 20)]:
  calls.clear()
  responder = lambda v, c, o, i, p, m=raw_max: (0, bytes([m, 0]))
  got = ns["read_limit"](7)
  assert got == expected, f"raw={raw_max}: got {got}, expected {expected}"
  assert calls == [(7, 0xC014EC00, 0, 0x3E03, 3, 2, 0, bytes([0x08, 0xFF, 0xFF]))], calls

# Out-of-range limit (< 20 and != 0) fails.
responder = lambda v, c, o, i, p: (0, bytes([15, 0]))
try:
  ns["read_limit"](7)
except ValueError:
  pass
else:
  raise AssertionError("expected ValueError for invalid limit 15")

# Non-zero EC result fails.
responder = lambda v, c, o, i, p: (1, b"")
try:
  ns["read_limit"](7)
except NotImplementedError:
  pass
else:
  raise AssertionError("expected unsupported command for EC_RES_INVALID_COMMAND")

responder = lambda v, c, o, i, p: (2, bytes([80, 0]))
try:
  ns["read_limit"](7)
except RuntimeError:
  pass
else:
  raise AssertionError("expected RuntimeError for non-zero EC result")

# SET + readback succeeds for on (80) and off (100).
state = {"max": 100}


def stateful_ec(v, c, o, i, p):
  if p[0] == 0x02:
    state["max"] = p[1]
    return (0, b"")
  if p[0] == 0x08:
    return (0, bytes([state["max"], max(20, state["max"] - 5)]))
  raise AssertionError(f"unexpected mode: {p!r}")


responder = stateful_ec
calls.clear()
ns["set_limit"](9, 80)
assert calls == [
  (9, 0xC014EC00, 0, 0x3E03, 3, 0, 0, bytes([0x02, 80, 0])),
  (9, 0xC014EC00, 0, 0x3E03, 3, 2, 0, bytes([0x08, 0xFF, 0xFF])),
], calls

calls.clear()
ns["set_limit"](9, 100)
assert calls == [
  (9, 0xC014EC00, 0, 0x3E03, 3, 0, 0, bytes([0x02, 100, 0])),
  (9, 0xC014EC00, 0, 0x3E03, 3, 2, 0, bytes([0x08, 0xFF, 0xFF])),
], calls

# Readback mismatch fails for both on and off.
responder = lambda v, c, o, i, p: (0, b"") if p[0] == 0x02 else (0, bytes([100, 0]))
try:
  ns["set_limit"](9, 80)
except RuntimeError:
  pass
else:
  raise AssertionError("expected RuntimeError when on readback stays 100")

responder = lambda v, c, o, i, p: (0, b"") if p[0] == 0x02 else (0, bytes([80, 75]))
try:
  ns["set_limit"](9, 100)
except RuntimeError:
  pass
else:
  raise AssertionError("expected RuntimeError when off readback stays 80")
PY
pass "omarchy-framework-charge-limit packs EC_CMD_CHARGE_LIMIT_CONTROL and verifies readback"
