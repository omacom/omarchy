#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

write_acpi_devices() {
  rm -rf "$tmp_dir/sys"
  mkdir -p "$tmp_dir/sys/bus/acpi/devices"

  local spec name hid status
  for spec in "$@"; do
    IFS=: read -r name hid status <<<"$spec"
    mkdir -p "$tmp_dir/sys/bus/acpi/devices/$name"
    printf '%s\n' "$hid" >"$tmp_dir/sys/bus/acpi/devices/$name/hid"
    if [[ $status != "missing" ]]; then
      printf '%s\n' "$status" >"$tmp_dir/sys/bus/acpi/devices/$name/status"
    fi
  done
}

run_ipu7_install() (
  export OMARCHY_SYS_ROOT="$tmp_dir/sys"
  export OMARCHY_PKG_QUEUE_FILE="$tmp_dir/queue"
  export OMARCHY_INSTALL_USER="testuser"
  : >"$OMARCHY_PKG_QUEUE_FILE"

  omarchy-hw-x86() { return 0; }
  omarchy-pkg-present() {
    [[ ${1:-} == "linux-omarchy" ]]
  }
  omarchy-pkg-add() {
    [[ ${OMARCHY_PKG_DEFER:-} == "1" ]] || return 1
    printf '%s\n' "$@" >>"$OMARCHY_PKG_QUEUE_FILE"
  }

  PATH="$ROOT/bin:$PATH" source "$ROOT/install/hardware/intel/ipu7-camera.sh"
)

run_install_camera() (
  export HOME="$tmp_dir/home" OMARCHY_SYS_ROOT="$tmp_dir/sys"
  mkdir -p "$HOME/.config"
  : >"$HOME/.config/chromium-flags.conf"
  PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-install-camera"
  grep -qxF -- "--enable-features=WebRtcPipeWireCamera" "$HOME/.config/chromium-flags.conf" ||
    fail "Chromium should use PipeWire for the Samsung sensor"
)

write_acpi_devices "SSLC2000-00:SSLC2000:1" "SSLC2000-01:SSLC2000:2"
! OMARCHY_SYS_ROOT="$tmp_dir/sys" "$ROOT/bin/omarchy-hw-acpi-present" SSLC2000 ||
  fail "ACPI presence and enablement must both be set on the same device"
pass "omarchy-hw-acpi-present requires both status bits"

# Missing status file defaults to present+enabled per ACPI 6.3.7.
write_acpi_devices "OVTI08F4-00:OVTI08F4:missing"
OMARCHY_SYS_ROOT="$tmp_dir/sys" "$ROOT/bin/omarchy-hw-acpi-present" OVTI08F4 ||
  fail "ACPI device without status file should default to present"
pass "omarchy-hw-acpi-present treats missing status file as present"

# Galaxy Book6 Pro has one active sensor and five disabled placeholders.
write_acpi_devices \
  "SSLC2000-00:SSLC2000:15" \
  "OVTI08F4-00:OVTI08F4:0" \
  "OVTI08F4-01:OVTI08F4:0" \
  "OVTI08F4-02:OVTI08F4:0" \
  "OVTI08F4-03:OVTI08F4:0" \
  "OVTI08F4-04:OVTI08F4:0"

OMARCHY_SYS_ROOT="$tmp_dir/sys" "$ROOT/bin/omarchy-hw-acpi-present" SSLC2000 ||
  fail "SSLC2000 with status=15 should be detected as present"
! OMARCHY_SYS_ROOT="$tmp_dir/sys" "$ROOT/bin/omarchy-hw-acpi-present" OVTI08F4 ||
  fail "OVTI08F4 placeholders with status=0 must not be detected as present"
pass "omarchy-hw-acpi-present distinguishes enabled SSLC2000 from disabled OVTI08F4 placeholders"

run_ipu7_install
[[ -z $(<"$tmp_dir/queue") ]] ||
  fail "Galaxy Book6 Pro must not queue intel-ipu7-camera" "$(cat "$tmp_dir/queue")"
pass "Galaxy Book6 Pro skips intel-ipu7-camera installation"

run_install_camera
pass "Galaxy Book6 Pro enables WebRtcPipeWireCamera"

write_acpi_devices "SSLC2000-00:SSLC2000:15"
run_install_camera
pass "SSLC2000 alone enables WebRtcPipeWireCamera"

(
  export HOME="$tmp_dir/home"
  touch "$HOME/.config/"{chrome,brave}-flags.conf
  "$ROOT/bin/omarchy-chromium-add-feature" WebRtcPipeWireCamera --include-brave
  for browser in chrome chromium brave; do
    [[ $(<"$HOME/.config/$browser-flags.conf") == "--enable-features=WebRtcPipeWireCamera" ]] ||
      fail "$browser should have the camera feature exactly once"
  done

  brave="$HOME/.config/brave-flags.conf"
  echo "--enable-features=Foo, Bar" >"$brave"
  "$ROOT/bin/omarchy-chromium-add-feature" WebRtcPipeWireCamera --include-brave
  [[ $(<"$brave") == "--enable-features=WebRtcPipeWireCamera,Foo, Bar" ]] ||
    fail "Brave keeps the whole spaced list as one argument" "$(cat "$brave")"

  printf '%s\n' '--' '--enable-features=After' >"$brave"
  "$ROOT/bin/omarchy-chromium-add-feature" WebRtcPipeWireCamera --include-brave
  [[ $(<"$brave") == $'--enable-features=WebRtcPipeWireCamera\n--\n--enable-features=After' ]] ||
    fail "Brave adds the camera feature before the end of switches"

  for mode in enable disable; do
    echo "--$mode-features=Foo, WebRtcPipeWireCamera" >"$brave"
    "$ROOT/bin/omarchy-chromium-add-feature" WebRtcPipeWireCamera --include-brave
    [[ $(<"$brave") == "--$mode-features=Foo, WebRtcPipeWireCamera" ]] ||
      fail "Brave keeps an explicit camera setting after a space"
  done
)
pass "the camera flag reaches all three files edited by intel-ipu7-camera"

for samsung in 0 15; do
  write_acpi_devices "SSLC2000-00:SSLC2000:$samsung" "OVTI08F4-00:OVTI08F4:0" "OVTI08F4-01:OVTI08F4:15"
  run_ipu7_install
  grep -qxF "intel-ipu7-camera" "$tmp_dir/queue" ||
    fail "an enabled OVTI08F4 must still queue intel-ipu7-camera"
done
pass "an enabled OVTI08F4 keeps intel-ipu7-camera even alongside SSLC2000"

# ThinkPad X1 Carbon Gen 14 (#6000: OVTI08F4 status=0, no SSLC2000): preserves existing behavior.
write_acpi_devices "OVTI08F4-00:OVTI08F4:0"
run_ipu7_install
grep -qxF "intel-ipu7-camera" "$tmp_dir/queue" ||
  fail "non-SSLC2000 machine with OVTI08F4 must preserve existing IPU7 behavior" "$(cat "$tmp_dir/queue")"
pass "non-SSLC2000 OVTI08F4 machines preserve existing install behavior"

# A machine with two active cameras can legitimately report both sensors.
if [[ -r /sys/bus/acpi/devices/SSLC2000:00/status && $(</sys/bus/acpi/devices/SSLC2000:00/status) == "15" ]]; then
  "$ROOT/bin/omarchy-hw-acpi-present" SSLC2000 ||
    fail "live host SSLC2000:00 (status=15) should match"
  pass "live SSLC2000 sensor is detected"
else
  skip "live sensor check requires an active SSLC2000"
fi
