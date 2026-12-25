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

read -r kind channel < <(find_sensors "$test_tmp/iio")
[[ $channel == $test_tmp/iio/iio:device1/in_illuminance_raw && $kind == "apple" ]] ||
  fail "Apple ambient sensor is preferred when several sensors exist"
[[ $(read_lux "$channel" 10) == "21" ]] || fail "raw sensor values use their IIO offset and scale"
[[ $(smooth_and_curve 13) == "13 5" ]] || fail "a dim room leaves room to dim further"
[[ $(target_with_offset 5 -5) == "1" ]] || fail "a manual zero cannot make automatic dimming black out the screen"
[[ $(smooth_and_curve 0.1) == "0.1 1" ]] || fail "dark readings clamp the curve floor before computing an offset"
read -r _ bright_target < <(smooth_and_curve 3276800)
[[ $(target_with_offset "$bright_target" -46) == "89" ]] ||
  fail "a manual baseline does not cap bright-light headroom"
[[ $(smooth_and_curve 100 1600) == "200 30" ]] || fail "ambient readings are smoothed in log space"
[[ $(smooth_and_curve 1600 100) == "800 45" ]] || fail "dimming smooths at the same rate as brightening"
[[ $(smooth_and_curve 200.005 200) == "200 30" ]] || fail "smoothing settles on a steady reading"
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
read -r kind channels < <(find_sensors "$test_tmp/iio-pair")
[[ "$kind $channels" == "apple $test_tmp/iio-pair/iio:device1/in_illuminance_input $test_tmp/iio-pair/iio:device2/in_illuminance_input" ]] ||
  fail "every Apple display sensor is used" "$kind $channels"
(
  read -ra channels <<<"$channels"
  last_raws=()
  read_light
  [[ $lux == "236" ]] || fail "Apple displays follow their brightest sensor" "$lux"
)
pass "Apple displays follow their brightest sensor"

simulate() {
  local kind="$1"

  brightness="$2"
  session="$(mktemp -d "$test_tmp/session.XXXXXX")"
  manual_stamp="$session/manual"
  display_reads="$session/display-reads"
  : >"$display_reads"
  set_light "$3"
  ticks="$4"
  tick=0
  awake=true
  writes=()
  intervals=()
  control_session "$kind" DP-1 "${5:-$session/light_input}"
  (( tick > ticks )) || fail "the session runs to its last tick" "ended at $tick"
}
set_light() { printf '%s\n' "$1" >"$session/light_input"; }
set_manually() {
  brightness="$1"
  printf '%s\n' "$tick" >"$manual_stamp"
}
use_simulated_display() {
  select_monitor() { [[ ${2:-} != "awake" || $awake == "true" ]] && printf 'DP-1\n'; }
  read_brightness() {
    printf 'read\n' >>"$display_reads"
    printf '%s\n' "$brightness"
  }
  write_brightness() {
    [[ $awake == "true" ]] || fail "a sleeping display gets no brightness write"
    writes+=("$2")
    brightness="$2"
  }
  wait_for_tick() {
    intervals+=("$1")
    (( ++tick <= ticks )) || return 1
    at_tick "$tick"
  }
  at_tick() { :; }
  log_state() { :; }
}

