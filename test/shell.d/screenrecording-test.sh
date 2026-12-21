#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

stub_bin="$tmp_dir/bin"
mkdir -p "$stub_bin"

cat >"$stub_bin/v4l2-ctl" <<'SH'
#!/bin/bash

[[ -n ${OMARCHY_TEST_V4L2_LOG:-} ]] && printf '%s\n' "$*" >>"$OMARCHY_TEST_V4L2_LOG"
[[ ${OMARCHY_TEST_NO_WEBCAM:-false} == "true" ]] && exit 0

case "$1" in
--list-devices)
  printf '%s\n' "ipu6 (PCI:0000:00:05.0):"
  printf '\t%s\n' "/dev/video0"
  printf '\t%s\n' "/dev/video1"

  # A Snapdragon's camera subsystem: raw I/O MC capture nodes of a media
  # pipeline, listed ahead of the cameras apps can open.
  printf '\n%s\n' "Qualcomm Camera Subsystem (platform:acb7000.isp):"
  printf '\t%s\n' "/dev/video20"
  printf '\t%s\n' "/dev/video21"

  if [[ ${OMARCHY_TEST_RAW_WEBCAM:-false} != "true" ]]; then
    printf '\n%s\n' "Built-in Webcam: Integrated Camera"
    printf '\t%s\n' "/dev/video42"
    printf '\t%s\n' "/dev/video43"
    printf '\n%s\n' "USB Capture Card: External Camera"
    printf '\t%s\n' "/dev/video2"
  fi

  if [[ ${OMARCHY_TEST_DUAL_NODE_WEBCAM:-false} == "true" ]]; then
    printf '\n%s\n' "Dual Node Camera: ISP Wrapper"
    printf '\t%s\n' "/dev/video7"
    printf '\t%s\n' "/dev/video8"
    printf '\n%s\n' "Metadata Only: Sensor"
    printf '\t%s\n' "/dev/video9"
  fi
  ;;
--device)
  case "$2" in
  /dev/video0) device_capability="Video Output" ;;
  /dev/video1) device_capability="Metadata Capture" ;;
  /dev/video7 | /dev/video9) device_capability="Video Output" ;;
  /dev/video20 | /dev/video21) device_capability="Video Capture Multiplanar" ;;
  *) device_capability="Video Capture" ;;
  esac

  printf '%s\n' \
    "Driver Info:" \
    $'\tCapabilities     : 0x84a00001' \
    $'\t\tVideo Capture' \
    $'\tDevice Caps      : 0x04200001' \
    $'\t\t'"$device_capability"

  case "$2" in
  /dev/video20 | /dev/video21) printf '%s\n' $'\t\tI/O MC' ;;
  esac
  ;;
esac
SH

cat >"$stub_bin/omarchy-menu-select" <<'SH'
#!/bin/bash

printf '%s\n' "$@" >"$OMARCHY_TEST_MENU_ARGS"
printf '%s\n' "$3"
SH

cat >"$stub_bin/omarchy-capture-screenrecording" <<'SH'
#!/bin/bash

printf '%s\n' "$@" >"$OMARCHY_TEST_RECORDER_ARGS"
SH

cat >"$stub_bin/omarchy-notification-send" <<'SH'
#!/bin/bash

printf '%s\n' "$@" >"$OMARCHY_TEST_NOTIFICATION_ARGS"
SH

