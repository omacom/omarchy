#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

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
  OMARCHY_SUSPEND_STATS_PATH="$usbc_dir/no-stats"
  OMARCHY_CPUIDLE_PATH="$usbc_dir/no-cpuidle"
  OMARCHY_PMC_DEBUG_PATH="$usbc_dir/no-pmc"
  OMARCHY_AMD_PMC_DEBUG_PATH="$usbc_dir/no-amd"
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

# Phone PMIC direct sysfs fallback: Qualcomm qcom-battmgr-bat without UPower
# ChargeThresholdSupported, paired start/end thresholds, and charge_behaviour
# bypass charging detection.
pmic_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir" "$hold_dir" "$hwdb_dir" "$dual_dir" "$pmic_dir"' EXIT
mkdir -p "$pmic_dir/bin" "$pmic_dir/qcom/qcom-battmgr-bat" "$pmic_dir/qcom/qcom-battmgr-usb"
printf 'Battery\n' >"$pmic_dir/qcom/qcom-battmgr-bat/type"
printf '1\n' >"$pmic_dir/qcom/qcom-battmgr-bat/present"
printf '0\n' >"$pmic_dir/qcom/qcom-battmgr-bat/charge_control_start_threshold"
printf '100\n' >"$pmic_dir/qcom/qcom-battmgr-bat/charge_control_end_threshold"
printf '[auto] inhibit-charge force-discharge\n' >"$pmic_dir/qcom/qcom-battmgr-bat/charge_behaviour"
printf 'USB\n' >"$pmic_dir/qcom/qcom-battmgr-usb/type"
printf '1\n' >"$pmic_dir/qcom/qcom-battmgr-usb/online"
cat >"$pmic_dir/bin/busctl" <<'STUB'
#!/bin/bash
if [[ $* == *"tree --list org.freedesktop.UPower"* ]]; then
  echo "/org/freedesktop/UPower/devices/battery_qcom_battmgr_bat"
  exit 0
fi
if [[ $1 == "get-property" ]]; then
  case "$5" in
    PowerSupply) echo "b true" ;;
    ChargeThresholdSupported) echo "b false" ;;
  esac
  exit 0
fi
exit 1
STUB
chmod +x "$pmic_dir/bin/busctl"

qcom_env=(OMARCHY_POWER_SUPPLY_PATH="$pmic_dir/qcom" OMARCHY_BATTERY_STATE_DIR="$pmic_dir/qcom-state" PATH="$pmic_dir/bin:$PATH")
[[ $(env "${qcom_env[@]}" "$ROOT/bin/omarchy-battery-limit" status) == "off" ]] || fail "qcom_battmgr sysfs fallback starts off"
qcom_shell=$(env "${qcom_env[@]}" "$ROOT/bin/omarchy-battery-limit" status --shell)
grep -Fx $'supported\t1' <<<"$qcom_shell" >/dev/null || fail "qcom_battmgr reports supported=1 via sysfs fallback" "$qcom_shell"
grep -Fx $'mode\tthreshold' <<<"$qcom_shell" >/dev/null || fail "qcom_battmgr reports threshold mode" "$qcom_shell"
grep -Fx $'end\t80' <<<"$qcom_shell" >/dev/null || fail "qcom_battmgr reports default target end=80 when off" "$qcom_shell"
grep -Fx $'start\t75' <<<"$qcom_shell" >/dev/null || fail "qcom_battmgr reports default target start=75 when off" "$qcom_shell"
grep -Fx $'supply\tqcom-battmgr-bat' <<<"$qcom_shell" >/dev/null || fail "qcom_battmgr reports control supply name" "$qcom_shell"
grep -Fx $'bypass_supported\t1' <<<"$qcom_shell" >/dev/null || fail "qcom_battmgr detects charge_behaviour bypass support" "$qcom_shell"
grep -Fx $'bypass_state\toff' <<<"$qcom_shell" >/dev/null || fail "qcom_battmgr reports bypass_state=off when [auto] is active" "$qcom_shell"
grep -Fx $'bypass_kind\tcharge_behaviour' <<<"$qcom_shell" >/dev/null || fail "qcom_battmgr reports charge_behaviour bypass kind" "$qcom_shell"
grep -Fx $'bypass_supply\tqcom-battmgr-bat' <<<"$qcom_shell" >/dev/null || fail "qcom_battmgr reports bypass supply name" "$qcom_shell"

