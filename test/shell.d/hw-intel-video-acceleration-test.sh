#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

script="$ROOT/install/hardware/intel/video-acceleration.sh"
tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

mkdir -p "$tmp_dir/bin"
call_log="$tmp_dir/calls.log"

cat >"$tmp_dir/bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf 'defer=%s %s\n' "${OMARCHY_PKG_DEFER:-}" "$*" >>"$CALL_LOG"
SH

cat >"$tmp_dir/bin/omarchy-hw-x86" <<'SH'
#!/bin/bash
[[ ${TEST_ARCH:-x86_64} == "x86_64" ]]
SH

# Ensure video-acceleration.sh never relies on lspci marketing names.
cat >"$tmp_dir/bin/lspci" <<'SH'
#!/bin/bash
echo "unexpected lspci call" >&2
exit 99
SH
chmod +x "$tmp_dir/bin"/*

run_case() {
  local description="$1" expected="$2" devices="$3" arch="${4:-x86_64}"
  rm -rf "$tmp_dir/devices"
  mkdir -p "$tmp_dir/devices"
  : >"$call_log"

  local slot=0 spec vendor device class device_dir
  for spec in $devices; do
    IFS=: read -r vendor device class <<<"$spec"
    device_dir="$tmp_dir/devices/$slot"
    mkdir -p "$device_dir"
    printf '%s\n' "$vendor" >"$device_dir/vendor"
    printf '%s\n' "$device" >"$device_dir/device"
    printf '%s\n' "$class" >"$device_dir/class"
    slot=$((slot + 1))
  done

  PATH="$tmp_dir/bin:$ROOT/bin:$PATH" \
    CALL_LOG="$call_log" \
    TEST_ARCH="$arch" \
    OMARCHY_PCI_DEVICES_PATH="$tmp_dir/devices" \
    bash -euo pipefail -c 'source "$1"' bash "$script"

  local actual
  actual=$(<"$call_log")
  [[ $actual == "$expected" ]] ||
    fail "$description" "expected: $expected"$'\n'"actual:   $actual"
  pass "$description"
}

expected_pkgs="defer=1 intel-media-driver libvpl vpl-gpu-rt libva-intel-driver"

run_case "GM45 installs both Intel VA-API drivers without lspci" \
  "$expected_pkgs" "0x8086:0x2a42:0x030000"
run_case "Ivy Bridge HD 4000 installs both Intel VA-API drivers" \
  "$expected_pkgs" "0x8086:0x0166:0x030000"
run_case "Modern Intel GPU installs both Intel VA-API drivers" \
  "$expected_pkgs" "0x8086:0xb080:0x030000"
run_case "Non-display Intel PCI device installs nothing" \
  "" "0x8086:0x2a42:0x060000"
run_case "AMD-only system installs nothing" \
  "" "0x1002:0x15e7:0x030000"
run_case "aarch64 host with PCIe Intel GPU installs nothing" \
  "" "0x8086:0x56a6:0x030000" "aarch64"
