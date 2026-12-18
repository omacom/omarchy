#!/bin/bash
#
# An NVIDIA eGPU that drives a monitor is put first in AQ_DRM_DEVICES, so
# Hyprland renders on it instead of rendering on the iGPU and copying every
# frame over Thunderbolt. The real detector, session environment and nvidia.lua
# run against a fake sysfs; only Hyprland's hl.env is captured.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
require_command lua

detector="$ROOT/bin/omarchy-hw-nvidia-egpu-drm-devices"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT
export OMARCHY_PCI_DEVICES_PATH="$tmp_dir/devices" OMARCHY_DRM_CLASS_PATH="$tmp_dir/drm"
export OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH"
# A session already pinned to a GPU would skip the detector.
unset AQ_DRM_DEVICES

reset_sysfs() {
  rm -rf "$tmp_dir/devices" "$tmp_dir/drm"
  mkdir -p "$tmp_dir/devices" "$tmp_dir/drm"
}

# pci_device <slot> <vendor> <device> <class> [boot_vga|-] [removable]
pci_device() {
  local dir="$tmp_dir/devices/$1"
  mkdir -p "$dir"
  printf '%s\n' "$2" >"$dir/vendor"
  printf '%s\n' "$3" >"$dir/device"
  printf '%s\n' "$4" >"$dir/class"
  if [[ -n ${5:-} && $5 != "-" ]]; then
    printf '%s\n' "$5" >"$dir/boot_vga"
  fi
  if [[ -n ${6:-} ]]; then
    printf '%s\n' "$6" >"$dir/removable"
  fi
}

# drm_card <cardN> <pci slot|-> [connector=status ...]
# Like sysfs, the card's device links to its PCI device and each connector is
# a cardN-<name> sibling with a status file. "-" gives a card whose device is
# not a PCI GPU, the way simpledrm hangs off a platform framebuffer device.
drm_card() {
  local card="$1" slot="$2"
  shift 2
  mkdir -p "$tmp_dir/drm/$card"
  if [[ $slot == "-" ]]; then
    mkdir -p "$tmp_dir/drm/$card/device"
  else
    ln -s "$tmp_dir/devices/$slot" "$tmp_dir/drm/$card/device"
  fi
  local connector
  for connector in "$@"; do
    mkdir -p "$tmp_dir/drm/$card-${connector%=*}"
    printf '%s\n' "${connector#*=}" >"$tmp_dir/drm/$card-${connector%=*}/status"
  done
}

intel_igpu() {
  pci_device 0000:00:02.0 0x8086 0x46a6 0x030000 1
}

nvidia_egpu() {
  pci_device 0000:52:00.0 0x10de 0x2504 0x030000 0 removable
}

assert_devices() {
  local description="$1" expected="$2" actual status=0
  actual=$("$detector") || status=$?
  (( status == 0 )) || fail "$description" "expected exit 0, got $status"
  [[ $actual == "$expected" ]] || fail "$description" "expected '$expected', got '$actual'"
  pass "$description"
}

assert_no_devices() {
  local description="$1" actual status=0
  actual=$("$detector") || status=$?
  (( status == 1 )) || fail "$description" "expected exit 1, got $status"
  [[ -z $actual ]] || fail "$description" "expected no output, got '$actual'"
  pass "$description"
}

reset_sysfs
intel_igpu
nvidia_egpu
drm_card card1 0000:52:00.0 HDMI-A-1=connected DP-1=connected DP-2=disconnected
drm_card card2 0000:00:02.0 eDP-1=connected HDMI-A-2=disconnected
assert_devices "eGPU driving monitors renders first, iGPU kept for its panel" "/dev/dri/card1:/dev/dri/card2"

reset_sysfs
intel_igpu
nvidia_egpu
drm_card card1 0000:00:02.0 eDP-1=connected
drm_card card2 0000:52:00.0 DP-1=connected
assert_devices "eGPU goes first whatever its card number" "/dev/dri/card2:/dev/dri/card1"

reset_sysfs
nvidia_egpu
drm_card card0 0000:52:00.0 DP-1=connected
assert_devices "eGPU alone is listed without a trailing separator" "/dev/dri/card0"

reset_sysfs
intel_igpu
nvidia_egpu
drm_card card0 - Unknown-1=connected
drm_card card1 0000:52:00.0 DP-1=connected
drm_card card2 0000:00:02.0 eDP-1=connected
assert_devices "firmware framebuffer cards are left out" "/dev/dri/card1:/dev/dri/card2"