env "${qcom_env[@]}" "$ROOT/bin/omarchy-battery-limit" on
[[ $(env "${qcom_env[@]}" "$ROOT/bin/omarchy-battery-limit" status) == "on" ]] || fail "qcom_battmgr sysfs on enables charge limit"
[[ $(<"$pmic_dir/qcom/qcom-battmgr-bat/charge_control_start_threshold") == "75" ]] || fail "qcom_battmgr on writes start threshold 75"
[[ $(<"$pmic_dir/qcom/qcom-battmgr-bat/charge_control_end_threshold") == "80" ]] || fail "qcom_battmgr on writes end threshold 80"

# Active bypass charging via [inhibit-charge] is reported in status --shell.
printf 'auto [inhibit-charge] force-discharge\n' >"$pmic_dir/qcom/qcom-battmgr-bat/charge_behaviour"
qcom_bypass=$(env "${qcom_env[@]}" "$ROOT/bin/omarchy-battery-limit" status --shell)
grep -Fx $'bypass_state\ton' <<<"$qcom_bypass" >/dev/null || fail "active [inhibit-charge] reports bypass_state=on" "$qcom_bypass"

env "${qcom_env[@]}" "$ROOT/bin/omarchy-battery-limit" once
[[ $(env "${qcom_env[@]}" "$ROOT/bin/omarchy-battery-limit" status) == "once" ]] || fail "qcom_battmgr sysfs once sets top-up-once state"
[[ $(<"$pmic_dir/qcom/qcom-battmgr-bat/charge_control_end_threshold") == "100" ]] || fail "qcom_battmgr once raises end threshold to 100"
[[ $(<"$pmic_dir/qcom/qcom-battmgr-bat/charge_control_start_threshold") == "0" ]] || fail "qcom_battmgr once resets start threshold to 0"

env "${qcom_env[@]}" "$ROOT/bin/omarchy-battery-limit" toggle
[[ $(env "${qcom_env[@]}" "$ROOT/bin/omarchy-battery-limit" status) == "off" ]] || fail "qcom_battmgr toggle clears top-up-once to off"
env "${qcom_env[@]}" "$ROOT/bin/omarchy-battery-limit" toggle
[[ $(env "${qcom_env[@]}" "$ROOT/bin/omarchy-battery-limit" status) == "on" ]] || fail "qcom_battmgr toggle enables limit from off"
pass "omarchy-battery-limit supports qcom_battmgr sysfs thresholds and charge_behaviour bypass detection"

# Split-PMIC phone layout: Battery fuel gauge (no threshold) + USB charger
# supply (e.g. max77759-charger) exposing charge_control_end_threshold.
mkdir -p "$pmic_dir/split/max170xx_battery" "$pmic_dir/split/max77759-charger"
printf 'Battery\n' >"$pmic_dir/split/max170xx_battery/type"
printf '1\n' >"$pmic_dir/split/max170xx_battery/present"
printf 'USB\n' >"$pmic_dir/split/max77759-charger/type"
printf '1\n' >"$pmic_dir/split/max77759-charger/online"
printf '100\n' >"$pmic_dir/split/max77759-charger/charge_control_end_threshold"
printf '0\n' >"$pmic_dir/split/max77759-charger/input_suspend"

split_env=(OMARCHY_POWER_SUPPLY_PATH="$pmic_dir/split" OMARCHY_BATTERY_STATE_DIR="$pmic_dir/split-state" PATH="$pmic_dir/bin:$PATH")
split_shell=$(env "${split_env[@]}" "$ROOT/bin/omarchy-battery-limit" status --shell)
grep -Fx $'state\toff' <<<"$split_shell" >/dev/null || fail "split-PMIC starts off" "$split_shell"
grep -Fx $'supported\t1' <<<"$split_shell" >/dev/null || fail "split-PMIC detects USB charger threshold support" "$split_shell"
grep -Fx $'supply\tmax77759-charger' <<<"$split_shell" >/dev/null || fail "split-PMIC reports USB charger control supply" "$split_shell"
grep -Fx $'bypass_supported\t1' <<<"$split_shell" >/dev/null || fail "split-PMIC detects input_suspend bypass support" "$split_shell"
grep -Fx $'bypass_kind\tinput_suspend' <<<"$split_shell" >/dev/null || fail "split-PMIC reports input_suspend bypass kind" "$split_shell"
grep -Fx $'bypass_state\toff' <<<"$split_shell" >/dev/null || fail "input_suspend=0 reports bypass_state=off" "$split_shell"