(
  use_simulated_display
  at_tick() { (( $1 != 2 )) || set_light 3200; }
  simulate generic 30 200 80
  [[ ${writes[*]} == "$(seq -s ' ' 31 60)" ]] || fail "brightness fades in one-point steps" "${writes[*]}"
  [[ ${intervals[2]} == "$(( ramp_ms * 1000 ))" && ${intervals[-1]} == "$(( poll_seconds * 1000000 ))" ]] ||
    fail "only a fade uses the short interval" "${intervals[*]}"

  at_tick() { (( $1 != 2 )) || set_light 220; }
  simulate generic 30 200 40
  (( ${#writes[@]} == 0 )) || fail "a one-point change counts as noise" "${writes[*]}"
  simulate generic 99 200 40
  [[ ${writes[*]} == "100" ]] || fail "a settled display can reach full brightness from 99%" "${writes[*]}"
)
pass "brightness fades with the light and ignores noise"

(
  use_simulated_display
  iio_root="$test_tmp/hotplug"
  mkdir -p "$iio_root"
  add_apple_sensor "$iio_root" 5-2 1 1114 800
  mv "$iio_root/iio:device1" "$test_tmp/unplugged"
  add_apple_sensor "$iio_root" 5-1 0 1114 200
  at_tick() {
    case "$1" in
    2) mv "$test_tmp/unplugged" "$iio_root/iio:device1"; monitors_changed=1 ;;
    40)
      (( brightness == 45 )) || fail "a brighter second display raises brightness" "got $brightness%"
      mv "$iio_root/iio:device1" "$test_tmp/unplugged"
      monitors_changed=1
      ;;
    esac
  }
  simulate apple 30 200 80 "$iio_root/iio:device0/in_illuminance_input"
  (( brightness == 30 )) || fail "disconnecting the brighter display restores brightness" "got $brightness%"
)
pass "Apple sensors follow display changes while the same monitor stays selected"

(
  use_simulated_display
  write_brightness() {
    attempts+=("$2")
    (( ${#attempts[@]} != busy_attempt )) || return 75
    brightness="$2"
  }
  at_tick() { (( $1 != 2 )) || set_light 240; }
  for busy_attempt in 1 2; do
    attempts=()
    simulate generic 30 200 60
    (( brightness == 32 )) || fail "a contended automatic write still reaches its target" "${attempts[*]}"
    (( ${#attempts[@]} == 3 && attempts[busy_attempt - 1] == attempts[busy_attempt] )) ||
      fail "a contended automatic write repeats the same step" "${attempts[*]}"
  done
)
pass "automatic brightness retries a contended write"

(
  use_simulated_display
  for kind in generic apple; do
    at_tick() {
      case "$1" in
      2) set_light 3200 ;;
      8) set_manually 42 ;;
      esac
    }
    simulate "$kind" 30 200 8
    (( brightness == 42 )) || fail "a manual change stops a $kind fade" "got $brightness%"

    for jump in 300 800 3200; do
      at_tick() {
        case "$1" in
        2) set_manually 50 ;;
        4) set_light "$jump" ;;
        60) set_light 200 ;;
        esac
      }
      simulate "$kind" 30 200 120
      (( brightness == 50 )) || fail "a manual level returns with its light ($kind, $jump lux)" "got $brightness%"
    done
  done
)
pass "a manual change becomes the baseline for its light"

(
  use_simulated_display
  for kind in generic apple; do
    for recorded in true false; do
      at_tick() {
        case "$1" in
        1) set_manually 1; awake=false ;;
        2) set_light 900 ;;
        30) awake=true ;;
        40) if [[ $recorded == "true" ]]; then set_manually 50; else brightness=50; fi ;;
        50) set_light 300 ;;
        esac
      }
      simulate "$kind" 62 1200 120
      (( brightness == 38 )) ||
        fail "a display raised from its minimum follows the light again" "$kind, recorded $recorded: $brightness%"
    done
  done
)
pass "a display raised from its minimum follows the light again"

(
  use_simulated_display
  at_tick() { (( $1 != 2 )) || set_light 3200; }
  simulate apple 30 200 80
  fade_ticks=$(printf '%s\n' "${intervals[@]}" | grep -Fxc "$(( ramp_ms * 1000 ))")
  (( $(wc -l <"$display_reads") <= fade_ticks / 10 + 2 )) ||
    fail "an Apple fade reads the display at most once a second" "$(wc -l <"$display_reads") reads in $fade_ticks ticks"
)
pass "an Apple fade skips redundant display reads"

(
  use_simulated_display
  mkfifo "$test_tmp/light"
  samples="$test_tmp/light-samples"
  : >"$samples"
  (
    light=200
    while printf '%s\n' "$light" >"$test_tmp/light"; do
      printf 'read\n' >>"$samples"
      light=800
      sleep 0.02
    done
  ) >/dev/null 2>&1 &
  feeder=$!
  simulate generic 30 200 12 "$test_tmp/light"
  kill "$feeder"
  wait "$feeder" 2>/dev/null || true
  elapsed=0
  for interval in "${intervals[@]:0:12}"; do (( elapsed += interval )); done
  (( $(wc -l <"$samples") <= elapsed / 1000000 + 2 )) ||
    fail "a fade reads the light sensor at most once a second" "$(wc -l <"$samples") reads in ${elapsed}us"
)
pass "a light sensor is read at most once a second"

