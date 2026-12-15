#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

script="$ROOT/bin/omarchy-brightness-auto"
shipped_unit="$ROOT/default/systemd/user/omarchy-brightness-auto.service"

[[ -x $script ]] || fail "automatic brightness command is installed"
source "$script"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

generic_sensor="$test_tmp/iio/iio:device0"
apple_sensor="$test_tmp/devices/usb/1-1/1-1:1.8/iio:device1"
mkdir -p "$generic_sensor" "$apple_sensor"
printf '50\n' >"$generic_sensor/in_illuminance_input"
printf '05ac\n' >"$test_tmp/devices/usb/1-1/idVendor"
printf '1114\n' >"$test_tmp/devices/usb/1-1/idProduct"
printf '10\n' >"$apple_sensor/in_illuminance_raw"
printf '0.5\n' >"$apple_sensor/in_illuminance_offset"
printf '2\n' >"$apple_sensor/in_illuminance_scale"
ln -s "$apple_sensor" "$test_tmp/iio/iio:device1"

read -r kind sensor < <(find_sensors "$test_tmp/iio")
[[ $sensor == $test_tmp/iio/iio:device1 && $kind == "apple" ]] ||
  fail "Apple ambient sensor is preferred when several sensors exist"
[[ $(read_lux "$sensor") == "21" ]] || fail "raw sensor values use their IIO offset and scale"
needs_adjustment 100 99 || fail "a settled display can reach full brightness from 99%"
needs_adjustment 100 100 && fail "full brightness does not trigger redundant writes"
needs_adjustment 99 100 && fail "one point of downward jitter leaves full brightness alone"
needs_adjustment 99 98 && fail "one point below the ceiling still counts as noise"
[[ $(smooth_and_curve 13) == "13 5" ]] || fail "a dim room leaves room to dim further"
[[ $(target_with_offset 5 -5) == "1" ]] || fail "a manual zero cannot make automatic dimming black out the screen"
[[ $(smooth_and_curve 0.1) == "0.1 1" ]] || fail "dark readings clamp the curve floor before computing an offset"
read -r _ bright_target < <(smooth_and_curve 3276800)
[[ $(target_with_offset "$bright_target" -46) == "89" ]] ||
  fail "a manual baseline does not cap bright-light headroom"
[[ $(smooth_and_curve 100 1600) == "200 30" ]] || fail "ambient readings are smoothed in log space"
[[ $(smooth_and_curve 1600 100) == "800 45" ]] || fail "dimming smooths at the same rate as brightening"
[[ $(smooth_and_curve 200.005 200) == "200 30" ]] || fail "smoothing settles on a steady reading"
[[ $(step_toward 45 35) == "36" ]] || fail "brightness changes step smoothly by one percent"
reading_changed 172800 172900 && fail "sensor jitter under 1% is no change"
reading_changed 172800 175000 || fail "a light change over 1% is a change"
reading_changed 5 6 || fail "a small change in dim light is a change"
reading_changed 12.5 bad || fail "a reading that is not a number is a change"
reading_changed 0.1 0.9 || fail "a fractional change in dark light is a change"
reading_changed 12.5 12.55 && fail "fractional jitter under 1% is no change"
pass "automatic brightness sensor and curve behavior"

add_apple_sensor() {
  local usb_device="$test_tmp/devices/usb/$2"

  mkdir -p "$usb_device/$2:1.8/iio:device$3"
  printf '05ac\n' >"$usb_device/idVendor"
  printf '%s\n' "$4" >"$usb_device/idProduct"
  printf '%s\n' "$5" >"$usb_device/$2:1.8/iio:device$3/in_illuminance_input"
  ln -s "$usb_device/$2:1.8/iio:device$3" "$1/iio:device$3"
}
mkdir -p "$test_tmp/iio-pair/iio:device0"
printf '500\n' >"$test_tmp/iio-pair/iio:device0/in_illuminance_input"
add_apple_sensor "$test_tmp/iio-pair" 9-1.4 1 1114 0
add_apple_sensor "$test_tmp/iio-pair" 1-1.4 2 1118 236
read -ra found < <(find_sensors "$test_tmp/iio-pair")
[[ ${found[*]} == "apple $test_tmp/iio-pair/iio:device1 $test_tmp/iio-pair/iio:device2" ]] ||
  fail "every Apple display sensor is used" "${found[*]}"