env "${split_env[@]}" "$ROOT/bin/omarchy-battery-limit" on
[[ $(<"$pmic_dir/split/max77759-charger/charge_control_end_threshold") == "80" ]] || fail "split-PMIC on writes 80 to USB charger supply"
printf '1\n' >"$pmic_dir/split/max77759-charger/input_suspend"
grep -Fx $'bypass_state\ton' <<<"$(env "${split_env[@]}" "$ROOT/bin/omarchy-battery-limit" status --shell)" >/dev/null || fail "input_suspend=1 reports bypass_state=on"

# omarchy-battery-status --shell also picks up split-PMIC USB charger limits.
cat >"$pmic_dir/bin/upower" <<'STUB'
#!/bin/bash
if [[ $1 == "-e" ]]; then
  echo "/org/freedesktop/UPower/devices/battery_max170xx_battery"
  exit 0
fi
if [[ $1 == "-i" ]]; then
  cat <<'INFO'
  native-path:          max170xx_battery
  power supply:         yes
  state:                charging
  energy:               14.0 Wh
  energy-full:          18.0 Wh
  energy-rate:          4.0 W
  percentage:           78%
INFO
  exit 0
fi
exit 1
STUB
chmod +x "$pmic_dir/bin/upower"
split_status=$(OMARCHY_POWER_SUPPLY_PATH="$pmic_dir/split" OMARCHY_SLEEP_RUN_DIR="$pmic_dir/no-run" OMARCHY_SLEEP_STATE_DIR="$pmic_dir/no-state" OMARCHY_BATTERY_STATE_DIR="$pmic_dir/split-state" PATH="$pmic_dir/bin:$PATH" "$ROOT/bin/omarchy-battery-status" --shell)
grep -Fx $'limit_supported\t1' <<<"$split_status" >/dev/null || fail "battery-status reports limit_supported=1 on split-PMIC USB charger" "$split_status"
grep -Fx $'limit_state\ton' <<<"$split_status" >/dev/null || fail "battery-status reports limit_state=on on split-PMIC USB charger" "$split_status"
grep -Fx $'threshold\t80%' <<<"$split_status" >/dev/null || fail "battery-status reports split-PMIC threshold" "$split_status"
pass "omarchy-battery-limit and omarchy-battery-status support split-PMIC USB charger supplies"

# Bypass-only PMIC (charging_enabled without charge_control_end_threshold),
# peripheral Device-scoped exclusion, and symlinked sysfs attribute guard.
mkdir -p "$pmic_dir/edge/pmic-bat" "$pmic_dir/edge/hidpp_mouse"
printf 'Battery\n' >"$pmic_dir/edge/pmic-bat/type"
printf '1\n' >"$pmic_dir/edge/pmic-bat/present"
printf '0\n' >"$pmic_dir/edge/pmic-bat/charging_enabled"
printf '100\n' >"$pmic_dir/outside-threshold"
ln -s "$pmic_dir/outside-threshold" "$pmic_dir/edge/pmic-bat/charge_control_end_threshold"
printf 'Battery\n' >"$pmic_dir/edge/hidpp_mouse/type"
printf 'Device\n' >"$pmic_dir/edge/hidpp_mouse/scope"
printf '100\n' >"$pmic_dir/edge/hidpp_mouse/charge_control_end_threshold"

edge_env=(OMARCHY_POWER_SUPPLY_PATH="$pmic_dir/edge" OMARCHY_BATTERY_STATE_DIR="$pmic_dir/edge-state" PATH="$pmic_dir/bin:$PATH")
edge_shell=$(env "${edge_env[@]}" "$ROOT/bin/omarchy-battery-limit" status --shell)
grep -Fx $'state\tunsupported' <<<"$edge_shell" >/dev/null || fail "symlinked and Device-scoped thresholds remain unsupported" "$edge_shell"
grep -Fx $'supported\t0' <<<"$edge_shell" >/dev/null || fail "symlinked and Device-scoped thresholds report supported=0" "$edge_shell"
grep -Fx $'bypass_supported\t1' <<<"$edge_shell" >/dev/null || fail "charging_enabled bypass is detected even when threshold is unsupported" "$edge_shell"
grep -Fx $'bypass_kind\tcharging_enabled' <<<"$edge_shell" >/dev/null || fail "charging_enabled reports correct bypass_kind" "$edge_shell"
grep -Fx $'bypass_state\ton' <<<"$edge_shell" >/dev/null || fail "charging_enabled=0 reports bypass_state=on" "$edge_shell"
! env "${edge_env[@]}" "$ROOT/bin/omarchy-battery-limit" on 2>/dev/null || fail "battery-limit refuses to write through symlinked or Device-scoped thresholds"
[[ $(<"$pmic_dir/outside-threshold") == "100" ]] || fail "symlink target remains untouched"