chmod +x "$stub_bin"/*

export PATH="$stub_bin:$ROOT/bin:$PATH"
# The resize helper anchors to a region file here, so keep it out of the real one
export XDG_RUNTIME_DIR="$tmp_dir"
export OMARCHY_TEST_MENU_ARGS="$tmp_dir/menu-args"
export OMARCHY_TEST_RECORDER_ARGS="$tmp_dir/recorder-args"
export OMARCHY_TEST_NOTIFICATION_ARGS="$tmp_dir/notification-args"

mapfile -t capture_devices < <(omarchy-capture-webcam-list)
expected_capture_devices=(
  "/dev/video42  Built-in Webcam: Integrated Camera"
  "/dev/video2  USB Capture Card: External Camera"
)

if [[ ${capture_devices[*]} != "${expected_capture_devices[*]}" ]]; then
  fail "webcam detection filters output-only devices and collapses each capture group" \
    "expected: ${expected_capture_devices[*]}\nactual:   ${capture_devices[*]}"
fi
pass "webcam detection filters output-only devices and collapses each capture group"

dual_node=$(OMARCHY_TEST_DUAL_NODE_WEBCAM=true omarchy-capture-webcam-list) ||
  fail "webcam listing exits zero when the trailing device is filtered"
pass "webcam listing exits zero when the trailing device is filtered"

expected_dual_node="/dev/video42  Built-in Webcam: Integrated Camera
/dev/video2  USB Capture Card: External Camera
/dev/video8  Dual Node Camera: ISP Wrapper"
[[ $dual_node == "$expected_dual_node" ]] ||
  fail "webcam detection falls through to a later capture-capable node in a group" "$dual_node"
pass "webcam detection falls through to a later capture-capable node in a group"

# A video node udev recorded nothing for sends the guard to v4l2-ctl, which is
# what the stubbed answers below exercise.
fallback_v4l="$tmp_dir/v4l-fallback"
mkdir -p "$fallback_v4l/video0" "$tmp_dir/udev-empty"
echo 81:0 >"$fallback_v4l/video0/dev"
export OMARCHY_V4L_CLASS_PATH="$fallback_v4l"
export OMARCHY_UDEV_DATA_PATH="$tmp_dir/udev-empty"

if "$ROOT/bin/omarchy-hw-webcam"; then
  pass "webcam hardware detection succeeds when a capture device is available"
else
  fail "webcam hardware detection succeeds when a capture device is available"
fi

if OMARCHY_TEST_RAW_WEBCAM=true "$ROOT/bin/omarchy-hw-webcam"; then
  fail "webcam hardware detection rejects output-only video devices"
else
  pass "webcam hardware detection rejects output-only video devices"
fi

if OMARCHY_TEST_NO_WEBCAM=true "$ROOT/bin/omarchy-hw-webcam"; then
  fail "webcam hardware detection fails when no video device is available"
else
  pass "webcam hardware detection fails when no video device is available"
fi

# udev records :capture: for a Snapdragon camera subsystem's raw nodes, but they
# are no camera for an app: with nothing else listed they must not answer yes.
raw_v4l="$tmp_dir/v4l-camss"
raw_udev="$tmp_dir/udev-camss"
raw_dev="$tmp_dir/dev-camss"
mkdir -p "$raw_v4l/video20/device" "$raw_udev" "$raw_dev"
echo 81:20 >"$raw_v4l/video20/dev"
ln -s "../../../../bus/platform/drivers/qcom-camss" "$raw_v4l/video20/device/driver"
touch "$raw_dev/video20"
printf '%s\n' "E:ID_V4L_CAPABILITIES=:capture:" >"$raw_udev/c81:20"

if OMARCHY_TEST_NO_WEBCAM=true OMARCHY_V4L_CLASS_PATH="$raw_v4l" OMARCHY_UDEV_DATA_PATH="$raw_udev" OMARCHY_DEV_PATH="$raw_dev" "$ROOT/bin/omarchy-hw-webcam"; then
  fail "webcam hardware detection ignores a camera subsystem's raw capture nodes"
else
  pass "webcam hardware detection ignores a camera subsystem's raw capture nodes"
fi

rm "$raw_v4l/video20/device/driver"
ln -s "../../../../bus/usb/drivers/uvcvideo" "$raw_v4l/video20/device/driver"
if OMARCHY_TEST_NO_WEBCAM=true OMARCHY_V4L_CLASS_PATH="$raw_v4l" OMARCHY_UDEV_DATA_PATH="$raw_udev" OMARCHY_DEV_PATH="$raw_dev" "$ROOT/bin/omarchy-hw-webcam"; then
  pass "webcam hardware detection still takes a recorded capture node of another driver"
else
  fail "webcam hardware detection still takes a recorded capture node of another driver"
fi

# With udev's record available the guard answers from it and opens no device.
udev_v4l="$tmp_dir/v4l-udev"
udev_data="$tmp_dir/udev-data"
udev_dev="$tmp_dir/dev"
mkdir -p "$udev_v4l/video0/device" "$udev_v4l/video1/device" "$udev_data" "$udev_dev"
touch "$udev_dev/video0" "$udev_dev/video1"
export OMARCHY_DEV_PATH="$udev_dev"
echo 81:0 >"$udev_v4l/video0/dev"
echo 81:1 >"$udev_v4l/video1/dev"
printf '%s\n' 'E:ID_V4L_VERSION=2' 'E:ID_V4L_CAPABILITIES=:' >"$udev_data/c81:0"
printf '%s\n' 'E:ID_V4L_CAPABILITIES=:capture:' >"$udev_data/c81:1"
v4l2_log="$tmp_dir/v4l2-log"

OMARCHY_TEST_V4L2_LOG="$v4l2_log" OMARCHY_V4L_CLASS_PATH="$udev_v4l" OMARCHY_UDEV_DATA_PATH="$udev_data" \
  "$ROOT/bin/omarchy-hw-webcam" ||
  fail "webcam hardware detection reads a capture node from udev"
[[ ! -s $v4l2_log ]] ||
  fail "webcam hardware detection opens no video device when udev answers" "$(cat "$v4l2_log")"
pass "webcam hardware detection reads udev's record without opening a device"

# A node udev has no record for, sorted before a recorded capture node, must not
# send the guard to the devices: the recorded answer is enough.
mixed_v4l="$tmp_dir/v4l-mixed"
mixed_data="$tmp_dir/udev-mixed"
mkdir -p "$mixed_v4l/video0/device" "$mixed_v4l/video1/device" "$mixed_data"
echo 81:0 >"$mixed_v4l/video0/dev"
echo 81:1 >"$mixed_v4l/video1/dev"
printf '%s\n' 'E:ID_V4L_CAPABILITIES=:capture:' >"$mixed_data/c81:1"
OMARCHY_TEST_V4L2_LOG="$v4l2_log" OMARCHY_V4L_CLASS_PATH="$mixed_v4l" OMARCHY_UDEV_DATA_PATH="$mixed_data" \
  "$ROOT/bin/omarchy-hw-webcam" ||
  fail "webcam hardware detection finds a recorded capture node after an unrecorded one"
[[ ! -s $v4l2_log ]] ||
  fail "webcam hardware detection opens no device when a later node's record answers" "$(cat "$v4l2_log")"
pass "webcam hardware detection answers from a later node's record before asking any device"

# A recorded capture node this user cannot open is not one the picker would list.
rm "$udev_dev/video1"
if OMARCHY_TEST_RAW_WEBCAM=true OMARCHY_TEST_V4L2_LOG="$v4l2_log" OMARCHY_V4L_CLASS_PATH="$udev_v4l" OMARCHY_UDEV_DATA_PATH="$udev_data" \
  "$ROOT/bin/omarchy-hw-webcam"; then
  fail "webcam hardware detection rejects a recorded capture node the user cannot open"
fi
[[ -s $v4l2_log ]] ||
  fail "webcam hardware detection asks the devices when the recorded capture node cannot be opened"
pass "webcam hardware detection rejects a recorded capture node the user cannot open"
: >"$v4l2_log"
touch "$udev_dev/video1"

# v4l2loopback with exclusive_caps=1 switches between output and capture with its
# producer, after udev recorded either, so neither record is taken as the answer.
printf '%s\n' 'E:ID_V4L_CAPABILITIES=:video_output:' >"$udev_data/c81:1"
OMARCHY_TEST_V4L2_LOG="$v4l2_log" OMARCHY_V4L_CLASS_PATH="$udev_v4l" OMARCHY_UDEV_DATA_PATH="$udev_data" \
  "$ROOT/bin/omarchy-hw-webcam" ||
  fail "webcam hardware detection asks a node udev recorded as output-only, which can capture by now"
[[ -s $v4l2_log ]] ||
  fail "webcam hardware detection asks the devices when udev records no capture node"
pass "webcam hardware detection asks a node udev recorded as output-only, which can capture by now"
: >"$v4l2_log"

if OMARCHY_TEST_RAW_WEBCAM=true OMARCHY_TEST_V4L2_LOG="$v4l2_log" OMARCHY_V4L_CLASS_PATH="$udev_v4l" OMARCHY_UDEV_DATA_PATH="$udev_data" \
  "$ROOT/bin/omarchy-hw-webcam"; then
  fail "webcam hardware detection rejects nodes that are output-only both in udev and live"
fi
pass "webcam hardware detection rejects nodes that are output-only both in udev and live"
: >"$v4l2_log"

virtual_v4l="$tmp_dir/v4l-virtual"
mkdir -p "$virtual_v4l/video0"
echo 81:1 >"$virtual_v4l/video0/dev"
printf '%s\n' 'E:ID_V4L_CAPABILITIES=:capture:' >"$udev_data/c81:1"
if OMARCHY_TEST_RAW_WEBCAM=true OMARCHY_TEST_V4L2_LOG="$v4l2_log" OMARCHY_V4L_CLASS_PATH="$virtual_v4l" OMARCHY_UDEV_DATA_PATH="$udev_data" \
  "$ROOT/bin/omarchy-hw-webcam"; then
  fail "webcam hardware detection asks a virtual camera udev recorded as capture, which may have stopped"
fi
[[ -s $v4l2_log ]] ||
  fail "webcam hardware detection asks the devices for a node with no parent device"
pass "webcam hardware detection asks a virtual camera udev recorded as capture, which may have stopped"
: >"$v4l2_log"

if OMARCHY_TEST_V4L2_LOG="$v4l2_log" OMARCHY_V4L_CLASS_PATH="$tmp_dir/no-v4l" "$ROOT/bin/omarchy-hw-webcam"; then
  fail "webcam hardware detection fails without any video node"
fi
[[ ! -s $v4l2_log ]] ||
  fail "webcam hardware detection runs nothing without any video node" "$(cat "$v4l2_log")"
pass "webcam hardware detection fails without any video node"

if OMARCHY_TEST_RAW_WEBCAM=true "$ROOT/bin/omarchy-capture-screenrecording-with-webcam"; then
  fail "screenrecording webcam picker rejects output-only video devices"
fi
grep -Fx 'No webcam devices found' "$OMARCHY_TEST_NOTIFICATION_ARGS" >/dev/null || \
  fail "screenrecording webcam picker reports no capture-capable device"
pass "screenrecording webcam picker rejects output-only video devices"

"$ROOT/bin/omarchy-capture-screenrecording-with-webcam"

expected_menu_args="$tmp_dir/expected-menu-args"
printf '%s\n' \
  "Select Webcam" \
  "/dev/video42  Built-in Webcam: Integrated Camera" \
  "/dev/video2  USB Capture Card: External Camera" \
  "--" \
  "--width" \
  "520" \
  "--maxheight" \
  "520" >"$expected_menu_args"

if ! cmp -s "$OMARCHY_TEST_MENU_ARGS" "$expected_menu_args"; then
  fail "screenrecording webcam picker passes each webcam as a menu option" "$(diff -u "$expected_menu_args" "$OMARCHY_TEST_MENU_ARGS")"
fi
pass "screenrecording webcam picker passes each webcam as a menu option"

expected_recorder_args="$tmp_dir/expected-recorder-args"
printf '%s\n' \
  "--with-desktop-audio" \
  "--with-microphone-audio" \
  "--with-webcam" \
  "--webcam-device=/dev/video2" >"$expected_recorder_args"

if ! cmp -s "$OMARCHY_TEST_RECORDER_ARGS" "$expected_recorder_args"; then
  fail "screenrecording webcam picker starts recording with selected device" "$(diff -u "$expected_recorder_args" "$OMARCHY_TEST_RECORDER_ARGS")"
fi
pass "screenrecording webcam picker starts recording with selected device"

cat >"$stub_bin/hyprctl" <<'SH'
#!/bin/bash

case $1 in
clients)
  printf '[{"address":"0xabc","title":"%s","size":[%s,%s],"monitor":2}]\n' \
    "${OMARCHY_TEST_CLIENT_TITLE:-WebcamOverlay}" \
    "${OMARCHY_TEST_CLIENT_WIDTH:-178}" \
    "${OMARCHY_TEST_CLIENT_HEIGHT:-200}"
  ;;
monitors)
  printf '[{"id":2,"x":1280,"y":-100,"width":%s,"height":%s,"scale":%s}]\n' \
    "${OMARCHY_TEST_MONITOR_WIDTH:-2560}" \
    "${OMARCHY_TEST_MONITOR_HEIGHT:-1600}" \
    "${OMARCHY_TEST_MONITOR_SCALE:-2}"
  ;;
dispatch)
  printf '%s\n' "$*" >>"$OMARCHY_TEST_HYPRCTL_ARGS"
  ;;
esac
SH
chmod +x "$stub_bin/hyprctl"

export OMARCHY_TEST_HYPRCTL_ARGS="$tmp_dir/hyprctl-args"

"$ROOT/bin/omarchy-capture-webcam-resize" smaller

expected_hyprctl_args="$tmp_dir/expected-hyprctl-args"
printf '%s\n' \
  'dispatch hl.dsp.window.resize({ window = "address:0xabc", x = 128, y = 144 })' \
  'dispatch hl.dsp.window.move({ window = "address:0xabc", x = 2392, y = 516 })' >"$expected_hyprctl_args"

if ! cmp -s "$OMARCHY_TEST_HYPRCTL_ARGS" "$expected_hyprctl_args"; then
  fail "webcam resize preserves its aspect ratio and corner anchor" "$(diff -u "$expected_hyprctl_args" "$OMARCHY_TEST_HYPRCTL_ARGS")"
fi
pass "webcam resize preserves its aspect ratio and corner anchor"

: >"$OMARCHY_TEST_HYPRCTL_ARGS"
OMARCHY_TEST_MONITOR_WIDTH=1920 \
  OMARCHY_TEST_MONITOR_HEIGHT=1080 \
  OMARCHY_TEST_MONITOR_SCALE=1 \
  OMARCHY_TEST_CLIENT_WIDTH=128 \
  OMARCHY_TEST_CLIENT_HEIGHT=144 \
  "$ROOT/bin/omarchy-capture-webcam-resize" reset

printf '%s\n' \
  'dispatch hl.dsp.window.resize({ window = "address:0xabc", x = 240, y = 270 })' \
  'dispatch hl.dsp.window.move({ window = "address:0xabc", x = 2920, y = 670 })' >"$expected_hyprctl_args"

if ! cmp -s "$OMARCHY_TEST_HYPRCTL_ARGS" "$expected_hyprctl_args"; then
  fail "webcam default size adapts to monitor resolution" "$(diff -u "$expected_hyprctl_args" "$OMARCHY_TEST_HYPRCTL_ARGS")"
fi
pass "webcam default size adapts to monitor resolution"

: >"$OMARCHY_TEST_HYPRCTL_ARGS"
OMARCHY_TEST_CLIENT_TITLE="Other Window" "$ROOT/bin/omarchy-capture-webcam-resize" larger

if [[ -s $OMARCHY_TEST_HYPRCTL_ARGS ]]; then
  fail "webcam resize ignores other windows" "$(cat "$OMARCHY_TEST_HYPRCTL_ARGS")"
fi
pass "webcam resize ignores other windows"

region_file="$XDG_RUNTIME_DIR/omarchy-screenrecord-region"

: >"$OMARCHY_TEST_HYPRCTL_ARGS"
echo "800x600+100+100" >"$region_file"
"$ROOT/bin/omarchy-capture-webcam-resize" reset

printf '%s\n' \
  'dispatch hl.dsp.window.resize({ window = "address:0xabc", x = 133, y = 150 })' \
  'dispatch hl.dsp.window.move({ window = "address:0xabc", x = 727, y = 510 })' >"$expected_hyprctl_args"

if ! cmp -s "$OMARCHY_TEST_HYPRCTL_ARGS" "$expected_hyprctl_args"; then
  fail "webcam anchors to the recorded region" "$(diff -u "$expected_hyprctl_args" "$OMARCHY_TEST_HYPRCTL_ARGS")"
fi
pass "webcam anchors to the recorded region"

printf '%s\n' \
  'dispatch hl.dsp.window.resize({ window = "address:0xabc", x = 178, y = 200 })' \
  'dispatch hl.dsp.window.move({ window = "address:0xabc", x = 2342, y = 460 })' >"$expected_hyprctl_args"

for region in "not-a-region" ""; do
  : >"$OMARCHY_TEST_HYPRCTL_ARGS"
  printf '%s' "$region" >"$region_file"
  "$ROOT/bin/omarchy-capture-webcam-resize" reset

  if ! cmp -s "$OMARCHY_TEST_HYPRCTL_ARGS" "$expected_hyprctl_args"; then
    fail "webcam falls back to the monitor for an unusable region" "$(diff -u "$expected_hyprctl_args" "$OMARCHY_TEST_HYPRCTL_ARGS")"
  fi
done
pass "webcam falls back to the monitor for an unusable region"

# A region too narrow for presets scaled from its height shrinks the whole
# ladder, so the three sizes stay distinct and each one fits inside the margins
: >"$OMARCHY_TEST_HYPRCTL_ARGS"
echo "200x1200+0+0" >"$region_file"
for size in small medium large; do
  "$ROOT/bin/omarchy-capture-webcam-resize" "$size"
done

printf '%s\n' \
  'dispatch hl.dsp.window.resize({ window = "address:0xabc", x = 64, y = 72 })' \
  'dispatch hl.dsp.window.move({ window = "address:0xabc", x = 96, y = 1088 })' \
  'dispatch hl.dsp.window.resize({ window = "address:0xabc", x = 89, y = 100 })' \
  'dispatch hl.dsp.window.move({ window = "address:0xabc", x = 71, y = 1060 })' \
  'dispatch hl.dsp.window.resize({ window = "address:0xabc", x = 120, y = 135 })' \
  'dispatch hl.dsp.window.move({ window = "address:0xabc", x = 40, y = 1025 })' >"$expected_hyprctl_args"

if ! cmp -s "$OMARCHY_TEST_HYPRCTL_ARGS" "$expected_hyprctl_args"; then
  fail "webcam sizes stay distinct and inside a narrow region" "$(diff -u "$expected_hyprctl_args" "$OMARCHY_TEST_HYPRCTL_ARGS")"
fi
pass "webcam sizes stay distinct and inside a narrow region"

rm -f "$region_file"

# The stop path reads the recording state file back and uses its contents as a
# path -- ffmpeg writes beside it, `mv` replaces it, `rm -f` deletes its
# preview -- so it has to live in the per-user runtime directory rather than
# under a name in world-writable /tmp that another account can create first.
recording_dir="$tmp_dir/recordings"
mkdir -p "$recording_dir"

# Nothing is recording yet, whatever else runs on the machine.
cat >"$stub_bin/omarchy-capture-screenrecording-process" <<'SH'
#!/bin/bash
exit 1
SH

cat >"$stub_bin/omarchy-hyprland-monitor-focused" <<'SH'
#!/bin/bash
printf 'DP-1\n'
SH

cat >"$stub_bin/gpu-screen-recorder" <<'SH'
#!/bin/bash
for i in "$@"; do
  [[ -n ${take_next:-} ]] && { : >"$i"; break; }
  [[ $i == "-o" ]] && take_next=1
done
sleep 5
SH

cat >"$stub_bin/omarchy-shell" <<'SH'
#!/bin/bash
exit 0
SH

chmod +x "$stub_bin"/omarchy-capture-screenrecording-process "$stub_bin"/omarchy-hyprland-monitor-focused \
  "$stub_bin"/gpu-screen-recorder "$stub_bin"/omarchy-shell

# Compare that name across the run rather than demanding it be absent: the
# whole point of the finding is that anyone can own it already, and a leftover
# from a pre-fix recording would red-light the fixed script.
tmp_state="/tmp/omarchy-screenrecord-filename"
tmp_state_before=$(stat -c '%y %s' "$tmp_state" 2>/dev/null || true)

OMARCHY_SCREENRECORD_DIR="$recording_dir" \
  "$ROOT/bin/omarchy-capture-screenrecording" --fullscreen >/dev/null 2>&1

pkill -f "$stub_bin/gpu-screen-recorder" 2>/dev/null || true

[[ $(stat -c '%y %s' "$tmp_state" 2>/dev/null) == "$tmp_state_before" ]] ||
  fail "screen recording keeps no state under a fixed /tmp name"
pass "screen recording keeps no state under a fixed /tmp name"

[[ -s $XDG_RUNTIME_DIR/omarchy-screenrecord-filename ]] ||
  fail "the recording state file lives in the per-user runtime directory" \
    "$(ls -a "$XDG_RUNTIME_DIR")"
pass "the recording state file lives in the per-user runtime directory"

[[ $(<"$XDG_RUNTIME_DIR/omarchy-screenrecord-filename") == "$recording_dir"/* ]] ||
  fail "the recording state file names the recording that was started" \
    "$(<"$XDG_RUNTIME_DIR/omarchy-screenrecord-filename")"
pass "the recording state file names the recording that was started"

# The :-/tmp fallback would reopen the hole this PR closes. A recording
# started without a session runtime dir has to land under the state directory.
state_home="$tmp_dir/state-home"
mkdir -p "$state_home/omarchy" "$tmp_dir/home-fallback"
chmod 755 "$state_home/omarchy"
tmp_state_before=$(stat -c '%y %s' "$tmp_state" 2>/dev/null || true)

env -u XDG_RUNTIME_DIR \
  HOME="$tmp_dir/home-fallback" \
  XDG_STATE_HOME="$state_home" \
  OMARCHY_SCREENRECORD_DIR="$recording_dir" \
  "$ROOT/bin/omarchy-capture-screenrecording" --fullscreen >/dev/null 2>&1

pkill -f "$stub_bin/gpu-screen-recorder" 2>/dev/null || true

[[ $(stat -c '%y %s' "$tmp_state" 2>/dev/null) == "$tmp_state_before" ]] ||
  fail "without a runtime dir, screen recording still keeps no state under a fixed /tmp name"
pass "without a runtime dir, screen recording still keeps no state under a fixed /tmp name"

fallback_file="$state_home/omarchy/omarchy-screenrecord-filename"
[[ -s $fallback_file ]] ||
  fail "without a runtime dir the recording state file lives in the state directory" \
    "$(ls -la "$state_home/omarchy" 2>/dev/null || true)"
pass "without a runtime dir the recording state file lives in the state directory"

[[ $(<"$fallback_file") == "$recording_dir"/* ]] ||
  fail "the fallback state file names the recording that was started" \
    "$(<"$fallback_file")"
pass "the fallback state file names the recording that was started"

# The overlay resizer reads the region file the recorder writes, so the two
# have to resolve the same fallback as well as the same runtime dir.
: >"$OMARCHY_TEST_HYPRCTL_ARGS"
echo "800x600+100+100" >"$state_home/omarchy/omarchy-screenrecord-region"
env -u XDG_RUNTIME_DIR \
  HOME="$tmp_dir/home-fallback" \
  XDG_STATE_HOME="$state_home" \
  "$ROOT/bin/omarchy-capture-webcam-resize" reset

printf '%s\n' \
  'dispatch hl.dsp.window.resize({ window = "address:0xabc", x = 133, y = 150 })' \
  'dispatch hl.dsp.window.move({ window = "address:0xabc", x = 727, y = 510 })' >"$expected_hyprctl_args"

if ! cmp -s "$OMARCHY_TEST_HYPRCTL_ARGS" "$expected_hyprctl_args"; then
  fail "without a runtime dir the webcam anchors to the recorded region" "$(diff -u "$expected_hyprctl_args" "$OMARCHY_TEST_HYPRCTL_ARGS")"
fi
pass "without a runtime dir the webcam anchors to the recorded region"

mode=$(stat -c '%a' "$state_home/omarchy" 2>/dev/null || stat -f '%Lp' "$state_home/omarchy")
[[ $mode == "700" ]] || fail "fallback directory is private even when it already existed" "mode: $mode"
pass "fallback directory is private even when it already existed"

# A Polaris GPU hangs its VCE encoder mid-recording (#9555), so it records on
# the CPU; any other GPU, AMD's included, keeps hardware encoding.
cat >"$stub_bin/gpu-screen-recorder" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$OMARCHY_TEST_GSR_ARGS"
for i in "$@"; do
  [[ -n ${take_next:-} ]] && { : >"$i"; break; }
  [[ $i == "-o" ]] && take_next=1
done
sleep 5
SH
chmod +x "$stub_bin/gpu-screen-recorder"

recorder_args_for_amd_gpu() {
  local run="$tmp_dir/amd-$1"
  mkdir -p "$run/pci/0000:01:00.0" "$run/recordings"
  echo 0x1002 >"$run/pci/0000:01:00.0/vendor"
  echo "0x$1" >"$run/pci/0000:01:00.0/device"
  XDG_RUNTIME_DIR="$run" OMARCHY_PCI_DEVICES_PATH="$run/pci" OMARCHY_SCREENRECORD_DIR="$run/recordings" OMARCHY_TEST_GSR_ARGS="$run/args" \
    "$ROOT/bin/omarchy-capture-screenrecording" --fullscreen >/dev/null 2>&1
  pkill -f "$stub_bin/gpu-screen-recorder" 2>/dev/null || true
  cat "$run/args" 2>/dev/null || true
}

polaris_args=$(recorder_args_for_amd_gpu 67df)
[[ $polaris_args == *$'\n-encoder\ncpu\n'* ]] || fail "a Polaris GPU records on the CPU" "$polaris_args"
navi_args=$(recorder_args_for_amd_gpu 73df)
[[ -n $navi_args && $navi_args != *-encoder* ]] || fail "other AMD GPUs keep hardware encoding" "$navi_args"
pass "only a Polaris GPU records on the CPU"

# Large regions on 5K/6K displays would exceed GPU H.264 limits and fall back
# to HEVC; capping regions above 4K keeps hardware H.264 while leaving smaller
# regions at native pixels without upscaling.
multi_bin="$tmp_dir/multi-bin"
mkdir -p "$multi_bin"
cat >"$stub_bin/omarchy-capture-region" <<'SH'
#!/bin/bash
printf '%s\n' "$OMARCHY_TEST_CAPTURE_TARGET"
SH
cat >"$multi_bin/hyprctl" <<'SH'
#!/bin/bash
if [[ $1 == "monitors" ]]; then
  cat <<'JSON'
[
  {"id":1,"name":"DP-1","x":0,"y":0,"width":1920,"height":1080,"scale":1,"transform":0,"focused":true},
  {"id":2,"name":"DP-2","x":1920,"y":0,"width":6016,"height":3384,"scale":2,"transform":0,"focused":false}
]
JSON
fi
SH
chmod +x "$stub_bin/omarchy-capture-region" "$multi_bin/hyprctl"

recorder_args_for_target() {
  local run="$tmp_dir/res-$1"
  local target=$2
  shift 2
  mkdir -p "$run/recordings"
  PATH="$multi_bin:$PATH" XDG_RUNTIME_DIR="$run" OMARCHY_SCREENRECORD_DIR="$run/recordings" \
    OMARCHY_TEST_CAPTURE_TARGET="$target" OMARCHY_TEST_GSR_ARGS="$run/args" \
    "$ROOT/bin/omarchy-capture-screenrecording" "$@" >/dev/null 2>&1
  pkill -f "$stub_bin/gpu-screen-recorder" 2>/dev/null || true
  cat "$run/args" 2>/dev/null || true
}

large_region_args=$(recorder_args_for_target large-5k "2000,100 2560x1408")
[[ $large_region_args == *$'\n-s\n3840x2160\n'* ]] ||
  fail "a region exceeding 4K physical pixels on a scaled monitor is capped to 3840x2160" "$large_region_args"

small_region_args=$(recorder_args_for_target small-5k "2000,100 800x600")
[[ -n $small_region_args && $small_region_args != *$'\n-s\n'* ]] ||
  fail "a region within 4K omits -s so it is not upscaled" "$small_region_args"

portrait_region_args=$(recorder_args_for_target portrait-5k "2000,100 1200x2000")
[[ $portrait_region_args == *$'\n-s\n2160x3840\n'* ]] ||
  fail "a portrait region exceeding 4K is capped to 2160x3840" "$portrait_region_args"

override_region_args=$(recorder_args_for_target override-5k "2000,100 2560x1408" --resolution=0x0)
[[ $override_region_args == *$'\n-s\n0x0\n'* ]] ||
  fail "explicit --resolution overrides the region cap" "$override_region_args"

unfocused_monitor_args=$(recorder_args_for_target monitor-6k "monitor:DP-2")
[[ $unfocused_monitor_args == *$'\n-s\n3840x2160\n'* ]] ||
  fail "selecting an unfocused 6K monitor caps to 3840x2160" "$unfocused_monitor_args"
pass "regions and monitors above 4K are capped to stay on hardware H.264"

# gpu-screen-recorder aborts before recording on a GPU it does not know, such
# as Apple Silicon's. wf-recorder takes over when it is installed, on the same
# monitor, and its pid is the one stop and status act on.
cat >"$stub_bin/gpu-screen-recorder" <<'SH'
#!/bin/bash
echo "gsr error: unknown gpu vendor" >&2
exit 1
SH

cat >"$stub_bin/wf-recorder" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$OMARCHY_TEST_WF_ARGS"
echo "$$" >"$OMARCHY_TEST_WF_PID"
for i in "$@"; do
  [[ -n ${take_next:-} ]] && { : >"$i"; break; }
  [[ $i == "-f" ]] && take_next=1
done
sleep 5
SH
chmod +x "$stub_bin/gpu-screen-recorder" "$stub_bin/wf-recorder"

# Fresh directories: a recording named for the same second must not exist yet.
wf_runtime="$tmp_dir/wf-runtime"
wf_recordings="$tmp_dir/wf-recordings"
mkdir -p "$wf_runtime" "$wf_recordings"
wf_args="$tmp_dir/wf-args"
wf_pid="$tmp_dir/wf-pid"
XDG_RUNTIME_DIR="$wf_runtime" OMARCHY_TEST_WF_ARGS="$wf_args" OMARCHY_TEST_WF_PID="$wf_pid" \
  OMARCHY_SCREENRECORD_DIR="$wf_recordings" \
  "$ROOT/bin/omarchy-capture-screenrecording" --fullscreen >/dev/null 2>&1

pkill -f "$stub_bin/wf-recorder" 2>/dev/null || true

[[ -s $wf_args ]] || fail "wf-recorder records when gpu-screen-recorder cannot start"
grep -Fxq -- '-o' "$wf_args" && grep -Fxq DP-1 "$wf_args" && grep -Fxq 48000 "$wf_args" ||
  fail "wf-recorder records the focused monitor at 48 kHz" "$(<"$wf_args")"
[[ $(<"$wf_runtime/omarchy-screenrecord-pid") == "$(<"$wf_pid")" ]] ||
  fail "the recorder pid is the wf-recorder that is recording" "$(ls -a "$wf_runtime")"
[[ $(<"$wf_runtime/omarchy-screenrecord-filename") == "$wf_recordings"/* ]] ||
  fail "the wf-recorder recording is the one recorded as started"
pass "wf-recorder records when gpu-screen-recorder cannot start"

# Without wf-recorder, a recorder that cannot start leaves nothing behind,
# exits non-zero, and notifies the user.
rm "$stub_bin/wf-recorder"
none_runtime="$tmp_dir/none-runtime"
none_recordings="$tmp_dir/none-recordings"
mkdir -p "$none_runtime" "$none_recordings"
echo 424242 >"$none_runtime/omarchy-screenrecord-pid"
rm -f "$OMARCHY_TEST_NOTIFICATION_ARGS"
none_status=0
XDG_RUNTIME_DIR="$none_runtime" OMARCHY_SCREENRECORD_DIR="$none_recordings" \
  "$ROOT/bin/omarchy-capture-screenrecording" --fullscreen >/dev/null 2>&1 || none_status=$?
(( none_status == 1 )) || fail "a recorder that cannot start exits 1" "$none_status"
[[ ! -e $none_runtime/omarchy-screenrecord-pid && ! -e $none_runtime/omarchy-screenrecord-filename ]] ||
  fail "a recorder that cannot start records no state, and clears a stale pid" "$(ls -a "$none_runtime")"
expected_start_error=$(omarchy-i18n capture.recordingError)
expected_start_failed=$(omarchy-i18n capture.recordingStartFailed)
grep -Fxq -- "$expected_start_error" "$OMARCHY_TEST_NOTIFICATION_ARGS" &&
  grep -Fxq -- "$expected_start_failed" "$OMARCHY_TEST_NOTIFICATION_ARGS" ||
  fail "a recorder that cannot start sends a critical failure notification" "$(cat "$OMARCHY_TEST_NOTIFICATION_ARGS" 2>/dev/null || true)"
pass "a recorder that cannot start exits 1, clears stale state, and notifies"

# --microphone-device routes a specific PipeWire source to gpu-screen-recorder
# and wf-recorder without mutating the system default source, and preserves
# default_input / pactl get-default-source when omitted.
cat >"$stub_bin/gpu-screen-recorder" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$OMARCHY_TEST_GSR_ARGS"
for i in "$@"; do
  [[ -n ${take_next:-} ]] && { : >"$i"; break; }
  [[ $i == "-o" ]] && take_next=1
done
sleep 5
SH
chmod +x "$stub_bin/gpu-screen-recorder"

gsr_audio_args() {
  local run="$tmp_dir/gsr-audio-$1"
  shift
  mkdir -p "$run/recordings"
  XDG_RUNTIME_DIR="$run" OMARCHY_SCREENRECORD_DIR="$run/recordings" OMARCHY_TEST_GSR_ARGS="$run/args" \
    "$ROOT/bin/omarchy-capture-screenrecording" --fullscreen "$@" >/dev/null 2>&1
  pkill -f "$stub_bin/gpu-screen-recorder" 2>/dev/null || true
  cat "$run/args" 2>/dev/null || true
}

gsr_default_mic=$(gsr_audio_args default-mic --with-microphone-audio)
[[ $gsr_default_mic == *$'\n-a\ndefault_input\n'* ]] ||
  fail "gpu-screen-recorder uses default_input when --microphone-device is omitted" "$gsr_default_mic"

gsr_custom_mic=$(gsr_audio_args custom-mic --with-microphone-audio --microphone-device=alsa_input.usb-mic)
[[ $gsr_custom_mic == *$'\n-a\nalsa_input.usb-mic\n'* ]] ||
  fail "gpu-screen-recorder uses --microphone-device when given alone" "$gsr_custom_mic"

gsr_both_audio=$(gsr_audio_args both-audio --with-desktop-audio --with-microphone-audio --microphone-device=alsa_input.usb-mic)
[[ $gsr_both_audio == *$'\n-a\ndefault_output|alsa_input.usb-mic\n'* ]] ||
  fail "gpu-screen-recorder merges desktop audio with explicit --microphone-device" "$gsr_both_audio"
pass "gpu-screen-recorder routes --microphone-device and preserves default_input"

cat >"$stub_bin/gpu-screen-recorder" <<'SH'
#!/bin/bash
exit 1
SH
cat >"$stub_bin/wf-recorder" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$OMARCHY_TEST_WF_ARGS"
for i in "$@"; do
  [[ -n ${take_next:-} ]] && { : >"$i"; break; }
  [[ $i == "-f" ]] && take_next=1
done
sleep 5
SH
cat >"$stub_bin/pactl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_WF_PACTL"
case "$1" in
get-default-sink) printf 'alsa_output.speakers\n' ;;
get-default-source) printf 'alsa_input.default-mic\n' ;;
load-module)
  case "$2" in
  module-null-sink) printf '201\n' ;;
  module-loopback) printf '202\n' ;;
  esac
  ;;
esac
SH
chmod +x "$stub_bin/gpu-screen-recorder" "$stub_bin/wf-recorder" "$stub_bin/pactl"

wf_audio_run() {
  local run="$tmp_dir/wf-audio-$1"
  shift
  mkdir -p "$run/recordings"
  : >"$run/pactl"
  XDG_RUNTIME_DIR="$run" OMARCHY_SCREENRECORD_DIR="$run/recordings" \
    OMARCHY_TEST_WF_ARGS="$run/args" OMARCHY_TEST_WF_PACTL="$run/pactl" \
    "$ROOT/bin/omarchy-capture-screenrecording" --fullscreen "$@" >/dev/null 2>&1
  pkill -f "$stub_bin/wf-recorder" 2>/dev/null || true
}

wf_audio_run default-mic --with-microphone-audio
grep -Fxq -- '--audio=alsa_input.default-mic' "$tmp_dir/wf-audio-default-mic/args" ||
  fail "wf-recorder uses pactl get-default-source when --microphone-device is omitted" "$(<"$tmp_dir/wf-audio-default-mic/args")"

wf_audio_run custom-mic --with-microphone-audio --microphone-device=alsa_input.usb-mic
grep -Fxq -- '--audio=alsa_input.usb-mic' "$tmp_dir/wf-audio-custom-mic/args" ||
  fail "wf-recorder uses explicit --microphone-device without querying default source" "$(<"$tmp_dir/wf-audio-custom-mic/args")"
! grep -q 'get-default-source\|set-default-source' "$tmp_dir/wf-audio-custom-mic/pactl" ||
  fail "wf-recorder does not query or mutate default source when --microphone-device is passed" "$(<"$tmp_dir/wf-audio-custom-mic/pactl")"

wf_audio_run both-audio --with-desktop-audio --with-microphone-audio --microphone-device=alsa_input.usb-mic
grep -Fxq -- '--audio=omarchy_screenrec.monitor' "$tmp_dir/wf-audio-both-audio/args" ||
  fail "wf-recorder mixes desktop and custom mic through null sink" "$(<"$tmp_dir/wf-audio-both-audio/args")"
grep -Fq 'load-module module-loopback source=alsa_input.usb-mic sink=omarchy_screenrec' "$tmp_dir/wf-audio-both-audio/pactl" ||
  fail "wf-recorder routes explicit --microphone-device into combined null sink" "$(<"$tmp_dir/wf-audio-both-audio/pactl")"
! grep -q 'get-default-source\|set-default-source' "$tmp_dir/wf-audio-both-audio/pactl" ||
  fail "wf-recorder combined audio does not query or mutate default source" "$(<"$tmp_dir/wf-audio-both-audio/pactl")"
rm -f "$stub_bin/wf-recorder" "$stub_bin/pactl"
pass "wf-recorder routes --microphone-device without mutating system default source"

# Another recorder runs in both cases below: the helper answers for any
# selection but a pid, and a stop by name ends it.
helper_calls="$tmp_dir/helper-calls"
recording_flag="$tmp_dir/recording"
cat >"$stub_bin/omarchy-capture-screenrecording-process" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_HELPER_CALLS"
if [[ $1 == "--pid" ]]; then
  [[ $2 == "${OMARCHY_TEST_LIVE_PID:-}" ]]
  exit
fi
if [[ $* == *"--signal INT" ]]; then
  rm -f "$OMARCHY_TEST_RECORDING"
  exit 0
fi
[[ -e $OMARCHY_TEST_RECORDING ]]
SH
chmod +x "$stub_bin/omarchy-capture-screenrecording-process"

# A saved pid that is no longer a recorder is a recording that ended without a
# stop: nothing of ours records, so stop has nothing to do and signals no other
# recorder the user runs.
stale_runtime="$tmp_dir/stale-runtime"
mkdir -p "$stale_runtime"
echo 424242 >"$stale_runtime/omarchy-screenrecord-pid"
touch "$recording_flag"
: >"$helper_calls"
if XDG_RUNTIME_DIR="$stale_runtime" OMARCHY_TEST_HELPER_CALLS="$helper_calls" OMARCHY_TEST_RECORDING="$recording_flag" \
  OMARCHY_SCREENRECORD_DIR="$recording_dir" \
  "$ROOT/bin/omarchy-capture-screenrecording" --stop-recording >/dev/null 2>&1; then
  fail "stop finds no recording of ours behind a stale pid" "$(<"$helper_calls")"
fi
! grep -q -- '--signal' "$helper_calls" ||
  fail "stop signals nothing when the saved pid is stale" "$(<"$helper_calls")"
[[ -e $recording_flag ]] || fail "the other recorder keeps recording"
pass "a stale saved pid leaves every other recorder alone"

# Without a saved pid (a recording started before the pid was saved), status
# and stop select every recorder the user runs, as the bar and the menu do.
legacy_runtime="$tmp_dir/legacy-runtime"
mkdir -p "$legacy_runtime"
touch "$recording_flag"
: >"$helper_calls"
rm -f "$OMARCHY_TEST_NOTIFICATION_ARGS"
XDG_RUNTIME_DIR="$legacy_runtime" OMARCHY_TEST_HELPER_CALLS="$helper_calls" OMARCHY_TEST_RECORDING="$recording_flag" \
  OMARCHY_SCREENRECORD_DIR="$recording_dir" \
  "$ROOT/bin/omarchy-capture-screenrecording" --stop-recording >/dev/null 2>&1 ||
  fail "stop finds a recording started before the pid was saved" "$(<"$helper_calls")"
grep -Fxq -- '--signal INT' "$helper_calls" ||
  fail "stop signals the user's recorders when no pid was saved" "$(<"$helper_calls")"
! grep -Fq -- '--signal KILL' "$helper_calls" ||
  fail "a recorder that stops on INT is not killed" "$(<"$helper_calls")"
[[ ! -e $OMARCHY_TEST_NOTIFICATION_ARGS ]] ||
  fail "stop announces no saved recording when none was recorded as started" "$(<"$OMARCHY_TEST_NOTIFICATION_ARGS")"
pass "without a saved pid, status and stop select the user's recorders"

# The bar indicator and the menu's Stop row ask --status, so they show a stop
# exactly when the toggle has a recording of ours to end. It needs no
# recordings directory, never notifies and never signals.
status() {
  XDG_RUNTIME_DIR="$1" OMARCHY_TEST_HELPER_CALLS="$helper_calls" OMARCHY_TEST_RECORDING="$recording_flag" \
    OMARCHY_TEST_LIVE_PID="${2:-}" OMARCHY_SCREENRECORD_DIR="$tmp_dir/no-such-recordings" \
    "$ROOT/bin/omarchy-capture-screenrecording" --status >/dev/null 2>&1
}
touch "$recording_flag"
: >"$helper_calls"
rm -f "$OMARCHY_TEST_NOTIFICATION_ARGS"
echo 424242 >"$stale_runtime/omarchy-screenrecord-pid"
if status "$stale_runtime"; then fail "--status reports nothing of ours behind a stale pid"; fi
status "$legacy_runtime" || fail "--status reports a recording started before the pid was saved"
status "$stale_runtime" 424242 || fail "--status reports the recorder its saved pid names"
rm -f "$recording_flag"
if status "$legacy_runtime"; then fail "--status reports nothing when no recorder runs"; fi
! grep -q -- '--signal' "$helper_calls" || fail "--status signals nothing" "$(<"$helper_calls")"
[[ ! -e $OMARCHY_TEST_NOTIFICATION_ARGS ]] || fail "--status never notifies, even without a recordings directory" "$(<"$OMARCHY_TEST_NOTIFICATION_ARGS")"
pass "--status answers what stop would act on, without a recordings directory, notifications or signals"

# A recording that ended without a stop leaves its audio loopbacks and sink
# loaded. Status and stop unload them, newest first, once the saved recorder is
# gone; while it records, or before it saves its pid, the mix stays.
cat >"$stub_bin/pactl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_AUDIO_CALLS"
SH
chmod +x "$stub_bin/pactl"

audio_runtime="$tmp_dir/audio-runtime"
audio_calls="$tmp_dir/audio-calls"
audio_modules="$audio_runtime/omarchy-screenrecord-pa-modules"
mkdir -p "$audio_runtime"
echo 123 >"$audio_runtime/omarchy-screenrecord-pid"
rm -f "$recording_flag"

recorder() {
  XDG_RUNTIME_DIR="$audio_runtime" OMARCHY_TEST_HELPER_CALLS="$helper_calls" OMARCHY_TEST_RECORDING="$recording_flag" \
    OMARCHY_TEST_LIVE_PID="${2:-}" OMARCHY_TEST_AUDIO_CALLS="$audio_calls" OMARCHY_SCREENRECORD_DIR="$recording_dir" \
    "$ROOT/bin/omarchy-capture-screenrecording" "$1" >/dev/null 2>&1
}

for action in --status --stop-recording; do
  printf '10\n11\n12\n' >"$audio_modules"
  : >"$helper_calls"
  : >"$audio_calls"
  status=0
  recorder "$action" || status=$?
  (( status == 1 )) || fail "$action reports no recorder after it exits" "$status"
  [[ $(<"$audio_calls") == $'unload-module 12\nunload-module 11\nunload-module 10' ]] ||
    fail "$action releases the exited recorder's audio loopbacks before its sink" "$(<"$audio_calls")"
  [[ ! -e $audio_modules ]] || fail "$action removes the stale audio module list"
  ! grep -q -- '--signal' "$helper_calls" || fail "$action signals no other recorder"
  pass "$action releases audio capture after the saved recorder exits"
done

printf '10\n11\n12\n' >"$audio_modules"
: >"$audio_calls"
recorder --status 123 || fail "status recognizes the active recorder"
[[ ! -s $audio_calls && -e $audio_modules ]] || fail "status leaves an active recording's audio modules loaded"
pass "status preserves the active recorder's audio capture"

rm "$audio_runtime/omarchy-screenrecord-pid"
: >"$audio_calls"
status=0
recorder --status || status=$?
(( status == 1 )) || fail "status reports inactive before the recorder starts"
[[ ! -s $audio_calls && -e $audio_modules ]] || fail "status preserves the audio mix created before the recorder starts"
pass "status leaves the starting recorder's audio mix alone"

# omarchy-capture-screenrecording-process inspects OMARCHY_PROC_ROOT directly
# without pgrep, both for explicit --pid lookups and full scans.
fake_proc="$tmp_dir/fake-proc"
mkdir -p "$fake_proc/101" "$fake_proc/102" "$fake_proc/103"
printf 'gpu-screen-reco\n' >"$fake_proc/101/comm"
ln -s /usr/bin/gpu-screen-recorder "$fake_proc/101/exe"
printf 'wf-recorder\n' >"$fake_proc/102/comm"
ln -s '/usr/bin/wf-recorder (deleted)' "$fake_proc/102/exe"
printf 'gpu-screen-reco\n' >"$fake_proc/103/comm"
ln -s /usr/bin/impostor "$fake_proc/103/exe"

OMARCHY_PROC_ROOT="$fake_proc" "$ROOT/bin/omarchy-capture-screenrecording-process" ||
  fail "process helper finds recorders in OMARCHY_PROC_ROOT"
OMARCHY_PROC_ROOT="$fake_proc" "$ROOT/bin/omarchy-capture-screenrecording-process" --pid 101 ||
  fail "process helper matches gpu-screen-recorder by --pid"
OMARCHY_PROC_ROOT="$fake_proc" "$ROOT/bin/omarchy-capture-screenrecording-process" --pid 102 ||
  fail "process helper matches unlinked wf-recorder by --pid"
if OMARCHY_PROC_ROOT="$fake_proc" "$ROOT/bin/omarchy-capture-screenrecording-process" --pid 103; then
  fail "process helper rejects impostor process whose exe is not a recorder"
fi
if OMARCHY_PROC_ROOT="$fake_proc" "$ROOT/bin/omarchy-capture-screenrecording-process" --pid 999999; then
  fail "process helper rejects missing --pid"
fi
pass "process helper verifies recorders directly via OMARCHY_PROC_ROOT"

run_node_test <<'JS'
const model = requireFromRoot('shell/plugins/screenrecord/ScreenrecordModel.js')

// Prefs round-trip keeps target, audio, mic, and camera device/size while never
// persisting or restoring an armed camera state.
const serialized = model.serializePrefs({
  targetMode: 'screen',
  desktopAudio: false,
  micAudio: true,
  selectedMicName: 'alsa_input.usb-mic',
  cameraEnabled: true,
  cameraSize: 'large',
  cameraDevice: '/dev/video2'
})
const parsed = model.parsePrefs(serialized)
assertDeepEqual(parsed, {
  targetMode: 'screen',
  desktopAudio: false,
  micAudio: true,
  selectedMicName: 'alsa_input.usb-mic',
  cameraSize: 'large',
  cameraDevice: '/dev/video2'
}, 'screenrecord prefs persist sticky settings without arming camera')
assert(!('cameraEnabled' in parsed), 'screenrecord prefs never restore cameraEnabled')
assertDeepEqual(model.parsePrefs('{bad json'), {}, 'screenrecord prefs ignore corrupt JSON')

// Mic selection keeps a saved mic while connected and falls back cleanly when unplugged.
assertEqual(
  model.resolveSelectedMicName('alsa_input.usb-mic', ['alsa_input.builtin', 'alsa_input.usb-mic'], 'alsa_input.builtin'),
  'alsa_input.usb-mic',
  'screenrecord keeps a saved mic when still connected'
)
assertEqual(
  model.resolveSelectedMicName('alsa_input.unplugged', ['alsa_input.builtin', 'alsa_input.usb-mic'], 'alsa_input.builtin'),
  'alsa_input.builtin',
  'screenrecord falls back to the default mic when a saved mic is disconnected'
)
assertEqual(
  model.resolveSelectedMicName('', ['alsa_input.builtin'], 'alsa_input.builtin'),
  'alsa_input.builtin',
  'screenrecord defaults to the system default mic when none was picked'
)

// Command builder wires independent axes, explicit portal override, and per-recording mic device.
assertDeepEqual(
  model.buildRecorderCommand({
    targetMode: 'screen',
    desktopAudio: false,
    micAudio: true,
    micDevice: 'alsa_input.usb-mic',
    cameraEnabled: true,
    hasWebcams: true,
    cameraDevice: '/dev/video2',
    cameraSize: 'small'
  }),
  [
    'env',
    'OMARCHY_SCREENRECORD_USE_PORTAL=false',
    'omarchy-capture-screenrecording',
    '--fullscreen',
    '--with-microphone-audio',
    '--microphone-device=alsa_input.usb-mic',
    '--with-webcam',
    '--webcam-device=/dev/video2',
    '--webcam-size=small'
  ],
  'screenrecord builds mic-only + webcam + fullscreen command and explicitly disables portal'
)
assertDeepEqual(
  model.buildRecorderCommand({
    targetMode: 'region',
    desktopAudio: false,
    micAudio: false,
    micDevice: '',
    cameraEnabled: false,
    hasWebcams: false,
    cameraDevice: '',
    cameraSize: 'medium'
  }),
  [
    'env',
    'OMARCHY_SCREENRECORD_USE_PORTAL=false',
    'omarchy-capture-screenrecording'
  ],
  'screenrecord explicitly disables portal when Region is selected'
)
assertDeepEqual(
  model.buildRecorderCommand({
    targetMode: 'portal',
    desktopAudio: true,
    micAudio: false,
    micDevice: 'alsa_input.usb-mic',
    cameraEnabled: true,
    hasWebcams: false,
    cameraDevice: '/dev/video2',
    cameraSize: 'medium'
  }),
  [
    'env',
    'OMARCHY_SCREENRECORD_USE_PORTAL=true',
    'omarchy-capture-screenrecording',
    '--with-desktop-audio'
  ],
  'screenrecord wraps portal capture and drops webcam flags when no webcam exists'
)

// Countdown triggers only on Screen + (Mic or Camera) unless explicitly skipped.
assert(model.needsCountdown('screen', true, false, false), 'countdown runs for Screen + Mic')
assert(model.needsCountdown('screen', false, true, false), 'countdown runs for Screen + Camera')
assert(!model.needsCountdown('screen', false, false, false), 'countdown skips Screen without Mic or Camera')
assert(!model.needsCountdown('region', true, true, false), 'countdown skips Region captures')
assert(!model.needsCountdown('screen', true, true, true), 'Shift+Enter skips active countdown')

// Contrast picker selects whichever surface token gives higher WCAG contrast against urgent.
assertEqual(model.pickContrastIndex(0.35, 0.01, 0.70), 0, 'bright urgent on dark theme picks dark surface text')
assertEqual(model.pickContrastIndex(0.10, 0.01, 0.70), 1, 'dark urgent on dark theme picks light surface text')
assertEqual(model.pickContrastIndex(0.02, 1.00, 0.00), 0, 'dark monochrome urgent on light theme picks light surface text')
JS