[[ $(brightest_lux "${found[@]:1}") == "236" ]] || fail "Apple displays follow their brightest sensor"
pass "Apple displays follow their brightest sensor"

(
  iio_root="$test_tmp/hotplug"
  mkdir -p "$iio_root"
  add_apple_sensor "$iio_root" 5-1 0 1114 200
  manual_stamp="$test_tmp/hotplug-manual"
  brightness=30
  tick=0
  select_monitor() { printf 'DP-1\n'; }
  read_brightness() { printf '%s\n' "$brightness"; }
  write_brightness() { brightness=$2; }
  wait_for_tick() {
    (( ++tick <= 60 )) || return 1
    case "$tick" in
      1)
        add_apple_sensor "$iio_root" 5-2 1 1114 800
        monitors_changed=1
        ;;
      31)
        (( brightness == 45 )) || fail "a brighter second display raises brightness" "got $brightness%"
        mv "$iio_root/iio:device1" "$test_tmp/disconnected"
        monitors_changed=1
        ;;
    esac
  }
  control_session apple DP-1 "$iio_root/iio:device0"
  (( brightness == 30 )) || fail "disconnecting the brighter display restores brightness" "got $brightness%"
)
pass "Apple sensors follow display changes while the same monitor stays selected"

(
  lux_read_count="$test_tmp/lux-read-count"
  sleep_count="$test_tmp/contention-sleep-count"
  contention_channel="$test_tmp/contention-channel"
  write_count="$test_tmp/contention-write-count"
  contention_writes="$test_tmp/contention-writes"
  printf '0\n' >"$lux_read_count"
  printf '0\n' >"$sleep_count"
  printf '0\n' >"$contention_channel"
  printf '0\n' >"$write_count"
  : >"$contention_writes"
  smoothing_new_weight=1

  read_lux() {
    local count=""
    read -r count <"$lux_read_count"
    printf '%s\n' "$(( count + 1 ))" >"$lux_read_count"
    (( count == 0 )) && printf '200\n' || printf '240\n'
  }
  read_brightness() { printf '30\n'; }
  select_monitor() { printf 'eDP-1\n'; }
  find_illuminance_channel() { printf '%s\n' "$contention_channel"; }
  log_state() { :; }
  wait_for_tick() {
    local count=""
    read -r count <"$sleep_count"
    (( count < 2 )) || return 1
    printf '%s\n' "$(( count + 1 ))" >"$sleep_count"
    printf '%s\n' "$(( count + 1 ))" >"$contention_channel"
  }
  write_brightness() {
    local count=""
    read -r count <"$write_count"
    printf '%s\n' "$2" >>"$contention_writes"
    printf '%s\n' "$(( count + 1 ))" >"$write_count"
    (( count > 0 )) || return 75
  }

  control_session generic eDP-1 ignored
  [[ $(cat "$contention_writes") == $'31\n31' ]] ||
    fail "a contended automatic write retries without advancing its brightness state"
)
pass "automatic brightness retries a contended write"

(
  sleep_count="$test_tmp/steady-retry-sleep-count"
  steady_channel="$test_tmp/steady-retry-channel"
  write_count="$test_tmp/steady-retry-write-count"
  steady_writes="$test_tmp/steady-retry-writes"
  printf '0\n' >"$sleep_count"
  printf '200\n' >"$steady_channel"
  printf '0\n' >"$write_count"
  : >"$steady_writes"
  smoothing_new_weight=1

  read_lux() { cat "$steady_channel"; }
  read_brightness() { printf '30\n'; }
  select_monitor() { printf 'eDP-1\n'; }
  find_illuminance_channel() { printf '%s\n' "$steady_channel"; }
  log_state() { :; }
  wait_for_tick() {
    local count=""
    read -r count <"$sleep_count"
    (( count < 2 )) || return 1
    printf '%s\n' "$(( count + 1 ))" >"$sleep_count"
    printf '240\n' >"$steady_channel"
  }
  write_brightness() {
    local count=""
    read -r count <"$write_count"
    printf '%s\n' "$2" >>"$steady_writes"
    printf '%s\n' "$(( count + 1 ))" >"$write_count"
    (( count > 0 )) || return 75
  }

  control_session generic eDP-1 ignored
  [[ $(cat "$steady_writes") == $'31\n31' ]] ||
    fail "a contended automatic write retries after the light settles"
)
pass "automatic brightness retries a contended write after the light settles"

