#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
stub_bin="$test_tmp/bin"
home_dir="$test_tmp/home"
runtime_dir="$test_tmp/runtime"
iio_dir="$test_tmp/iio"
input_dir="$test_tmp/input"
monitors_json="$test_tmp/monitors.json"
eval_log="$test_tmp/eval.log"
rotate_log="$test_tmp/rotate.log"
sensor_script="$test_tmp/sensor"
socket_script="$test_tmp/socket"
orientation_file="$test_tmp/orientation"
tilt_file="$test_tmp/tilt"
pids="$test_tmp/pids"
lock="$home_dir/.local/state/omarchy/toggles/autorotate-off"
daemon_pid=""

mkdir -p "$stub_bin" "$home_dir" "$runtime_dir" "$iio_dir" "$input_dir"

stop_daemon() {
  if [[ -n $daemon_pid ]]; then
    kill "$daemon_pid" 2>/dev/null || true
    wait "$daemon_pid" 2>/dev/null || true
  fi
  daemon_pid=""
}

cleanup() {
  stop_daemon
  if [[ -f $pids ]]; then
    while read -r pid; do kill "$pid" 2>/dev/null || true; done <"$pids"
  fi
  rm -rf "$test_tmp"
}
trap cleanup EXIT

# --- Stubs ---

cat >"$stub_bin/hyprctl" <<SH
#!/bin/bash
case "\$1" in
  monitors) cat "$monitors_json" ;;
  devices) cat "$test_tmp/devices.json" ;;
  eval) printf '%s\n' "\$2" >>"$eval_log" ;;
  *) exit 1 ;;
esac
SH

# Stands in for the real command, and turns the panel the way it would so what
# hyprctl reports next is the turned panel.
cat >"$stub_bin/omarchy-hyprland-monitor-rotate" <<SH
#!/bin/bash
printf '%s\n' "\$*" >>"$rotate_log"
jq --argjson transform "\$(( \$3 / 90 ))" 'map(if .name == "eDP-1" then .transform = \$transform else . end)' "$monitors_json" >"$monitors_json.new"
mv "$monitors_json.new" "$monitors_json"
SH

cat >"$stub_bin/monitor-sensor" <<SH
#!/bin/bash
echo \$\$ >>"$pids"
source "$sensor_script"
exec sleep 30
SH

cat >"$stub_bin/socat" <<SH
#!/bin/bash
echo \$\$ >>"$pids"
source "$socket_script"
exec sleep 30
SH

cat >"$stub_bin/busctl" <<SH
#!/bin/bash
case "\${!#}" in
  AccelerometerOrientation) printf 's "%s"\n' "\$(<"$orientation_file")" ;;
  AccelerometerTilt) printf 's "%s"\n' "\$(<"$tilt_file")" ;;
esac
SH