reset_sysfs
intel_igpu
nvidia_egpu
drm_card card1 0000:52:00.0 HDMI-A-1=disconnected DP-1=disconnected
drm_card card2 0000:00:02.0 eDP-1=connected
assert_no_devices "eGPU without a connected monitor leaves the iGPU rendering"

reset_sysfs
intel_igpu
pci_device 0000:01:00.0 0x10de 0x2504 0x030000 0 fixed
drm_card card1 0000:01:00.0 HDMI-A-1=connected
drm_card card2 0000:00:02.0 eDP-1=connected
assert_no_devices "internal NVIDIA dGPU driving a monitor is left alone"

reset_sysfs
intel_igpu
pci_device 0000:01:00.0 0x10de 0x2504 0x030000 0
drm_card card1 0000:01:00.0 HDMI-A-1=connected
drm_card card2 0000:00:02.0 eDP-1=connected
assert_no_devices "NVIDIA GPU without a removable attribute is left alone"

reset_sysfs
intel_igpu
drm_card card1 0000:00:02.0 eDP-1=connected
assert_no_devices "no NVIDIA GPU leaves the iGPU rendering"

# --without-egpu lists the GPUs a session can use while an eGPU is removed.
reset_sysfs
intel_igpu
nvidia_egpu
drm_card card1 0000:52:00.0 HDMI-A-1=disconnected
drm_card card2 0000:00:02.0 eDP-1=connected
[[ $("$detector" --without-egpu) == /dev/dri/card2 ]] || fail "--without-egpu lists every GPU but the eGPU, monitor or not"
reset_sysfs
nvidia_egpu
drm_card card0 0000:52:00.0 DP-1=connected
! "$detector" --without-egpu >/dev/null || fail "--without-egpu fails when nothing else could render"
reset_sysfs
intel_igpu
drm_card card1 0000:00:02.0 eDP-1=connected
! "$detector" --without-egpu >/dev/null || fail "--without-egpu fails without an eGPU"
# A session without the eGPU hides NVIDIA's drivers, so another NVIDIA GPU
# (a laptop's own, in discrete-only mode) couldn't draw it.
reset_sysfs
nvidia_egpu
drm_card card0 0000:52:00.0 DP-1=connected
pci_device 0000:01:00.0 0x10de 0x2520 0x030000 1 fixed
drm_card card1 0000:01:00.0 eDP-1=connected
! "$detector" --without-egpu >/dev/null || fail "--without-egpu fails when another NVIDIA GPU would be left"
pass "--without-egpu leaves the eGPU out, and fails when that leaves nothing, changes nothing, or leaves an NVIDIA GPU"

# The session environment is built before Hyprland starts: source the real
# default/uwsm/default, then run the real nvidia.lua in what it exported. Only
# the unrelated login checks it makes are stubbed, and Hyprland's hl.env is
# captured.
mock_bin="$tmp_dir/mock-bin"
mkdir -p "$mock_bin"
for stub in omarchy-hw-amd-gfx6-8 omarchy-hibernation-encrypted omarchy-system-tiny; do
  printf '#!/bin/bash\nexit 1\n' >"$mock_bin/$stub"