# Paired start/end write ordering must maintain start < end after every write
# so drivers enforcing that invariant (e.g. qcom_battmgr) never return EINVAL.
verify_write_order() {
  local init_start=$1 init_end=$2 mode=$3 expected_seq=$4 label=$5
  local trace_log=$pmic_dir/order-$label.trace
  printf '%s\n' "$init_start" >"$pmic_dir/qcom/qcom-battmgr-bat/charge_control_start_threshold"
  printf '%s\n' "$init_end" >"$pmic_dir/qcom/qcom-battmgr-bat/charge_control_end_threshold"
  OMARCHY_POWER_SUPPLY_PATH="$pmic_dir/qcom" bash -x "$ROOT/bin/omarchy-battery-limit-write" "$mode" 2>"$trace_log"
  python3 - "$trace_log" "$init_start" "$init_end" "$expected_seq" "$label" <<'PY' || fail "write ordering failed for $label" "$(cat "$trace_log")"
import re, sys
trace_path, start, end, expected_csv, label = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4], sys.argv[5]
writes = []
for line in open(trace_path, encoding="utf-8", errors="replace"):
    m = re.search(r"\bwrite_sysfs_val\s+\S+/(charge_control_(?:start|end)_threshold)\s+([0-9]+)\b", line)
    if not m:
        continue
    node, val = m.group(1), int(m.group(2))
    writes.append(f"{node}={val}")
    if node == "charge_control_start_threshold":
        start = val
    else:
        end = val
    assert start < end, f"{label}: invariant start < end violated after {node}={val} (start={start}, end={end})"
expected = expected_csv.split(",")
assert writes == expected, f"{label}: expected writes {expected}, got {writes}"
PY
}

# Starting pair above target end (85/90 -> 75/80): start must be lowered first.
verify_write_order 85 90 on "charge_control_start_threshold=75,charge_control_end_threshold=80" "lower-from-85-90"
# Starting pair below target end (55/60 -> 75/80): end must be raised first.
verify_write_order 55 60 on "charge_control_end_threshold=80,charge_control_start_threshold=75" "raise-from-55-60"
# Turning limit off (75/80 -> 0/100): end must be raised before resetting start.
verify_write_order 75 80 off "charge_control_end_threshold=100,charge_control_start_threshold=0" "disable-from-75-80"
pass "omarchy-battery-limit-write preserves start < end write ordering in both directions"

# Desktop elevation path: root-owned (non-writable) sysfs threshold nodes
# elevate through sudo -n (when sudoers grants !authenticate) or pkexec, while
# keeping user state files (top-up-once) under the caller's state directory.
mkdir -p "$pmic_dir/ro/qcom-battmgr-bat" "$pmic_dir/ro-stubs"
printf 'Battery\n' >"$pmic_dir/ro/qcom-battmgr-bat/type"
printf '0\n' >"$pmic_dir/ro/qcom-battmgr-bat/charge_control_start_threshold"
printf '100\n' >"$pmic_dir/ro/qcom-battmgr-bat/charge_control_end_threshold"
chmod 0444 "$pmic_dir/ro/qcom-battmgr-bat/charge_control_start_threshold" "$pmic_dir/ro/qcom-battmgr-bat/charge_control_end_threshold"

elevate_log=$pmic_dir/elevate.log
cat >"$pmic_dir/ro-stubs/sudo" <<'STUB'
#!/bin/bash
if [[ $1 == "-n" && $2 == "-l" ]]; then
  [[ -n ${TEST_SUDO_GRANT:-} ]] && echo "    Options: !authenticate"
  exit 0