(
  sleep_count="$test_tmp/manual-sleep-count"
  manual_channel="$test_tmp/manual-channel"
  manual_brightness="$test_tmp/manual-brightness"
  manual_writes="$test_tmp/manual-writes"
  printf '0\n' >"$sleep_count"
  printf '200\n' >"$manual_channel"
  printf '30\n' >"$manual_brightness"
  : >"$manual_writes"

  read_lux() { cat "$manual_channel"; }
  read_brightness() { cat "$manual_brightness"; }
  select_monitor() { printf 'eDP-1\n'; }
  find_illuminance_channel() { printf '%s\n' "$manual_channel"; }
  log_state() { :; }
  wait_for_tick() {
    local count=""
    read -r count <"$sleep_count"
    (( count < 8 )) || return 1
    printf '%s\n' "$(( count + 1 ))" >"$sleep_count"
    (( count == 0 )) && printf '3200\n' >"$manual_channel"
    (( count == 1 )) && printf '40\n' >"$manual_brightness"
    true
  }
  write_brightness() {
    printf '%s\n' "$2" >>"$manual_writes"
    printf '%s\n' "$2" >"$manual_brightness"
  }

  control_session generic eDP-1 ignored
  [[ $(cat "$manual_brightness") == "40" ]] ||
    fail "a manual change during a ramp is the new baseline" "writes: $(paste -sd ' ' "$manual_writes")"
)
pass "a manual change during a ramp is the new baseline"

for jump_lux in 800 300 3200; do
  (
    sleep_count="$test_tmp/return-sleep-count-$jump_lux"
    return_channel="$test_tmp/return-channel-$jump_lux"
    return_brightness="$test_tmp/return-brightness-$jump_lux"
    tick_intervals="$test_tmp/return-intervals-$jump_lux"
    printf '0\n' >"$sleep_count"
    printf '200\n' >"$return_channel"
    printf '30\n' >"$return_brightness"
    : >"$tick_intervals"

    read_lux() { cat "$return_channel"; }
    read_brightness() { cat "$return_brightness"; }
    select_monitor() { printf 'eDP-1\n'; }
    find_illuminance_channel() { printf '%s\n' "$return_channel"; }
    log_state() { :; }
    wait_for_tick() {
      local count=""
      printf '%s\n' "$1" >>"$tick_intervals"
      read -r count <"$sleep_count"
      (( count < 100 )) || return 1
      printf '%s\n' "$(( count + 1 ))" >"$sleep_count"
      (( count == 0 )) && printf '50\n' >"$return_brightness"
      (( count == 1 )) && printf '%s\n' "$jump_lux" >"$return_channel"
      (( count == 50 )) && printf '200\n' >"$return_channel"
      true
    }
    write_brightness() { printf '%s\n' "$2" >"$return_brightness"; }

    control_session generic eDP-1 ignored
    [[ $(cat "$return_brightness") == "50" ]] ||
      fail "a manual level returns with the light it was set in ($jump_lux lux)" "brightness: $(cat "$return_brightness")"
    grep -Fx "$(( ramp_ms * 1000 ))" "$tick_intervals" >/dev/null ||
      fail "an active ramp uses the fast tick interval"
  )
done
pass "a manual level returns with the light it was set in"

(
  ish_sensor="$test_tmp/ish-sensor"
  ish_ticks=0
  ish_brightness="$test_tmp/ish-brightness"
  mkdir -p "$ish_sensor"
  printf '1\n' >"$ish_sensor/in_illuminance_scale"
  printf '30\n' >"$ish_brightness"
  exec {samples}< <(printf '%s\n' 200 800 800 end)
  ln -s "/dev/fd/$samples" "$ish_sensor/in_illuminance_raw"

  read_brightness() { cat "$ish_brightness"; }
  select_monitor() { printf 'eDP-1\n'; }
  log_state() { :; }
  wait_for_tick() { (( ++ish_ticks <= 12 )); }
  write_brightness() { printf '%s\n' "$2" >"$ish_brightness"; }

  control_session generic eDP-1 "$ish_sensor" || fail "the sensor session completes without error"
  (( ish_ticks == 13 )) || fail "the sensor session finishes all twelve ticks"
  read -r sample <&"$samples" && [[ $sample == "end" ]] ||
    fail "the sensor session reads exactly three raw samples"
)
pass "sensor raw reads stay single-read and rate-limited"

