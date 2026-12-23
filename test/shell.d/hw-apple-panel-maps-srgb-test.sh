#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

detect="$ROOT/bin/omarchy-hw-apple-panel-maps-srgb"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

bash -n "$detect" || fail "hw-apple-panel-maps-srgb has valid syntax"
require_platform_fixtures "display firmware detection"

# firmware <name> <version bytes>: a Mac whose display controller reports it.
firmware() {
  mkdir -p "$test_tmp/$1/proc/device-tree/soc/dcp@48ae00000" "$test_tmp/$1/sys/module/appledrm/parameters"
  printf "$2" >"$test_tmp/$1/proc/device-tree/soc/dcp@48ae00000/apple,firmware-compat"
}
maps_srgb() {
  OMARCHY_PROC_ROOT="$test_tmp/$1/proc" OMARCHY_SYS_ROOT="$test_tmp/$1/sys" "$detect"
}

firmware fw27 '\0\0\0\033\0\0\0\002\0\0\0\0'
firmware fw26 '\0\0\0\032\0\0\0\006\0\0\0\002'
firmware fw14 '\0\0\0\016\0\0\0\007\0\0\0\0'
mkdir -p "$test_tmp/none/proc/device-tree" "$test_tmp/none/sys"

maps_srgb fw27 || fail "firmware 27 maps sRGB into the panel"
if maps_srgb fw26; then fail "firmware 26 leaves the panel's colors alone"; fi
if maps_srgb fw14; then fail "firmware 14 leaves the panel's colors alone"; fi
if maps_srgb none; then fail "no display firmware means no mapping"; fi
pass "sRGB mapping is detected from the display firmware version"

passthrough="$test_tmp/fw27/sys/module/appledrm/parameters/fw27_panel_p3_passthrough"
echo N >"$passthrough"
maps_srgb fw27 || fail "firmware 27 maps sRGB with the driver's pass-through off"
echo Y >"$passthrough"
if maps_srgb fw27; then fail "the driver's pass-through turns the mapping off"; fi
pass "the driver's P3 pass-through option is honored"
