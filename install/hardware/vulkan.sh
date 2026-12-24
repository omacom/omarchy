# Install Vulkan drivers matching detected GPU hardware
# (NVIDIA Vulkan is handled by nvidia.sh via nvidia-utils; Intel Vulkan on
# x86 is owned by the ported chwd Intel GPU profile applied by
# install/hardware/intel/video-acceleration.sh, which includes vulkan-intel in
# its package plan; AMD Vulkan on x86 is owned by the ported chwd AMD GPU
# profile applied by install/hardware/amd/gpu.sh. hardware/intel/* and
# hardware/amd/* leaves are skipped on non-x86 platforms, so the Intel and AMD
# fallbacks below remain for non-x86 hosts.)

# Mesa vulkan-intel (hasvk/anv) starts at Gen7 (Ivy Bridge). The pre-Gen7 Intel
# GPU IDs below (Gen1-Gen6, Gen2-Gen4.5 companion 0380 display functions, and
# legacy PowerVR Poulsbo/Oaktrail/Cedarview/i740) are frozen since 2011;
# Cedarview shares 0x0be0/0x0be1/0x0be5 with Ponte Vecchio (xe), so those three
# are skipped by bound gma500 driver instead.
_omarchy_has_intel_vulkan_gpu() (
  shopt -s nullglob
  for device in "${OMARCHY_PCI_DEVICES_PATH:-/sys/bus/pci/devices}"/*; do
    [[ -r $device/vendor && -r $device/device && -r $device/class ]] || continue
    vendor=$(<"$device/vendor")
    class=$(<"$device/class")
    [[ ${vendor,,} == "0x8086" && ${class,,} == 0x03* ]] || continue
    if [[ -L $device/driver ]] && driver=$(readlink "$device/driver" 2>/dev/null) && [[ ${driver##*/} == "gma500" ]]; then
      continue
    fi
    dev_id=$(<"$device/device")
    dev_id=${dev_id,,}
    dev_id=${dev_id#0x}
    case $dev_id in
      7800 | 1240 | 7121 | 7123 | 7125 | 7126 | 7128 | 712a | 1132 | \
      3577 | 2562 | 3582 | 358e | 2572 | \
      2582 | 258a | 2592 | 2772 | 2776 | 2782 | 2792 | 27a2 | 27a6 | 27ae | \
      29b2 | 29b3 | 29c2 | 29c3 | 29d2 | 29d3 | a001 | a002 | a011 | a012 | \
      2972 | 2973 | 2982 | 2983 | 2992 | 2993 | 29a2 | 29a3 | 2a02 | 2a03 | 2a12 | 2a13 | \
      2a42 | 2a43 | 2e02 | 2e03 | 2e12 | 2e13 | 2e22 | 2e23 | 2e32 | 2e33 | 2e42 | 2e43 | 2e92 | 2e93 | \
      0042 | 0046 | 004a | \
      0102 | 0106 | 010a | 0112 | 0116 | 0122 | 0126 | \
      0be[2346-9a-f] | 8108 | 8109 | 2e5b | 080d | 08cf | 410[0-9a-f] | 8182)
        continue
        ;;
    esac
    return 0
  done
  return 1
)

PACKAGES=()

if ! omarchy-hw-x86 && _omarchy_has_intel_vulkan_gpu; then
  PACKAGES+=(vulkan-intel)
fi
unset -f _omarchy_has_intel_vulkan_gpu
if omarchy-hw-pci --class 03 1002:* && ! omarchy-hw-x86; then
  PACKAGES+=(vulkan-radeon)
fi
if omarchy-hw-pci --class 03 106b:*; then
  PACKAGES+=(vulkan-asahi)
fi

# Adreno GPUs are platform devices, so lspci never sees them.
if omarchy-hw-aarch64-qualcomm; then
  PACKAGES+=(vulkan-freedreno)
fi

# Mali GPUs (panthor/panfrost) are platform or ACPI devices, not PCI devices.
if omarchy-hw-aarch64; then
  has_mali=false
  for drm_driver in "${OMARCHY_DRM_DEVICES:-/sys/class/drm}"/*/device/driver; do
    [[ -L $drm_driver ]] || continue
    case $(readlink "$drm_driver") in
      */panthor | */panfrost)
        has_mali=true
        break
        ;;
    esac
  done
  if [[ $has_mali == "false" ]]; then
    for acpi_gpu in "${OMARCHY_ACPI_DEVICES:-/sys/bus/acpi/devices}"/CIXH5000:*; do
      [[ -e $acpi_gpu ]] || continue
      acpi_status=15
      [[ -r $acpi_gpu/status ]] && acpi_status=$(<"$acpi_gpu/status")
      if [[ $acpi_status =~ ^[0-9]+$ ]] && (( (acpi_status & 3) == 3 )); then
        has_mali=true
        break
      fi
    done
  fi
  if [[ $has_mali == "true" ]]; then
    PACKAGES+=(vulkan-panfrost)
  fi
fi

if (( ${#PACKAGES[@]} > 0 )); then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add "${PACKAGES[@]}"
fi
