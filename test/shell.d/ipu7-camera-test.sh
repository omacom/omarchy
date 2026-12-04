#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/bin" "$work/acpi/OVTI08F4:00"

CALLS="$work/calls"
export CALLS

cat >"$work/bin/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
exit 1
SH

cat >"$work/bin/omarchy-hw-x86" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$work/bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
exit 1
SH

cat >"$work/bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf 'pkg-add %s\n' "$*" >>"$CALLS"
SH

cat >"$work/bin/omarchy-chromium-add-feature" <<'SH'
#!/bin/bash
printf 'chromium-feature %s\n' "$*" >>"$CALLS"
SH

chmod +x "$work/bin/"*

# Disabled DSDT stub (status=0, e.g. ThinkPad X1 Carbon Gen 12 USB-camera SKU)
# must not install intel-ipu7-camera or enable WebRtcPipeWireCamera.
printf 'OVTI08F4\n' >"$work/acpi/OVTI08F4:00/hid"
printf '0\n' >"$work/acpi/OVTI08F4:00/status"
: >"$CALLS"

PATH="$work/bin:$PATH" OMARCHY_ACPI_DEVICES_DIR="$work/acpi" OMARCHY_INSTALL_USER=1 \
  bash "$ROOT/install/hardware/intel/ipu7-camera.sh"
PATH="$work/bin:$PATH" OMARCHY_ACPI_DEVICES_DIR="$work/acpi" \
  "$ROOT/bin/omarchy-install-camera"

[[ ! -s $CALLS ]] || fail "disabled OVTI08F4 (status=0) must not trigger IPU7 camera setup" "$(cat "$CALLS")"
pass "disabled OVTI08F4 ACPI stub (status=0) skips IPU7 camera setup"

# Active OVTI08F4 sensor (status=15: present + enabled + UI + functioning)
# installs intel-ipu7-camera and enables Chromium PipeWire camera capture.
printf '15\n' >"$work/acpi/OVTI08F4:00/status"
: >"$CALLS"

PATH="$work/bin:$PATH" OMARCHY_ACPI_DEVICES_DIR="$work/acpi" OMARCHY_INSTALL_USER=1 \
  bash "$ROOT/install/hardware/intel/ipu7-camera.sh"
PATH="$work/bin:$PATH" OMARCHY_ACPI_DEVICES_DIR="$work/acpi" \
  "$ROOT/bin/omarchy-install-camera"

grep -q 'pkg-add .*intel-ipu7-camera' "$CALLS" || fail "active OVTI08F4 (status=15) installs intel-ipu7-camera" "$(cat "$CALLS")"
grep -q 'chromium-feature WebRtcPipeWireCamera' "$CALLS" || fail "active OVTI08F4 (status=15) enables WebRtcPipeWireCamera" "$(cat "$CALLS")"
pass "active OVTI08F4 ACPI device (status=15) enables IPU7 camera setup"

# Absent status file (no _STA method) defaults to present and enabled per ACPI spec.
rm -f "$work/acpi/OVTI08F4:00/status"
: >"$CALLS"

PATH="$work/bin:$PATH" OMARCHY_ACPI_DEVICES_DIR="$work/acpi" OMARCHY_INSTALL_USER=1 \
  bash "$ROOT/install/hardware/intel/ipu7-camera.sh"
PATH="$work/bin:$PATH" OMARCHY_ACPI_DEVICES_DIR="$work/acpi" \
  "$ROOT/bin/omarchy-install-camera"

grep -q 'pkg-add .*intel-ipu7-camera' "$CALLS" || fail "OVTI08F4 without status file installs intel-ipu7-camera" "$(cat "$CALLS")"
grep -q 'chromium-feature WebRtcPipeWireCamera' "$CALLS" || fail "OVTI08F4 without status file enables WebRtcPipeWireCamera" "$(cat "$CALLS")"
pass "OVTI08F4 without ACPI status file defaults to present and enabled"
