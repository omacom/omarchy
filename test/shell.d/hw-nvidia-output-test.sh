#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

detector="$ROOT/bin/omarchy-hw-nvidia-output"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# fake_drm <root> <card> <vendor> <connector>=<status>...
fake_drm() {
  local root="$1" card="$2" vendor="$3" connector
  shift 3
  mkdir -p "$root/$card/device"
  printf '%s\n' "$vendor" >"$root/$card/device/vendor"
  for connector in "$@"; do
    mkdir -p "$root/$card-${connector%%=*}"
    printf '%s\n' "${connector#*=}" >"$root/$card-${connector%%=*}/status"
  done
}

# A hybrid laptop with only its panel lit: the iGPU drives it.
fake_drm "$test_tmp/panel" card1 0x8086 eDP-1=connected
fake_drm "$test_tmp/panel" card2 0x10de HDMI-A-1=disconnected DP-1=disconnected
! OMARCHY_DRM_PATH="$test_tmp/panel" "$detector" ||
  fail "a hybrid laptop with only its iGPU panel connected has no NVIDIA output"

# The same laptop with a monitor on the HDMI port, wired to NVIDIA.
fake_drm "$test_tmp/external" card1 0x8086 eDP-1=connected
fake_drm "$test_tmp/external" card2 0x10de HDMI-A-1=connected DP-1=disconnected
OMARCHY_DRM_PATH="$test_tmp/external" "$detector" ||
  fail "a monitor on a hybrid laptop's NVIDIA HDMI port is an NVIDIA output"

# A desktop with its monitor on the NVIDIA card.
fake_drm "$test_tmp/desktop" card0 0x10de DP-1=connected DP-2=disconnected
OMARCHY_DRM_PATH="$test_tmp/desktop" "$detector" ||
  fail "a desktop monitor on the NVIDIA card is an NVIDIA output"

# No GPU exposes connectors.
mkdir -p "$test_tmp/empty"
! OMARCHY_DRM_PATH="$test_tmp/empty" "$detector" ||
  fail "no connectors means no NVIDIA output"

pass "NVIDIA output detection follows the GPU each connected monitor is wired to"
