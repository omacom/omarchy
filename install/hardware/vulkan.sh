# Install Vulkan drivers matching detected GPU hardware

PACKAGES=()

if omarchy-hw-pci --class 03 8086:*; then
  PACKAGES+=(vulkan-intel)
fi
if omarchy-hw-pci --class 03 1002:*; then
  PACKAGES+=(vulkan-radeon)
fi
if omarchy-hw-pci --class 03 106b:*; then
  PACKAGES+=(vulkan-asahi)
fi

# Adreno GPUs are platform devices, so lspci never sees them.
if omarchy-hw-aarch64-qualcomm; then
  PACKAGES+=(vulkan-freedreno)
fi

# nvidia.sh leaves Kepler and older GPUs on nouveau. With no other provider,
# pacman would pick nvidia-580xx-utils, which blacklists nouveau.
if (( ${#PACKAGES[@]} == 0 )) && omarchy-hw-nvidia &&
  ! omarchy-hw-nvidia-gsp && ! omarchy-hw-nvidia-without-gsp; then
  PACKAGES+=(vulkan-nouveau)
fi

if (( ${#PACKAGES[@]} > 0 )); then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add "${PACKAGES[@]}"
fi
