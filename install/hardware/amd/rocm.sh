# AMD's counterparts of nvidia-smi: rocminfo and amd-smi. btop 1.4.8 still
# probes the deprecated rocm-smi-lib first and prints a warning on every start,
# then falls back to amdgpu sysfs for the GPU panel.
# The HIP runtime comes with ollama-rocm, the one thing here that uses it.
if omarchy-hw-x86 && omarchy-hw-pci --class 03 '1002:*'; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add rocminfo amdsmi
fi
