echo "Install ROCm's GPU tools for AMD GPUs, so btop shows the GPU"

if ! omarchy-hw-x86 || ! omarchy-hw-pci --class 03 '1002:*'; then
  exit 0
fi

# A ROCm from outside Arch, such as the AUR's opencl-amd, conflicts with these for good, so a
# failed install there would hold back every later migration. Leave such a machine as it is.
if [[ -d /opt/rocm ]] && ! omarchy-pkg-present rocm-core; then
  exit 0
fi

omarchy-pkg-add rocminfo amdsmi rocm-smi-lib
