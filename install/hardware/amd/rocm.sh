# btop tries ROCm SMI before its amdgpu sysfs fallback, so keep the deprecated library off new installs.
# The HIP runtime comes with ollama-rocm, the one thing here that uses it.
if omarchy-hw-x86 && omarchy-hw-pci --class 03 '1002:*'; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add rocminfo amdsmi
fi