(
  use_simulated_display
  conversions="$test_tmp/conversions"
  : >"$conversions"
  eval "real_$(declare -f read_lux)"
  read_lux() {
    printf 'read\n' >>"$conversions"
    real_read_lux "$@"
  }
  at_tick() { set_light "200.$(( $1 % 2 ))"; }
  simulate generic 30 200 10
  (( $(wc -l <"$conversions") == 1 )) || fail "steady light converts no further readings"
  [[ $(printf '%s\n' "${intervals[@]}" | sort -u) == "1000000" ]] || fail "steady light polls once a second"
)
pass "steady light needs no conversion or display command"

(
  real_select_monitor=$(declare -f select_monitor)
  use_simulated_display
  eval "$real_select_monitor"
  first_on=true
  second_on=true
  hyprctl() {
    printf '[
      {"name":"DP-1","make":"Apple Computer Inc","model":"StudioDisplay","disabled":false,"dpmsStatus":%s},
      {"name":"DP-3","make":"Apple Computer Inc","model":"StudioDisplay","disabled":false,"dpmsStatus":%s},
      {"name":"BENCH","disabled":false,"dpmsStatus":true}
    ]\n' "$first_on" "$second_on"
  }
  at_tick() {
    case "$1" in
    1) first_on=false; second_on=false; awake=false; set_light 200 ;;
    2) set_light 2200 ;;
    8) first_on=true ;;
    9) second_on=true; awake=true ;;
    esac
  }
  simulate apple 1 1 70
  (( brightness == 56 )) || fail "wake applies the latest target without another light change" "got $brightness%"
)
pass "automatic brightness waits for both Apple displays to wake"

indexed_sensor="$test_tmp/iio-indexed/iio:device0"
mkdir -p "$indexed_sensor"
printf '10\n' >"$indexed_sensor/in_illuminance0_raw"
printf '0.5\n' >"$indexed_sensor/in_illuminance0_offset"
printf '2\n' >"$indexed_sensor/in_illuminance_scale"
read -r kind channel < <(find_sensors "$test_tmp/iio-indexed") || true
[[ $channel == $indexed_sensor/in_illuminance0_raw && $kind == "generic" ]] ||
  fail "indexed IIO illuminance channels are discovered"
[[ $(read_lux "$channel" 10) == "21" ]] ||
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
elif (( $# == 5 )) && [[ $1 == "--no-osd" && $2 == "--nonblocking" && $3 == "--monitor" ]]; then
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
BRIGHTNESS_WRITES="$brightness_writes" PATH="$mock_bin:$PATH" write_brightness eDP-1 31
[[ $(<"$brightness_writes") == "--no-osd --nonblocking --monitor eDP-1 31%" ]] ||
  fail "an automatic write shows no OSD and is not a manual change" "$(<"$brightness_writes")"
pass "an automatic write shows no OSD and is not a manual change"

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
    PATH="$mock_bin:$PATH" control_session generic eDP-1 "$session_sensor/in_illuminance_input" 2>/dev/null; then
    fail "automatic brightness detects display loss under steady light"
  fi
)
[[ ! -s $brightness_writes ]] || fail "display loss does not write a stale brightness target"
pass "automatic brightness remaps after display loss under steady light"

(
  exec {events}<<<$'workspace>>2\nmonitoraddedv2>>1,DP-2,Apple'
  monitors_changed=0
  last_tick=${EPOCHREALTIME//[!0-9]/}
  wait_for_tick 60000000 && fail "the poll stops when the Hyprland event stream ends"
  (( monitors_changed == 1 )) || fail "a monitor event asks for a monitor check"

  mkfifo "$test_tmp/idle-events"
  exec {events}<>"$test_tmp/idle-events"
  monitors_changed=0
  wait_for_tick 100000 || fail "the poll returns at its deadline without events"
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
  find_sensors() { printf 'generic light\n'; }
  controller_pass && fail "clamshell mode does not start a session"
  [[ ! -s $session_started ]] || fail "clamshell mode does not drive an external display from a covered sensor"

  printf '0\n' >"$lid_file"
  controller_pass || true
  [[ $(<"$session_started") == generic ]] || fail "a built-in sensor starts a session again after the lid opens"

  printf '1\n' >"$lid_file"
  : >"$session_started"
  find_sensors() { printf 'apple light\n'; }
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
