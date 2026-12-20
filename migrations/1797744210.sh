echo "Remove deprecated rocm-smi-lib so btop stops warning on every start"

# btop 1.4.8 initializes ROCm SMI before amdgpu sysfs and prints the
# deprecation warning whenever rocm-smi-lib is installed. AMD GPU metrics
# still come from sysfs and amdsmi.
if omarchy-pkg-present rocm-smi-lib; then
  omarchy-pkg-drop rocm-smi-lib
fi
