#!/bin/bash

set -euo pipefail

# shellcheck disable=SC1091 # resolved relative to the test file at runtime
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

devices_dir="$tmp_dir/devices"
etc_dir="$tmp_dir/etc"
queue_file="$tmp_dir/queue"
lspci_log="$tmp_dir/lspci.log"
stub_bin="$tmp_dir/bin"

mkdir -p "$stub_bin"
cat >"$stub_bin/lspci" <<'SH'
#!/bin/bash
printf 'lspci %s\n' "$*" >>"$TEST_LSPCI_LOG"
exit 1
SH
chmod +x "$stub_bin/lspci"

reset_pci() {
  rm -rf "$devices_dir" "$tmp_dir/drivers"
  mkdir -p "$devices_dir" "$tmp_dir/drivers"
}

add_pci() {
  local slot=$1 vendor=$2 device=$3 class=$4 driver=${5:-}
  mkdir -p "$devices_dir/$slot"
  printf '%s\n' "$vendor" >"$devices_dir/$slot/vendor"
  printf '%s\n' "$device" >"$devices_dir/$slot/device"
  printf '%s\n' "$class" >"$devices_dir/$slot/class"
  if [[ -n $driver ]]; then
    mkdir -p "$tmp_dir/drivers/$driver"
    ln -s "$tmp_dir/drivers/$driver" "$devices_dir/$slot/driver"
  fi
}

write_pci_devices() {
  local index=0 spec slot
  reset_pci
  for spec in "$@"; do
    slot=$(printf '0000:%02x:00.0' "$index")
    add_pci "$slot" "${spec%%:*}" "$(cut -d: -f2 <<<"$spec")" "${spec##*:}"
    index=$((index + 1))
  done
}

plan_intel() {
  env PATH="$stub_bin:$ROOT/bin:$PATH" \
    OMARCHY_PCI_DEVICES_PATH="$devices_dir" \
    OMARCHY_GPU_PROFILE_ETC_DIR="$etc_dir" \
    TEST_LSPCI_LOG="$lspci_log" \
    bash -c 'source "$1"; omarchy_gpu_profile_plan intel' bash "$ROOT/install/helpers/gpu-profiles.sh"
}