chmod +x "$stub_bin"/*

# --- Fixtures ---

# A detachable docked beside a 1440p screen, its panel placed and clocked by the
# display panel.
panel() {
  cat >"$monitors_json" <<JSON
[
  {"name":"DP-1","width":2560,"height":1440,"refreshRate":144.0,"x":0,"y":0,"scale":1,"transform":0,"mirrorOf":"none"},
  {"name":"eDP-1","width":2880,"height":1800,"refreshRate":120.0,"x":0,"y":1440,"scale":1.6,"transform":${1:-0},"mirrorOf":"${2:-none}"}
]
JSON
}

input_device() {
  mkdir -p "$input_dir/$1/id"
  printf '%s\n' "$2" >"$input_dir/$1/id/bustype"
  printf '%s\n' "$3" >"$input_dir/$1/name"
}

# The built-in digitizer on I2C, and a drawing tablet on USB.
input_device input5 0018 "Wacom HID 525C Finger"
input_device input6 0018 "Wacom HID 525C Pen"
input_device input7 0018 "ELAN9008:00, 04F3 Pen"
input_device input9 0003 "Wacom Intuos Pro M Pen"
cat >"$test_tmp/devices.json" <<'JSON'
{"touch":[{"name":"wacom-hid-525c-finger"}],"tablets":[{"name":"wacom-hid-525c-pen"},{"name":"elan9008:00--04f3-pen-1"},{"name":"wacom-intuos-pro-m-pen"},{"type":"tabletTool"}]}
JSON

accelerometer() {
  rm -rf "${iio_dir:?}"/*
  mkdir -p "$iio_dir/iio:device0"
  touch "$iio_dir/iio:device0/in_accel_x_raw"
  [[ -z ${1:-} ]] || printf '%s\n' "$1" >"$iio_dir/iio:device0/label"
}

# With AUTOROTATE_EXEC set the command takes the place of the calling subshell,
# so a daemon started in the background is the process that gets stopped.
autorotate() {
  ${AUTOROTATE_EXEC:+exec} env \
    HOME="$home_dir" \
    XDG_RUNTIME_DIR="$runtime_dir" \
    HYPRLAND_INSTANCE_SIGNATURE=test \
    PATH="$stub_bin:$ROOT/bin:$PATH" \
    OMARCHY_IIO_DEVICES="$iio_dir" \
    OMARCHY_SYS_INPUT="$input_dir" \
    OMARCHY_AUTOROTATE_SETTLE_SECONDS=0.4 \
    "$@"
}

# Run the daemon against a scripted sensor and socket: until the condition after
# the first argument holds, however long a busy machine takes to get there, and
# then for that many seconds more, in which anything it shouldn't do would show.
run_daemon() {
  local linger="$1" tries
  shift

  rm -f "$eval_log" "$rotate_log"
  AUTOROTATE_EXEC=1 autorotate "$ROOT/bin/omarchy-hyprland-monitor-autorotate" >/dev/null 2>&1 &
  daemon_pid=$!
  if (( $# > 0 )); then
    for (( tries = 0; tries < 200; tries++ )); do
      "$@" && break
      sleep 0.1
    done
  fi
  sleep "$linger"
  stop_daemon
}

rotated() {
  [[ -s $rotate_log ]]
}

# The eval log has at least this many lines matching the pattern.
evaled() {
  [[ -e $eval_log ]] && (( $(grep -c -- "$2" "$eval_log") >= $1 ))
}

readers_started() {
  (( $(wc -l <"$pids") >= 2 ))
}

rotations() {
  tr '\n' ';' <"$rotate_log" 2>/dev/null || true
}

quiet_socket() {
  : >"$socket_script"
}

accelerometer
quiet_socket
echo normal >"$orientation_file"
echo tilted-down >"$tilt_file"

# --- Which machines this is for ---

autorotate "$ROOT/bin/omarchy-hw-accelerometer" || fail "an accelerometer in the screen is found"
pass "an accelerometer in the screen is found"

accelerometer accel-display
autorotate "$ROOT/bin/omarchy-hw-accelerometer" || fail "an accelerometer labelled for the display is found"
pass "an accelerometer labelled for the display is found"

accelerometer accel-base
! autorotate "$ROOT/bin/omarchy-hw-accelerometer" || fail "an accelerometer in the keyboard base is not one to rotate by"
pass "an accelerometer in the keyboard base is not one to rotate by"

rm -rf "${iio_dir:?}"/*
! autorotate "$ROOT/bin/omarchy-hw-accelerometer" || fail "no accelerometer, no rotation"
pass "no accelerometer, no rotation"

echo 'echo "=== Has accelerometer (orientation: left-up, tilt: vertical)"' >"$sensor_script"
panel
run_daemon 1
[[ ! -e $rotate_log && ! -e $eval_log ]] || fail "the daemon does nothing without an accelerometer" "$(rotations)"
pass "the daemon does nothing without an accelerometer"

accelerometer

# The ISO builds its offline mirror from the package lists, so a package a
# hardware script installs has to be in one of them.
for pkg in $(sed -nE 's/^.*omarchy-pkg-add[[:space:]]+//p' "$ROOT/install/hardware/accelerometer.sh"); do
  grep -qx -- "$pkg" "$ROOT/install/omarchy-base.packages" "$ROOT/install/omarchy-other.packages" ||
    fail "$pkg is in the ISO package lists"
done
pass "the accelerometer packages are in the ISO package lists"

# --- Following the device ---

# monitor-sensor reports the starting orientation at every session start.
echo 'echo "=== Has accelerometer (orientation: normal, tilt: tilted-down)"' >"$sensor_script"
panel
run_daemon 1.5 evaled 1 "transform = 0"
[[ ! -e $rotate_log ]] || fail "a panel that is already upright is left alone" "$(rotations)"
pass "a panel that is already upright is left alone"

touch_rule=$(cat "$eval_log" 2>/dev/null || true)
[[ $touch_rule == *'name = "wacom-hid-525c-finger", output = "eDP-1", transform = 0'* &&
  $touch_rule == *'name = "wacom-hid-525c-pen", output = "eDP-1", transform = 0'* ]] ||
  fail "the built-in touchscreen and pen are tied to the panel" "$touch_rule"
pass "the built-in touchscreen and pen are tied to the panel"

[[ $touch_rule == *'name = "elan9008:00--04f3-pen-1"'* ]] ||
  fail "a name Hyprland rewrote and numbered is still recognized" "$touch_rule"
pass "a name Hyprland rewrote and numbered is still recognized"

[[ $touch_rule != *intuos* ]] || fail "a drawing tablet on USB is left alone" "$touch_rule"
pass "a drawing tablet on USB is left alone"

cat >"$sensor_script" <<'SH'
echo "=== Has accelerometer (orientation: normal, tilt: tilted-down)"
sleep 0.6
echo "    Accelerometer orientation changed: left-up"
SH
panel
run_daemon 0.2 evaled 1 "transform = 1"
[[ $(rotations) == "--monitor eDP-1 90;" ]] || fail "turning the device turns the panel" "$(rotations)"
pass "turning the device turns the panel"

[[ $(tail -n 1 "$eval_log") == *'name = "wacom-hid-525c-finger", output = "eDP-1", transform = 1'* ]] ||
  fail "touch turns with the panel" "$(cat "$eval_log")"
pass "touch turns with the panel"

# Docked, the real omarchy-hyprland-monitor-rotate turns the panel where it
# stands, at the mode and scale it runs at.
mv "$stub_bin/omarchy-hyprland-monitor-rotate" "$test_tmp/rotate-stub"
panel
run_daemon 0.2 evaled 1 hl.monitor
mv "$test_tmp/rotate-stub" "$stub_bin/omarchy-hyprland-monitor-rotate"
turn=$(grep 'hl.monitor' "$eval_log" 2>/dev/null || true)
[[ $turn == *'output = "eDP-1", mode = "2880x1800@120'*'", position = "0x1440", scale = 1.6, transform = 1 })'* ]] ||
  fail "a docked panel turns in place at its own mode and scale" "$turn"
pass "a docked panel turns in place at its own mode and scale"

# Folding a 360-degree hinge over reads as bottom-up on the way to where it
# ends up.
cat >"$sensor_script" <<'SH'
echo "=== Has accelerometer (orientation: normal, tilt: tilted-down)"
sleep 0.6
printf '    Accelerometer orientation changed: %s\n' bottom-up right-up
SH
panel
run_daemon 1 rotated
[[ $(rotations) == "--monitor eDP-1 270;" ]] || fail "an orientation passed through on the way is skipped" "$(rotations)"
pass "an orientation passed through on the way is skipped"

cat >"$sensor_script" <<'SH'
echo "=== Has accelerometer (orientation: normal, tilt: tilted-down)"
sleep 0.6
echo "    Tilt changed: face-up"
echo "    Accelerometer orientation changed: bottom-up"
SH
panel
run_daemon 2
[[ ! -e $rotate_log ]] || fail "a device lying flat doesn't turn the panel" "$(rotations)"
pass "a device lying flat doesn't turn the panel"

cat >>"$sensor_script" <<'SH'
sleep 0.6
echo "    Tilt changed: tilted-up"
SH
panel
run_daemon 0.2 rotated
[[ $(rotations) == "--monitor eDP-1 180;" ]] || fail "picked up again, the panel turns to how it is held" "$(rotations)"
pass "picked up again, the panel turns to how it is held"

echo 'echo "=== Has accelerometer (orientation: left-up, tilt: vertical)"' >"$sensor_script"
panel 4
run_daemon 1.5
[[ ! -e $rotate_log && ! -e $eval_log ]] || fail "a panel mirrored in monitors.lua is left alone" "$(rotations)"
pass "a panel mirrored in monitors.lua is left alone"

panel 0 DP-1
run_daemon 1.5
[[ ! -e $rotate_log && ! -e $eval_log ]] || fail "a panel mirroring another screen is left alone" "$(rotations)"
pass "a panel mirroring another screen is left alone"

# A saved rotation is on the panel before the sensor has said anything.
: >"$sensor_script"
panel 1
run_daemon 0.5 evaled 1 "transform = 1"
[[ ! -e $rotate_log && $(cat "$eval_log" 2>/dev/null) == *'name = "wacom-hid-525c-finger", output = "eDP-1", transform = 1'* ]] ||
  fail "a session that starts turned has touch turned with it" "$(cat "$eval_log" 2>/dev/null)"
pass "a session that starts turned has touch turned with it"

# --- Reloads and the panel coming back ---

# A reload drops what was set with hyprctl eval, the touch transform included;
# the rotation itself is saved by omarchy-hyprland-monitor-rotate.
: >"$sensor_script"
echo 'echo "configreloaded>>"' >"$socket_script"
echo left-up >"$orientation_file"
panel 1
run_daemon 0.2 evaled 2 "transform = 1"
[[ ! -e $rotate_log ]] || fail "a reload doesn't turn a panel that kept its rotation" "$(rotations)"
evaled 2 'name = "wacom-hid-525c-finger", output = "eDP-1", transform = 1' ||
  fail "a reload puts the touch transform back" "$(cat "$eval_log" 2>/dev/null)"
pass "a reload puts the touch transform back"

# With omarchy_monitor_panel_settings off nothing restores the rotation.
panel 0
run_daemon 0.2 rotated
[[ $(rotations) == "--monitor eDP-1 90;" ]] || fail "a reload that dropped the rotation gets it back" "$(rotations)"
pass "a reload that dropped the rotation gets it back"

# Lying flat, the orientation still on the bus is only how it last tipped.
echo face-up >"$tilt_file"
panel 0
run_daemon 1 evaled 2 "transform = 0"
[[ ! -e $rotate_log ]] || fail "a reload while the device lies flat doesn't turn the panel" "$(rotations)"
pass "a reload while the device lies flat doesn't turn the panel"
echo tilted-down >"$tilt_file"

echo 'echo "monitoraddedv2>>1,eDP-1,Chimei Innolux Corporation 0x1249"' >"$socket_script"
panel 0
run_daemon 0.2 rotated
[[ $(rotations) == "--monitor eDP-1 90;" ]] || fail "the panel coming back on catches up with the device" "$(rotations)"
pass "the panel coming back on catches up with the device"

echo 'echo "monitoraddedv2>>2,DP-1,Dell Inc. DELL U2515H"' >"$socket_script"
panel 0
run_daemon 1.5 evaled 1 "transform = 0"
[[ ! -e $rotate_log && $(wc -l <"$eval_log") == 1 ]] || fail "another monitor arriving is none of its business" "$(rotations) $(cat "$eval_log")"
pass "another monitor arriving is none of its business"

# --- The lock ---

mkdir -p "$(dirname "$lock")"
touch "$lock"

quiet_socket
cat >"$sensor_script" <<'SH'
echo "=== Has accelerometer (orientation: left-up, tilt: vertical)"
sleep 0.6
echo "    Accelerometer orientation changed: normal"
SH
panel 1
run_daemon 2
[[ ! -e $rotate_log ]] || fail "a locked panel stays where it is" "$(rotations)"
pass "a locked panel stays where it is"

: >"$sensor_script"
echo 'echo "configreloaded>>"' >"$socket_script"
echo normal >"$orientation_file"
panel 1
run_daemon 0.2 evaled 2 "transform = 1"
[[ ! -e $rotate_log ]] || fail "a reload leaves a locked panel where the lock left it" "$(rotations)"
evaled 2 'name = "wacom-hid-525c-finger", output = "eDP-1", transform = 1' ||
  fail "touch stays with a locked panel over a reload" "$(cat "$eval_log" 2>/dev/null)"
pass "a reload leaves a locked panel where the lock left it"

# The display panel turns it with omarchy-hyprland-monitor-rotate, and nothing
# tells the daemon.
rm -f "$eval_log"
panel 0
autorotate "$ROOT/bin/omarchy-hyprland-monitor-rotate" --monitor eDP-1 90
evaled 1 'name = "wacom-hid-525c-finger", output = "eDP-1", transform = 1' ||
  fail "touch turns with a panel turned by hand" "$(cat "$eval_log" 2>/dev/null)"
pass "touch turns with a panel turned by hand"

rm -f "$eval_log"
autorotate "$ROOT/bin/omarchy-hyprland-monitor-rotate" --monitor DP-1 90
! evaled 1 hl.device || fail "turning another monitor leaves touch alone" "$(cat "$eval_log")"
pass "turning another monitor leaves touch alone"

# A touchscreen needs this whether or not anything can turn the panel by itself.
rm -f "$eval_log"
rm -rf "${iio_dir:?}"/*
autorotate "$ROOT/bin/omarchy-hyprland-monitor-rotate" --monitor eDP-1 90
evaled 1 'name = "wacom-hid-525c-finger", output = "eDP-1", transform = 1' ||
  fail "touch turns by hand without an accelerometer" "$(cat "$eval_log" 2>/dev/null)"
pass "touch turns by hand without an accelerometer"
accelerometer

rm -f "$lock"
rm -f "$rotate_log" "$eval_log"
echo right-up >"$orientation_file"
panel 1
autorotate "$ROOT/bin/omarchy-hyprland-monitor-autorotate" apply
[[ $(rotations) == "--monitor eDP-1 270;" ]] || fail "unlocking catches up with the device" "$(rotations)"
pass "unlocking catches up with the device"

# --- Leaving nothing behind ---

echo 'echo "=== Has accelerometer (orientation: normal, tilt: tilted-down)"' >"$sensor_script"
quiet_socket
: >"$pids"
panel
run_daemon 0.2 readers_started
for (( tries = 0; tries < 50; tries++ )); do
  left=""
  while read -r pid; do
    kill -0 "$pid" 2>/dev/null && left+="$pid "
  done <"$pids"
  [[ -n $left ]] || break
  sleep 0.1
done
[[ -s $pids && -z $left ]] || fail "stopping the daemon stops monitor-sensor and socat" "$left"
pass "stopping the daemon stops monitor-sensor and socat"