(
  apple_ticks="$test_tmp/apple-ramp-ticks"
  apple_reads="$test_tmp/apple-ramp-reads"
  apple_channel="$test_tmp/apple-ramp-channel"
  apple_brightness="$test_tmp/apple-ramp-brightness"
  apple_writes="$test_tmp/apple-ramp-writes"
  manual_stamp="$test_tmp/apple-ramp-manual"
  printf '0\n' >"$apple_ticks"
  printf '200\n' >"$apple_channel"
  printf '30\n' >"$apple_brightness"
  : >"$apple_reads"
  : >"$apple_writes"

  read_lux() { cat "$apple_channel"; }
  read_brightness() {
    printf 'read\n' >>"$apple_reads"
    cat "$apple_brightness"
  }
  select_monitor() { printf 'DP-1\n'; }
  find_illuminance_channel() { printf '%s\n' "$apple_channel"; }
  log_state() { :; }
  wait_for_tick() {
    local count=""
    read -r count <"$apple_ticks"
    (( count < 8 )) || return 1
    printf '%s\n' "$(( count + 1 ))" >"$apple_ticks"
    (( count == 0 )) && printf '3200\n' >"$apple_channel"
    (( count == 5 )) && { printf '42\n' >"$apple_brightness"; printf '1\n' >"$manual_stamp"; }
    true
  }
  write_brightness() {
    printf '%s\n' "$2" >>"$apple_writes"
    printf '%s\n' "$2" >"$apple_brightness"
  }

  control_session apple DP-1 ignored
  (( $(wc -l <"$apple_reads") == 4 )) ||
    fail "Apple ramps skip redundant reads and still catch manual changes" "reads: $(wc -l <"$apple_reads")"
  [[ $(cat "$apple_brightness") == "42" ]] ||
    fail "Apple ramps honor a manual change signaled by the stamp" "brightness: $(cat "$apple_brightness")"
)
pass "Apple ramps skip redundant reads and still catch manual changes"

(
  wake_sensor="$test_tmp/wake-sensor"
  mkdir -p "$wake_sensor"
  printf '1\n' >"$wake_sensor/in_illuminance_input"
  brightness=1
  tick=0
  manual_stamp="$test_tmp/wake-manual"
  hyprctl() {
    printf '[
      {"name":"DP-1","make":"Apple Computer Inc","model":"StudioDisplay","disabled":false,"dpmsStatus":%s},
      {"name":"DP-3","make":"Apple Computer Inc","model":"StudioDisplay","disabled":false,"dpmsStatus":%s},
      {"name":"BENCH","disabled":false,"dpmsStatus":true}
    ]\n' "$first_on" "$second_on"
  }
  read_brightness() { printf '%s\n' "$brightness"; }
  write_brightness() {
    (( tick >= 9 )) || fail "no brightness write until both Apple displays wake" "tick $tick wrote $2%"
    brightness=$2
  }
  wait_for_tick() {
    (( ++tick <= 70 )) || return 1
    case "$tick" in
      1) first_on=false; second_on=false; printf '200\n' >"$wake_sensor/in_illuminance_input" ;;
      2) printf '2200\n' >"$wake_sensor/in_illuminance_input" ;;
      8) first_on=true ;;
      9) second_on=true ;;
    esac
  }

  control_session apple DP-1 "$wake_sensor"
  (( brightness == 56 )) || fail "wake applies the latest target without another light change" "got $brightness%"
)
pass "automatic brightness waits for both Apple displays to wake"

