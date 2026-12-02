# Install Vulkan drivers matching detected GPU hardware
# (NVIDIA Vulkan is normally handled by nvidia.sh via its driver packages;
# pre-Maxwell GPUs without another Vulkan provider get Nouveau here)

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

# nvidia.sh covers Turing and newer (nvidia-utils) and Maxwell through Volta
# (580xx-utils). Without another provider, pacman can pick nvidia-580xx-utils
# below the 0x1340 driver floor, blacklisting Nouveau and leaving simpledrm.
if (( ${#PACKAGES[@]} == 0 )) && omarchy-hw-nvidia &&
  ! omarchy-hw-nvidia-gsp && ! omarchy-hw-nvidia-without-gsp; then
  PACKAGES+=(vulkan-nouveau)
fi

if (( ${#PACKAGES[@]} > 0 )); then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add "${PACKAGES[@]}"
fi
