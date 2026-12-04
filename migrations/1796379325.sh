echo "Install ROCm's GPU tools for AMD GPUs, so btop shows the GPU"

if ! omarchy-hw-x86 || ! omarchy-hw-pci --class 03 '1002:*'; then
  exit 0
fi

omarchy-pkg-add rocminfo amdsmi rocm-smi-lib