for landing_delay in 0 1; do
  (
    raise_sensor="$test_tmp/raise-sensor-$landing_delay"
    mkdir -p "$raise_sensor"
    printf '1200\n' >"$raise_sensor/in_illuminance_input"
    manual_stamp="$test_tmp/raise-manual-$landing_delay"
    brightness=62
    awake=true
    tick=0
    hyprctl() {
      printf '[{"name":"DP-1","make":"Apple Computer Inc","model":"StudioDisplay","disabled":false,"dpmsStatus":%s}]\n' "$awake"
    }
    read_brightness() { printf '%s\n' "$brightness"; }
    write_brightness() { brightness=$2; }
    log_state() { :; }
    wait_for_tick() {
      (( ++tick <= 120 )) || return 1
      (( tick == 1 )) && { brightness=1; awake=false; printf '1\n' >"$manual_stamp"; }
      (( tick == 2 )) && printf '900\n' >"$raise_sensor/in_illuminance_input"
      (( tick == 30 )) && awake=true
      (( tick == 40 )) && printf '2\n' >"$manual_stamp"
      (( tick == 40 + landing_delay )) && brightness=50
      if (( tick == 50 )); then
        [[ $brightness == "50" ]] || fail "a raised level holds in steady light" "got $brightness%"
        printf '300\n' >"$raise_sensor/in_illuminance_input"
      fi
      return 0
    }

    control_session apple DP-1 "$raise_sensor" || true
    (( tick > 120 )) || fail "the session survives a raise after a dim wake" "ended at tick $tick"
    (( brightness == 38 )) || fail "raising a dimmed display keeps automatic brightness following the light" "got $brightness%"
  )
done
pass "raising a dimmed display keeps automatic brightness following the light"

indexed_sensor="$test_tmp/iio-indexed/iio:device0"
mkdir -p "$indexed_sensor"
printf '10\n' >"$indexed_sensor/in_illuminance0_raw"
printf '0.5\n' >"$indexed_sensor/in_illuminance0_offset"
printf '2\n' >"$indexed_sensor/in_illuminance_scale"
if ! read -r kind sensor < <(find_sensors "$test_tmp/iio-indexed"); then
  fail "indexed IIO illuminance channels are discovered"
fi
[[ $sensor == $indexed_sensor && $kind == "generic" ]] ||
  fail "indexed IIO illuminance channels are discovered"
[[ $(read_lux "$sensor") == "21" ]] ||
  fail "indexed IIO channels use channel and shared calibration attributes"
pass "automatic brightness supports indexed IIO illuminance channels"

mock_bin="$test_tmp/bin"
systemctl_state="$test_tmp/systemctl-state"
systemctl_calls="$test_tmp/systemctl-calls"
monitors_file="$test_tmp/monitors.json"
mkdir -p "$mock_bin"
printf 'disabled inactive\n' >"$systemctl_state"
printf '%s\n' '[{"name":"eDP-1","make":"BOE","model":"Panel","disabled":false}]' >"$monitors_file"

cat >"$mock_bin/hyprctl" <<'SH'
#!/bin/bash
[[ ${1:-} == "monitors" && ${2:-} == "-j" ]] || exit 1
cat "$MONITORS_FILE"
SH

cat >"$mock_bin/omarchy-brightness-display" <<'SH'
#!/bin/bash
[[ ${BRIGHTNESS_AVAILABLE:-1} == "1" ]] || exit 1
if (( $# == 2 )) && [[ $1 == "--monitor" ]]; then
  printf '%s\n' "${BRIGHTNESS_VALUE:-30}"
elif (( $# == 5 )) && [[ $1 == "--no-osd" && $2 == "--monitor" && $5 == "--nonblocking" ]]; then
  printf '%s\n' "$*" >>"$BRIGHTNESS_WRITES"
else
  exit 2
fi
SH

cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$SYSTEMCTL_CALLS"
exit 1
SH

cat >"$mock_bin/systemctl" <<'SH'
#!/bin/bash
read -r enabled active <"$SYSTEMCTL_STATE"
case "$*" in
  "--user daemon-reload") ;;
  "--user is-enabled --quiet omarchy-brightness-auto.service") [[ $enabled == "enabled" ]] ;;
  "--user is-active --quiet omarchy-brightness-auto.service") [[ $active == "active" ]] ;;
  "--user enable --now omarchy-brightness-auto.service")
    printf 'enabled active\n' >"$SYSTEMCTL_STATE"
    printf '%s\n' "$*" >>"$SYSTEMCTL_CALLS"
    ;;
  "--user disable --now omarchy-brightness-auto.service")
    [[ -z ${SYSTEMCTL_DISABLE_FAIL:-} ]] || exit 1
    printf 'disabled inactive\n' >"$SYSTEMCTL_STATE"
    printf '%s\n' "$*" >>"$SYSTEMCTL_CALLS"
    ;;
  *) exit 2 ;;
