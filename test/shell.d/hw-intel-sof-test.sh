#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

sof="$ROOT/bin/omarchy-hw-intel-sof"
leaf="$ROOT/install/hardware/intel/sof-firmware.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

add_pci() {
  local dir=$1 bdf=$2 vendor=$3 device=$4 class=$5
  mkdir -p "$dir/$bdf"
  printf '%s\n' "$vendor" >"$dir/$bdf/vendor"
  printf '%s\n' "$device" >"$dir/$bdf/device"
  printf '%s\n' "$class" >"$dir/$bdf/class"
}

run_sof() {
  OMARCHY_PCI_DEVICES_PATH="$1" PATH="$ROOT/bin:$PATH" bash "$sof"
}

# Legacy Intel HD Audio (prog-if 0x00, no DSP) must not match.
ich8="$test_tmp/ich8"
add_pci "$ich8" 0000:00:1b.0 0x8086 0x284b 0x040300
if run_sof "$ich8"; then
  fail "legacy ICH8 HD Audio (0x040300) does not match Intel SOF"
fi
pass "legacy ICH8 HD Audio (0x040300) does not match Intel SOF"

arc_hdmi="$test_tmp/arc-hdmi"
add_pci "$arc_hdmi" 0000:04:00.0 0x8086 0x4f90 0x040300
if run_sof "$arc_hdmi"; then
  fail "discrete Intel Arc HDMI audio (0x040300) does not match Intel SOF"
fi
pass "discrete Intel Arc HDMI audio (0x040300) does not match Intel SOF"

# SOF-capable Intel DSPs (prog-if 0x80 and class 0x040100) must match.
ptl="$test_tmp/ptl"
add_pci "$ptl" 0000:00:1f.3 0x8086 0xe428 0x040380
run_sof "$ptl" || fail "Panther Lake SOF DSP (0x040380) matches Intel SOF"
pass "Panther Lake SOF DSP (0x040380) matches Intel SOF"

dsp_only="$test_tmp/dsp-only"
add_pci "$dsp_only" 0000:00:1f.3 0x8086 0x51c8 0x040100
run_sof "$dsp_only" || fail "Intel multimedia audio DSP (0x040100) matches Intel SOF"
pass "Intel multimedia audio DSP (0x040100) matches Intel SOF"

# Non-Intel audio DSP must not match.
amd="$test_tmp/amd"
add_pci "$amd" 0000:00:08.1 0x1022 0x15e2 0x040380
if run_sof "$amd"; then
  fail "AMD audio device (0x040380) does not match Intel SOF"
fi
pass "AMD audio device (0x040380) does not match Intel SOF"

# Hardware leaf queues sof-firmware only when SOF DSP is present.
stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"
cat >"$stub_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$CALL_LOG"
SH
chmod +x "$stub_bin/omarchy-pkg-add"

call_log="$test_tmp/calls.log"
: >"$call_log"
CALL_LOG="$call_log" OMARCHY_PCI_DEVICES_PATH="$ich8" PATH="$stub_bin:$ROOT/bin:$PATH" bash -c 'source "$1"' bash "$leaf"
[[ ! -s $call_log ]] || fail "sof-firmware.sh skips legacy ICH8 HDA" "$(cat "$call_log")"
pass "sof-firmware.sh skips legacy ICH8 HDA"

: >"$call_log"
CALL_LOG="$call_log" OMARCHY_PCI_DEVICES_PATH="$ptl" PATH="$stub_bin:$ROOT/bin:$PATH" bash -c 'source "$1"' bash "$leaf"
[[ $(cat "$call_log") == "sof-firmware" ]] || fail "sof-firmware.sh queues sof-firmware on Panther Lake SOF DSP" "$(cat "$call_log")"
pass "sof-firmware.sh queues sof-firmware on Panther Lake SOF DSP"