fi
flag=""
if [[ $1 == "-n" ]]; then flag=" -n"; shift; fi
echo "sudo$flag $(basename "$1") $2" >>"$ELEVATE_LOG"
chmod 0644 "$OMARCHY_POWER_SUPPLY_PATH"/qcom-battmgr-bat/charge_control_*_threshold
rc=0
"$OMARCHY_PATH/bin/$(basename "$1")" "${@:2}" || rc=$?
chmod 0444 "$OMARCHY_POWER_SUPPLY_PATH"/qcom-battmgr-bat/charge_control_*_threshold
exit "$rc"
STUB
cat >"$pmic_dir/ro-stubs/pkexec" <<'STUB'
#!/bin/bash
echo "pkexec $(basename "$1") $2" >>"$ELEVATE_LOG"
if [[ -n ${TEST_PKEXEC_CANCEL:-} ]]; then
  exit 126
fi
chmod 0644 "$OMARCHY_POWER_SUPPLY_PATH"/qcom-battmgr-bat/charge_control_*_threshold
rc=0
"$OMARCHY_PATH/bin/$(basename "$1")" "${@:2}" || rc=$?
chmod 0444 "$OMARCHY_POWER_SUPPLY_PATH"/qcom-battmgr-bat/charge_control_*_threshold
exit "$rc"
STUB
chmod +x "$pmic_dir/ro-stubs/sudo" "$pmic_dir/ro-stubs/pkexec"

ro_env=(OMARCHY_PATH="$ROOT" OMARCHY_POWER_SUPPLY_PATH="$pmic_dir/ro" OMARCHY_BATTERY_STATE_DIR="$pmic_dir/ro-state" ELEVATE_LOG="$elevate_log" PATH="$pmic_dir/ro-stubs:$pmic_dir/bin:$PATH")
[[ $(env "${ro_env[@]}" "$ROOT/bin/omarchy-battery-limit" status) == "off" ]] || fail "read-only threshold still reports status"

if (( EUID != 0 )); then
  : >"$elevate_log"
  env "${ro_env[@]}" TEST_SUDO_GRANT=1 "$ROOT/bin/omarchy-battery-limit" on </dev/null
  [[ $(<"$elevate_log") == "sudo -n omarchy-battery-limit-write on" ]] || fail "passwordless sudoers grant uses sudo -n without prompting" "$(cat "$elevate_log")"
  [[ $(<"$pmic_dir/ro/qcom-battmgr-bat/charge_control_end_threshold") == "80" ]] || fail "elevated sudo -n write updates end threshold to 80"
  [[ $(<"$pmic_dir/ro/qcom-battmgr-bat/charge_control_start_threshold") == "75" ]] || fail "elevated sudo -n write updates start threshold to 75"

  : >"$elevate_log"
  env "${ro_env[@]}" "$ROOT/bin/omarchy-battery-limit" once </dev/null
  [[ $(<"$elevate_log") == "pkexec omarchy-battery-limit-write off" ]] || fail "without sudoers grant, non-interactive desktop toggle falls back to pkexec" "$(cat "$elevate_log")"
  [[ $(<"$pmic_dir/ro/qcom-battmgr-bat/charge_control_end_threshold") == "100" ]] || fail "pkexec fallback raises end threshold to 100"
  [[ -f $pmic_dir/ro-state/top-up-once ]] || fail "top-up-once stays under the user's state directory"

  rm -f "$pmic_dir/ro-state/top-up-once"
  : >"$elevate_log"
  ! env "${ro_env[@]}" TEST_PKEXEC_CANCEL=1 "$ROOT/bin/omarchy-battery-limit" once </dev/null 2>/dev/null || fail "cancelled pkexec fails cleanly"
  [[ ! -e $pmic_dir/ro-state/top-up-once ]] || fail "cancelled pkexec does not write top-up-once"
fi
chmod 0644 "$pmic_dir/ro/qcom-battmgr-bat/charge_control_start_threshold" "$pmic_dir/ro/qcom-battmgr-bat/charge_control_end_threshold"

# Validate sudoers drop-in syntax and helper argument bounds.
! "$ROOT/bin/omarchy-battery-limit-write" bogus >/dev/null 2>&1 || fail "omarchy-battery-limit-write rejects invalid arguments"
if command -v visudo >/dev/null 2>&1; then
  visudo -cf "$ROOT/etc/sudoers.d/omarchy-battery-limit" >/dev/null || fail "etc/sudoers.d/omarchy-battery-limit passes visudo"
fi
pass "omarchy-battery-limit handles charging_enabled bypass, rejects symlinks and peripherals, and elevates desktop sysfs writes"

# omarchy-battery-usage soak wizard: heavy load, light load, deep sleep, and standby from full.
usage_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir" "$hold_dir" "$hwdb_dir" "$dual_dir" "$pmic_dir" "$usage_dir"' EXIT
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
