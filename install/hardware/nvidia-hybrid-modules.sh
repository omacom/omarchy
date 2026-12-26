# Shared by NVIDIA hardware setup and the hybrid initramfs migration.
# Prints the iGPU modules that must load before NVIDIA, or nothing.

nvidia_hybrid_igpu_modules() {
  local igpu_modules="" driver device pci_devices_path
  pci_devices_path="${OMARCHY_PCI_DEVICES_PATH:-/sys/bus/pci/devices}"

  omarchy-hw-hybrid-gpu || return 0

  if omarchy-hw-pci --class 03 8086:*; then
    driver=""
    for device in "$pci_devices_path"/*; do
      [[ -r $device/vendor && -r $device/class ]] || continue
      [[ $(<"$device/vendor") == "0x8086" ]] || continue
      [[ $(<"$device/class") == 0x03* ]] || continue
      if [[ -L $device/driver ]]; then
        driver=$(basename "$(readlink -f "$device/driver")")
        break
      fi
    done
    if [[ $driver == "xe" ]]; then
      igpu_modules+="xe "
    elif [[ $driver == "i915" ]]; then
      igpu_modules+="i915 "
    else
      # The driver may not be bound yet. Prefer a module that exists for this
      # kernel so mkinitcpio does not fail on a missing name.
      if [[ -d /lib/modules/$(uname -r)/kernel/drivers/gpu/drm/xe ]]; then
        igpu_modules+="xe "
      fi
      if [[ -d /lib/modules/$(uname -r)/kernel/drivers/gpu/drm/i915 ]]; then
        igpu_modules+="i915 "
      fi
      [[ -n $igpu_modules ]] || igpu_modules+="i915 "
    fi
  fi
  omarchy-hw-pci --class 03 1002:* && igpu_modules+="amdgpu "

  printf '%s' "${igpu_modules% }"
}
