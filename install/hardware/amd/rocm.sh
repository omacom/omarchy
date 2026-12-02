# Install the ROCm compute runtime and SMI tools for AMD GPUs on x86_64,
# mirroring nvidia.sh's CUDA driver runtime (nvidia-utils) on NVIDIA machines.
# Arch's ROCm packages are x86_64-only.
if omarchy-hw-x86 && omarchy-hw-pci --class 03 1002:*; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add rocm-hip-runtime amdsmi
fi