assert_plan_field() {
  local description=$1 plan=$2 field=$3 expected=$4 actual

  actual=$(awk -v field="$field" '
    $1 == field { sub(/^[^ ]*[ ]?/, ""); print; found = 1; exit }
    END { if (!found) exit 1 }
  ' <<<"$plan") || fail "$description" "missing plan field '$field':"$'\n'"$plan"
  [[ $actual == "$expected" ]] ||
    fail "$description" "expected $field [${expected@Q}], got [${actual@Q}]"$'\n'"plan:"$'\n'"$plan"
  pass "$description"
}

run_apply() {
  : >"$queue_file"
  env PATH="$stub_bin:$ROOT/bin:$PATH" \
    OMARCHY_PCI_DEVICES_PATH="$devices_dir" \
    OMARCHY_GPU_PROFILE_ETC_DIR="$etc_dir" \
    OMARCHY_PKG_DEFER=1 \
    OMARCHY_PKG_QUEUE_FILE="$queue_file" \
    TEST_LSPCI_LOG="$lspci_log" \
    bash -c 'source "$1"' bash "$ROOT/install/hardware/intel/video-acceleration.sh"
}

assert_queue() {
  local description=$1 expected=$2 actual

  actual=$(tr '\n' ' ' <"$queue_file")
  actual=${actual% }
  [[ $actual == "$expected" ]] ||
    fail "$description" "expected queue [${expected@Q}], got [${actual@Q}]"
  pass "$description"
}

env_file="$etc_dir/environment.d/30-omarchy-intel-opencl.conf"

# Arc A380 (8086:56a5): iHD plus oneVPL, Mesa/Vulkan/firmware/gstreamer, and
# Rusticl/OpenCL because no NVIDIA display device is present.
reset_pci
add_pci 0000:86:00.0 0x8086 0x56a5 0x030000
plan=$(plan_intel)
assert_plan_field "Arc A380 is detected with iHD" "$plan" present 1
assert_plan_field "Arc A380 device reports iHD" "$plan" devices \
  "0000:86:00.0=0x8086:0x56a5(intel-media-driver)"
assert_plan_field "Arc A380 selects iHD" "$plan" vaapi_drivers intel-media-driver
assert_plan_field "Arc A380 selects oneVPL for newer iHD" "$plan" media_runtimes "libvpl vpl-gpu-rt"
assert_plan_field "Arc A380 gets vulkan-intel" "$plan" vulkan_driver vulkan-intel
assert_plan_field "Arc A380 without NVIDIA enables Intel OpenCL" "$plan" opencl_enabled 1
assert_plan_field "Arc A380 enables the managed Rusticl environment" "$plan" opencl_env 1
assert_plan_field "Arc A380 package plan" "$plan" packages \
  "mesa vulkan-intel gst-plugin-va linux-firmware-intel intel-media-driver libvpl vpl-gpu-rt opencl-mesa"
run_apply
assert_queue "Arc A380 apply queues the complete profile once" \
  "mesa vulkan-intel gst-plugin-va linux-firmware-intel intel-media-driver libvpl vpl-gpu-rt opencl-mesa"
[[ -f $env_file ]] || fail "Arc A380 apply writes the managed Rusticl environment file"
grep -qxF 'RUSTICL_ENABLE=iris' "$env_file" ||
  fail "the managed environment file sets RUSTICL_ENABLE=iris" "$(cat "$env_file")"
[[ $(grep -c '^RUSTICL_ENABLE=' "$env_file") == 1 ]] ||
  fail "the managed environment file has one RUSTICL_ENABLE line"
[[ $(stat -c '%a' "$env_file") == 644 ]] ||
  fail "the managed environment file is mode 0644" "$(stat -c '%a' "$env_file")"
pass "Arc A380 apply writes the managed Rusticl environment file"

# Broadwell uses the legacy Intel Media SDK path rather than oneVPL.
write_pci_devices 0x8086:0x1616:0x030000
plan=$(plan_intel)
assert_plan_field "Broadwell selects iHD" "$plan" vaapi_drivers intel-media-driver
assert_plan_field "Broadwell selects intel-media-sdk" "$plan" media_runtimes intel-media-sdk
assert_plan_field "Broadwell package plan" "$plan" packages \
  "mesa vulkan-intel gst-plugin-va linux-firmware-intel intel-media-driver intel-media-sdk opencl-mesa"

# Haswell uses i965, supports Vulkan (hasvk), and does not select a media runtime.
write_pci_devices 0x8086:0x0416:0x030000
plan=$(plan_intel)
assert_plan_field "Haswell selects i965" "$plan" vaapi_drivers libva-intel-driver
assert_plan_field "Haswell has no iHD media runtime" "$plan" media_runtimes ""
assert_plan_field "Haswell gets vulkan-intel" "$plan" vulkan_driver vulkan-intel
assert_plan_field "Haswell does not force the Iris Rusticl environment" "$plan" opencl_env 0
assert_plan_field "Haswell package plan" "$plan" packages \
  "mesa vulkan-intel gst-plugin-va linux-firmware-intel libva-intel-driver opencl-mesa"

# GM45 and 4 Series are i965 only and pre-Gen7, so no Vulkan package.
write_pci_devices 0x8086:0x2a42:0x030000
plan=$(plan_intel)
assert_plan_field "GM45 selects i965" "$plan" vaapi_drivers libva-intel-driver
assert_plan_field "GM45 has no Vulkan driver" "$plan" vulkan_driver ""
assert_plan_field "GM45 does not force the Iris Rusticl environment" "$plan" opencl_env 0
assert_plan_field "GM45 package plan" "$plan" packages \
  "mesa gst-plugin-va linux-firmware-intel libva-intel-driver opencl-mesa"

# CherryView/Braswell is i965 only even though its ID appears in the public
# Media SDK ID set: an i965 device must not pull an iHD-only media runtime.
write_pci_devices 0x8086:0x22b1:0x030000
plan=$(plan_intel)
assert_plan_field "Braswell selects i965" "$plan" vaapi_drivers libva-intel-driver
assert_plan_field "Braswell has no media runtime" "$plan" media_runtimes ""
assert_plan_field "Braswell package plan excludes iHD media packages" "$plan" packages \
  "mesa vulkan-intel gst-plugin-va linux-firmware-intel libva-intel-driver opencl-mesa"

# Pre-GM45 chipset graphics skip VAAPI, media runtimes and Vulkan while still
# getting Mesa/firmware and the general Intel OpenCL path.
write_pci_devices 0x8086:0x27a2:0x030000
plan=$(plan_intel)
assert_plan_field "945GM is present" "$plan" present 1
assert_plan_field "945GM skips VAAPI" "$plan" vaapi_drivers ""
assert_plan_field "945GM skips media runtimes" "$plan" media_runtimes ""
assert_plan_field "945GM skips Vulkan" "$plan" vulkan_driver ""
assert_plan_field "945GM does not force the Iris Rusticl environment" "$plan" opencl_env 0
assert_plan_field "945GM package plan" "$plan" packages \
  "mesa linux-firmware-intel opencl-mesa"

# Multi-Intel: Haswell iGPU plus Arc needs both VAAPI drivers; the display iGPU
# still drives VAAPI, so dropping i965 would regress hybrid Haswell+Arc.
write_pci_devices 0x8086:0x0416:0x030000 0x8086:0x56a5:0x030000
plan=$(plan_intel)
assert_plan_field "Haswell plus Arc selects both VAAPI drivers" "$plan" vaapi_drivers \
  "intel-media-driver libva-intel-driver"
assert_plan_field "Haswell plus Arc selects oneVPL" "$plan" media_runtimes "libvpl vpl-gpu-rt"
assert_plan_field "Haswell plus Arc package plan" "$plan" packages \
  "mesa vulkan-intel gst-plugin-va linux-firmware-intel intel-media-driver libva-intel-driver libvpl vpl-gpu-rt opencl-mesa"

# Multi-Intel: two iHD GPUs (Arrow Lake iGPU + Arc) keep a single iHD package
# and report both devices distinctly.
reset_pci
add_pci 0000:00:02.0 0x8086 0x7d67 0x030000
add_pci 0000:86:00.0 0x8086 0x56a5 0x030000
plan=$(plan_intel)
assert_plan_field "iGPU plus Arc selects iHD once" "$plan" vaapi_drivers intel-media-driver
assert_plan_field "iGPU plus Arc lists both devices" "$plan" devices \
  "0000:00:02.0=0x8086:0x7d67(intel-media-driver) 0000:86:00.0=0x8086:0x56a5(intel-media-driver)"
assert_plan_field "iGPU plus Arc package plan" "$plan" packages \
  "mesa vulkan-intel gst-plugin-va linux-firmware-intel intel-media-driver libvpl vpl-gpu-rt opencl-mesa"

# Intel plus NVIDIA display: the NVIDIA OpenCL path owns OpenCL, so no
# opencl-mesa is planned and the managed Rusticl file is removed if stale.
mkdir -p "$etc_dir/environment.d"
printf 'RUSTICL_ENABLE=iris\n' >"$env_file"
printf 'external config\n' >"$etc_dir/environment.d/30-opencl.conf"
write_pci_devices 0x8086:0x4626:0x030000 0x10de:0x1f99:0x030200
plan=$(plan_intel)
assert_plan_field "Intel plus NVIDIA reports NVIDIA display" "$plan" nvidia_display 1
assert_plan_field "Intel plus NVIDIA disables Intel OpenCL" "$plan" opencl_enabled 0
assert_plan_field "Intel plus NVIDIA leaves the Rusticl environment off" "$plan" opencl_env 0
assert_plan_field "Intel plus NVIDIA package plan omits opencl-mesa" "$plan" packages \
  "mesa vulkan-intel gst-plugin-va linux-firmware-intel intel-media-driver libvpl vpl-gpu-rt"
run_apply
assert_queue "Intel plus NVIDIA apply omits opencl-mesa" \
  "mesa vulkan-intel gst-plugin-va linux-firmware-intel intel-media-driver libvpl vpl-gpu-rt"
[[ ! -e $env_file ]] || fail "Intel plus NVIDIA apply removes the stale managed OpenCL file"
[[ -f $etc_dir/environment.d/30-opencl.conf ]] ||
  fail "the profile does not remove another project's OpenCL environment file"
pass "Intel plus NVIDIA apply removes the stale managed OpenCL file"

# Intel plus AMD display: keep opencl-mesa, but do not force RUSTICL_ENABLE=iris,
# which would override Mesa's global Rusticl driver selection for radeonsi.
mkdir -p "$etc_dir/environment.d"
printf 'RUSTICL_ENABLE=iris\n' >"$env_file"
write_pci_devices 0x8086:0x56a5:0x030000 0x1002:0x744c:0x030000
plan=$(plan_intel)
assert_plan_field "Intel plus AMD reports AMD display" "$plan" amd_display 1
assert_plan_field "Intel plus AMD still plans OpenCL" "$plan" opencl_enabled 1
assert_plan_field "Intel plus AMD does not force the Iris Rusticl environment" "$plan" opencl_env 0
assert_plan_field "Intel plus AMD package plan keeps opencl-mesa" "$plan" packages \
  "mesa vulkan-intel gst-plugin-va linux-firmware-intel intel-media-driver libvpl vpl-gpu-rt opencl-mesa"
run_apply
assert_queue "Intel plus AMD apply queues the complete profile once" \
  "mesa vulkan-intel gst-plugin-va linux-firmware-intel intel-media-driver libvpl vpl-gpu-rt opencl-mesa"
[[ ! -e $env_file ]] || fail "Intel plus AMD apply removes the stale forced Rusticl file"
pass "Intel plus AMD keeps opencl-mesa without forcing RUSTICL_ENABLE=iris"

# No Intel GPU: AMD-only, NVIDIA-only, and empty PCI spaces are no-ops.
for spec in "0x1002:0x744c:0x030000" "0x10de:0x2bb4:0x030000" ""; do
  if [[ -n $spec ]]; then
    write_pci_devices "$spec"
    label=$spec
  else
    reset_pci
    label="empty PCI space"
  fi
  rm -rf "$etc_dir"
  plan=$(plan_intel)
  assert_plan_field "no Intel GPU ($label) is absent" "$plan" present 0
  assert_plan_field "no Intel GPU ($label) has no packages" "$plan" packages ""
  assert_plan_field "no Intel GPU ($label) leaves OpenCL off" "$plan" opencl_enabled 0
  run_apply
  assert_queue "no Intel GPU ($label) queues nothing" ""
  [[ ! -e $env_file ]] || fail "no Intel GPU ($label) writes no environment file"
done
pass "no Intel GPU is a no-op"

# Idempotent managed config writes: a second apply with the same hardware does
# not rewrite the file, and a modified file is repaired to one managed copy.
reset_pci
add_pci 0000:86:00.0 0x8086 0x56a5 0x030000
run_apply
first_inode=$(stat -c '%i' "$env_file")
run_apply
[[ $(stat -c '%i' "$env_file") == "$first_inode" ]] ||
  fail "a second identical apply does not rewrite the managed environment file"
[[ $(grep -c '^RUSTICL_ENABLE=' "$env_file") == 1 ]] ||
  fail "repeated applies keep one RUSTICL_ENABLE line"
printf 'RUSTICL_ENABLE=old\nRUSTICL_ENABLE=old\n' >"$env_file"
run_apply
[[ $(grep -c '^RUSTICL_ENABLE=' "$env_file") == 1 ]] ||
  fail "an edited managed environment file is repaired to one line"
grep -qxF 'RUSTICL_ENABLE=iris' "$env_file" ||
  fail "a repaired managed environment file sets RUSTICL_ENABLE=iris"
pass "managed OpenCL config writes are idempotent and repair drift"

# Vulkan edge cases preserved from the old vulkan.sh Intel detector: pre-Gen7
# chips skip vulkan-intel, gma500-bound Cedarview is excluded, and Ponte
# Vecchio (sharing 0x0be1 with Cedarview) still gets vulkan-intel.
reset_pci
add_pci 0000:00:02.0 0x8086 0x0126 0x030000 i915
plan=$(plan_intel)
assert_plan_field "Sandy Bridge skips vulkan-intel" "$plan" vulkan_driver ""

reset_pci
add_pci 0000:00:02.0 0x8086 0x0046 0x030000 i915
plan=$(plan_intel)
assert_plan_field "Ironlake skips vulkan-intel" "$plan" vulkan_driver ""

reset_pci
add_pci 0000:00:02.0 0x8086 0x0be1 0x030000 gma500
plan=$(plan_intel)
assert_plan_field "gma500-bound Cedarview skips vulkan-intel" "$plan" vulkan_driver ""

reset_pci
add_pci 0000:00:02.0 0x8086 0x0be2 0x030000
plan=$(plan_intel)
assert_plan_field "unbound Cedarview skips vulkan-intel" "$plan" vulkan_driver ""

reset_pci
add_pci 0000:03:00.0 0x8086 0x0be1 0x038000 xe
plan=$(plan_intel)
assert_plan_field "Ponte Vecchio gets vulkan-intel" "$plan" vulkan_driver vulkan-intel

reset_pci
add_pci 0000:00:02.0 0x8086 0x0166 0x030000 i915
plan=$(plan_intel)
assert_plan_field "Ivy Bridge gets vulkan-intel" "$plan" vulkan_driver vulkan-intel
pass "Intel Vulkan generation detection is preserved"

[[ ! -e $lspci_log ]] || fail "the Intel profile never invokes lspci" "$(cat "$lspci_log")"
pass "the Intel profile never invokes lspci"
