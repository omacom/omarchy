echo "Install ROCm's GPU tools for AMD GPUs, so btop shows the GPU"

if ! omarchy-hw-x86 || ! omarchy-hw-pci --class 03 '1002:*'; then
  exit 0
fi

# The AUR's opencl-amd conflicts with these for good, and a failed install would hold back every later migration.
if omarchy-pkg-present opencl-amd; then
  echo "Skipped: opencl-amd is installed and conflicts with Arch's ROCm tools"
  exit 0
fi

omarchy-pkg-add rocminfo amdsmi rocm-smi-lib
