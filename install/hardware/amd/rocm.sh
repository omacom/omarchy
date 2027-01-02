# AMD's counterparts of nvidia-smi: rocminfo, amd-smi, and rocm-smi-lib, which btop's GPU panel reads AMD cards through.
# The HIP runtime comes with ollama-rocm, the one thing here that uses it.
#
# ROCm KFD, amd-smi and rocm-smi-lib only work with the amdgpu kernel driver.
# Skip when every AMD display controller is bound to the legacy radeon driver
# (pre-GCN cards and GCN 1.0/1.1 cards kept on radeon), while still matching
# unbound cards such as a nomodeset install.
_omarchy_has_amdgpu_capable_gpu() (
  shopt -s nullglob
  local device vendor class driver
  for device in "${OMARCHY_PCI_DEVICES_PATH:-/sys/bus/pci/devices}"/*; do
    [[ -r $device/vendor && -r $device/device && -r $device/class ]] || continue
    vendor=$(<"$device/vendor")
    class=$(<"$device/class")
    [[ ${vendor,,} == "0x1002" && ${class,,} == 0x03* ]] || continue
    if [[ -L $device/driver ]] && driver=$(readlink "$device/driver" 2>/dev/null) && [[ ${driver##*/} == "radeon" ]]; then
      continue
    fi
    return 0
  done
  return 1
)

if omarchy-hw-x86 && _omarchy_has_amdgpu_capable_gpu; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add rocminfo amdsmi rocm-smi-lib
fi
unset -f _omarchy_has_amdgpu_capable_gpu