esac
SH
chmod +x "$mock_bin"/*

brightness_writes="$test_tmp/brightness-writes"
: >"$brightness_writes"
if ! BRIGHTNESS_WRITES="$brightness_writes" PATH="$mock_bin:$PATH" write_brightness eDP-1 31; then
  fail "automatic brightness keeps silent writes compatible with older display commands"
fi
grep -Fx -- '--no-osd --monitor eDP-1 31% --nonblocking' "$brightness_writes" >/dev/null ||
  fail "automatic brightness keeps silent writes compatible with older display commands"
pass "automatic brightness keeps silent writes compatible with older display commands"

run_auto() {
  XDG_CONFIG_HOME="$test_tmp/config" OMARCHY_PATH="$ROOT" \
    OMARCHY_AUTO_BRIGHTNESS_IIO_ROOT="${AUTO_IIO_ROOT:-$test_tmp/iio-generic}" \
    SYSTEMCTL_STATE="$systemctl_state" SYSTEMCTL_CALLS="$systemctl_calls" \
    MONITORS_FILE="$monitors_file" BRIGHTNESS_WRITES="$test_tmp/brightness-writes" \
    PATH="$mock_bin:$PATH" "$script" "$@"
}

mkdir -p "$test_tmp/iio-generic/iio:device0"
printf '200\n' >"$test_tmp/iio-generic/iio:device0/in_illuminance_input"

status=$(run_auto status)
jq -e '.supported == true and .enabled == false and .active == false' <<<"$status" >/dev/null ||
  fail "automatic brightness reports supported disabled state" "$status"
status=$(BRIGHTNESS_AVAILABLE=0 run_auto status)
jq -e '.supported == false' <<<"$status" >/dev/null ||
  fail "automatic brightness hides when its mapped display is not controllable" "$status"

printf '%s\n' '[
  {"name":"DP-1","make":"Apple Computer Inc","model":"StudioDisplay","disabled":false},
  {"name":"DP-3","make":"Apple Computer Inc","model":"StudioDisplay","disabled":false}
]' >"$monitors_file"
status=$(AUTO_IIO_ROOT="$test_tmp/iio" run_auto status)
jq -e '.supported == true' <<<"$status" >/dev/null ||
  fail "automatic brightness supports a group of Apple displays" "$status"

installed_unit="$test_tmp/config/systemd/user/omarchy-brightness-auto.service"
run_auto on
SYSTEMCTL_DISABLE_FAIL=1 run_auto off && fail "turning automatic brightness off reports a service that did not stop"
[[ -e $installed_unit ]] || fail "a service that did not stop keeps its unit"
cmp -s "$shipped_unit" "$installed_unit" || fail "turning automatic brightness on installs its unit"
run_auto toggle
[[ $(grep -Fxc -- '-q omarchy.monitor automaticBrightnessChanged' "$systemctl_calls") == 2 ]] ||
  fail "only successful service changes notify the panel" "$(cat "$systemctl_calls")"
[[ ! -e $installed_unit ]] || fail "turning automatic brightness off removes its unit"
grep -Fx -- '--user enable --now omarchy-brightness-auto.service' "$systemctl_calls" >/dev/null ||
  fail "automatic brightness can be enabled"
grep -Fx -- '--user disable --now omarchy-brightness-auto.service' "$systemctl_calls" >/dev/null ||
  fail "automatic brightness can be disabled"
pass "automatic brightness exposes persistent service controls"

session_sensor="$test_tmp/session-sensor"
tick_count="$test_tmp/tick-count"
mkdir -p "$session_sensor"
printf '200\n' >"$session_sensor/in_illuminance_input"
printf '0\n' >"$tick_count"
: >"$brightness_writes"
(
  wait_for_tick() {
    local count=""
    read -r count <"$tick_count"
    (( count == 0 )) || return 1
    printf '1\n' >"$tick_count"
    printf '[]\n' >"$monitors_file"
    monitors_changed=1
  }

  if MONITORS_FILE="$monitors_file" BRIGHTNESS_WRITES="$brightness_writes" \
    PATH="$mock_bin:$PATH" control_session generic eDP-1 "$session_sensor" 2>/dev/null; then
    fail "automatic brightness detects display loss under steady light"
  fi
)
[[ ! -s $brightness_writes ]] || fail "display loss does not write a stale brightness target"
pass "automatic brightness remaps after display loss under steady light"

lux_reads="$test_tmp/steady-lux-reads"
: >"$lux_reads"
(
  steady_ticks=0
  wait_for_tick() { (( ++steady_ticks <= 3 )); }
  read_lux() {
    printf 'read\n' >>"$lux_reads"
    printf '200\n'
  }
  read_brightness() { printf '30\n'; }
  select_monitor() { printf 'eDP-1\n'; }
  log_state() { :; }

  control_session generic eDP-1 "$session_sensor" || fail "the steady light session completes without error"
  (( steady_ticks == 4 )) || fail "the steady light session finishes all three ticks"
)
(( $(wc -l <"$lux_reads") == 1 )) || fail "steady light reads only the raw sensor value on each poll"
pass "steady light reads only the raw sensor value on each poll"

(
  exec {events}<<<$'workspace>>2\nmonitoraddedv2>>1,DP-2,Apple'
  monitors_changed=0
  next_tick=$(( ${EPOCHREALTIME//[!0-9]/} + 60000000 ))
  wait_for_tick && fail "the poll stops when the Hyprland event stream ends"
  (( monitors_changed == 1 )) || fail "a monitor event asks for a monitor check"

  mkfifo "$test_tmp/idle-events"
  exec {events}<>"$test_tmp/idle-events"
  monitors_changed=0
  next_tick=$(( ${EPOCHREALTIME//[!0-9]/} + 100000 ))
  wait_for_tick || fail "the poll returns at its deadline without events"
  (( monitors_changed == 0 )) || fail "a poll without events asks for no monitor check"
  true
)
pass "automatic brightness waits on Hyprland events between polls"

(
  lid_file="$test_tmp/lid-closed"
  session_started="$test_tmp/clamshell-session"
  omarchy-hw-laptop-closed() { [[ $(<"$lid_file") == 1 ]]; }
  hyprctl() { printf '%s\n' '[{"name":"DP-1","make":"Apple Computer Inc","model":"StudioDisplay","disabled":false}]'; }
  open_events() { exec {events}</dev/null; }
  control_session() { printf '%s\n' "$1" >"$session_started"; }
  log_state() { :; }

  printf '1\n' >"$lid_file"
  : >"$session_started"
  find_sensors() { printf 'generic %s\n' "$generic_sensor"; }
  controller_pass && fail "clamshell mode does not start a session"
  [[ ! -s $session_started ]] || fail "clamshell mode does not drive an external display from a covered sensor"

  printf '0\n' >"$lid_file"
  controller_pass || true
  [[ $(<"$session_started") == generic ]] || fail "a built-in sensor starts a session again after the lid opens"

  printf '1\n' >"$lid_file"
  : >"$session_started"
  find_sensors() { printf 'apple %s\n' "$apple_sensor"; }
  controller_pass || true
  [[ $(<"$session_started") == apple ]] || fail "an Apple display sensor keeps working with the lid closed"
)
pass "automatic brightness does not drive an external display from a closed lid"

(
  find_sensors() { return 1; }
  log_state() { :; }
  pause_seconds=1

  open_events() { exec {events}<>"$test_tmp/idle-events"; }
  started=${EPOCHREALTIME//[!0-9]/}
  controller_pass && fail "a paused controller reports no session"
  elapsed=$(( ${EPOCHREALTIME//[!0-9]/} - started ))
  (( elapsed >= pause_seconds * 1000000 )) ||
    fail "a paused controller waits for its deadline" "elapsed: ${elapsed}us"

  open_events() {
    exec {events}<<<$'workspace>>2\nmonitoraddedv2>>1,DP-2,Apple\nnext'
    exec {unread}<&"$events"
  }
  pause_seconds=60
  controller_pass && fail "a paused controller reports no session"
  read -r event <&"$unread" && [[ $event == "next" ]] ||
    fail "a paused controller resumes at the first monitor event"
)
pass "a paused controller waits for a monitor event"

grep -F 'omarchy-brightness-auto.service' "$ROOT/install/user/first-run/enable-user-units.sh" >/dev/null &&
  fail "automatic brightness must remain opt-in"
pass "automatic brightness ships disabled by default"
