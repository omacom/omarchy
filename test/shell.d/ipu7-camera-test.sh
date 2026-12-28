#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

leaf="$ROOT/install/hardware/intel/ipu7-camera.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"
cat >"$stub_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$CALL_LOG"
SH
# Not a sole linux-omarchy install, so the DKMS drivers are the expected choice.
printf '%s\n' '#!/bin/bash' 'exit 1' >"$stub_bin/omarchy-hw-x86"
printf '%s\n' '#!/bin/bash' 'exit 1' >"$stub_bin/omarchy-pkg-present"
chmod +x "$stub_bin"/*

# An ACPI device with its _STA: 15 when fitted, 0 when the firmware lists one the board does not carry.
add_acpi() {
  local dir=$1 hid=$2 status=$3
  mkdir -p "$dir/$hid:00"
  printf '%s\n' "$hid" >"$dir/$hid:00/hid"
  printf '%s\n' "$status" >"$dir/$hid:00/status"
}

assert_ipu7_camera() {
  local desc=$1 acpi_dir=$2 expected=$3
  local call_log="$test_tmp/calls.log"
  : >"$call_log"
  CALL_LOG="$call_log" OMARCHY_ACPI_DEVICES_PATH="$acpi_dir" OMARCHY_INSTALL_USER=tester PATH="$stub_bin:$PATH" \
    bash -c 'source "$1"' bash "$leaf" || fail "$desc" "ipu7-camera.sh exited non-zero"
  local actual
  actual=$(cat "$call_log")
  [[ $actual == "$expected" ]] || fail "$desc" "expected: [$expected], actual: [$actual]"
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

ov08x40="$test_tmp/ov08x40"
add_acpi "$ov08x40" OVTI08F4 15
assert_ipu7_camera "ov08x40 still installs the IPU7 camera stack" "$ov08x40" "$stack"
