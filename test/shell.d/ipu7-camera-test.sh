#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
export HOME="$test_tmp/home" PATH="$stub_bin:$ROOT/bin:$PATH"
mkdir -p "$stub_bin" "$HOME/.config"
# Force the DKMS path and keep the Snapdragon browser setup out of the test.
for cmd in omarchy-hw-x86 omarchy-hw-aarch64-qualcomm; do
  ln -s /usr/bin/false "$stub_bin/$cmd"
done
ln -s /usr/bin/echo "$stub_bin/omarchy-pkg-add"

# An ACPI device with its _STA: 15 when fitted, 0 when the firmware lists one the board does not carry.
add_acpi() {
  local dir=$1/bus/acpi/devices hid=$2 status=$3
  mkdir -p "$dir/$hid:00"
  printf '%s\n' "$hid" >"$dir/$hid:00/hid"
  printf '%s\n' "$status" >"$dir/$hid:00/status"
}

assert_ipu7_camera() {
  local desc=$1 expected=$3 actual flags="$HOME/.config/chromium-flags.conf"
  export OMARCHY_SYS_ROOT="$2"
  actual=$(OMARCHY_INSTALL_USER=tester bash -euo pipefail "$ROOT/install/hardware/intel/ipu7-camera.sh")
  [[ $actual == "$expected" ]] || fail "$desc" "expected: [$expected], actual: [$actual]"

  : >"$flags"
  omarchy-install-camera
  if [[ -n $expected ]]; then
    grep -q WebRtcPipeWireCamera "$flags" || fail "$desc" "Chromium lacks PipeWire capture"
  else
    [[ ! -s $flags ]] || fail "$desc" "unexpected Chromium flags"
  fi
  pass "$desc"
}

stack="intel-ipu7-drivers-dkms v4l2loopback-dkms intel-ipu7-camera"

# The ThinkPad X9 Gen 1 fits a Sony IMX471; its firmware also lists absent OmniVision sensors.
x9="$test_tmp/thinkpad-x9"
add_acpi "$x9" SONY471A 15
add_acpi "$x9" OVTI01AF 0
add_acpi "$x9" OVTI13B1 0
assert_ipu7_camera "fitted IMX471 installs the IPU7 camera stack" "$x9" "$stack"

absent="$test_tmp/imx471-absent"
add_acpi "$absent" SONY471A 0
assert_ipu7_camera "IMX471 listed but not fitted installs nothing" "$absent" ""

add_acpi "$absent" SONY471A 8
assert_ipu7_camera "a nonzero status without the present bit still skips the IMX471" "$absent" ""

ov08x40="$test_tmp/ov08x40"
add_acpi "$ov08x40" OVTI08F4 15
assert_ipu7_camera "ov08x40 still installs the IPU7 camera stack" "$ov08x40" "$stack"