done
chmod +x "$mock_bin"/*

session_env() {
  env -i HOME="$tmp_dir" PATH="$mock_bin:$ROOT/bin:/usr/bin:/bin" ROOT="$ROOT" OMARCHY_PATH="$ROOT" \
    OMARCHY_PCI_DEVICES_PATH="$OMARCHY_PCI_DEVICES_PATH" OMARCHY_DRM_CLASS_PATH="$OMARCHY_DRM_CLASS_PATH" \
    ${PRESET_AQ_DRM_DEVICES:+AQ_DRM_DEVICES="$PRESET_AQ_DRM_DEVICES"} ${USER_AQ_DRM_DEVICES:+USER_AQ_DRM_DEVICES="$USER_AQ_DRM_DEVICES"} \
    bash -c '. "$1/default/uwsm/default"; [ -n "${USER_AQ_DRM_DEVICES:-}" ] && export AQ_DRM_DEVICES="$USER_AQ_DRM_DEVICES"; shift; "$@"' \
    _ "$ROOT" "$@"
}

lua_env() {
  session_env lua - <<'LUA'
package.path = os.getenv("ROOT") .. "/?.lua;" .. package.path
require("default.hypr.helpers")
local env = {}
hl = { env = function(key, value) env[key] = value end }
require("default.hypr.nvidia")
print(table.concat({
  os.getenv("AQ_DRM_DEVICES") or "-",
  env.NVD_BACKEND or "-",
  env.LIBVA_DRIVER_NAME or "-",
  env.__GLX_VENDOR_LIBRARY_NAME or "-",
}, " "))
LUA
}

assert_lua_env() {
  local description="$1" expected="$2" actual
  actual=$(lua_env)
  [[ $actual == "$expected" ]] || fail "$description" "expected '$expected', got '$actual'"
  pass "$description"
}

reset_sysfs
intel_igpu
nvidia_egpu
drm_card card1 0000:52:00.0 HDMI-A-1=connected
drm_card card2 0000:00:02.0 eDP-1=connected
assert_lua_env "the session renders on the eGPU with NVIDIA's VA-API/GLX to match" \
  "/dev/dri/card1:/dev/dri/card2 direct nvidia nvidia"

PRESET_AQ_DRM_DEVICES=/dev/dri/card2 assert_lua_env "an AQ_DRM_DEVICES set before login is left alone" \
  "/dev/dri/card2 direct - -"

USER_AQ_DRM_DEVICES=/dev/dri/card2 assert_lua_env "an AQ_DRM_DEVICES from the user's env.d wins, without NVIDIA's env" \
  "/dev/dri/card2 direct - -"

# The switch to draw on the laptop's GPU, run as the user would, is read at
# the next login: no eGPU-first device list, no NVIDIA VA-API/GLX for every app.
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/omarchy-notification-send"
chmod +x "$mock_bin/omarchy-notification-send"
render() {
  HOME="$tmp_dir" PATH="$mock_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-device-egpu-render" "$@"
}
render laptop >/dev/null
assert_lua_env "omarchy device egpu render laptop keeps the desktop on the integrated GPU" \
  "- direct - -"
[[ $(render status) == *"Next login: the laptop's GPU"* ]] ||
  fail "status reports the laptop's GPU for the next login" "$(render status)"
render egpu >/dev/null
assert_lua_env "omarchy device egpu render egpu goes back to the eGPU" \
  "/dev/dri/card1:/dev/dri/card2 direct nvidia nvidia"

reset_sysfs
intel_igpu
nvidia_egpu
drm_card card1 0000:00:02.0 eDP-1=connected
drm_card card2 0000:52:00.0 DP-1=connected
assert_lua_env "the eGPU is found again when the cards are numbered the other way" \
  "/dev/dri/card2:/dev/dri/card1 direct nvidia nvidia"

# While the eGPU is being removed, the session starts without it at all.
mkdir -p "$tmp_dir/.local/state/omarchy/toggles"
: >"$tmp_dir/.local/state/omarchy/toggles/egpu-leaving"
assert_lua_env "an eGPU marked as leaving is kept out of the session" \
  "/dev/dri/card1 direct - -"
[[ $(session_env bash -c 'echo "${VK_LOADER_DRIVERS_DISABLE:-}"') == "*nvidia*" ]] ||
  fail "apps can't open the leaving eGPU through NVIDIA's Vulkan driver"
rm "$tmp_dir/.local/state/omarchy/toggles/egpu-leaving"
[[ -z $(session_env bash -c 'echo "${VK_LOADER_DRIVERS_DISABLE:-}"') ]] ||
  fail "NVIDIA's Vulkan driver is only hidden while the eGPU is leaving"

reset_sysfs
intel_igpu
nvidia_egpu
drm_card card1 0000:52:00.0 HDMI-A-1=disconnected
drm_card card2 0000:00:02.0 eDP-1=connected
assert_lua_env "an eGPU without a monitor keeps the iGPU env" "- direct - -"

reset_sysfs
intel_igpu
drm_card card1 0000:00:02.0 eDP-1=connected
assert_lua_env "a machine without an eGPU gets no AQ_DRM_DEVICES" "- - - -"

# sysfs reads can block on a wedged device; the login must not wait on them.
printf '#!/bin/bash\nsleep 30\necho /dev/dri/card9\n' >"$mock_bin/omarchy-hw-nvidia-egpu-drm-devices"
chmod +x "$mock_bin/omarchy-hw-nvidia-egpu-drm-devices"
start=$SECONDS
actual=$(session_env bash -c 'echo "${AQ_DRM_DEVICES:--}"')
(( SECONDS - start < 10 )) || fail "a stalled detector holds the login up"
[[ $actual == "-" ]] || fail "a stalled detector sets nothing" "got '$actual'"
pass "a stalled detector is given up on without delaying the login"
