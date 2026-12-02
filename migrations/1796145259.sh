echo "Install ROCm compute runtime and SMI tools for AMD GPUs"

if ! omarchy-hw-x86 || ! omarchy-hw-pci --class 03 1002:*; then
  exit 0
fi

packages=(rocm-hip-runtime amdsmi)
omarchy-pkg-add "${packages[@]}"
