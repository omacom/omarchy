# Install Vulkan drivers matching detected GPU hardware
# (NVIDIA Vulkan is normally handled by nvidia.sh via its driver packages;
# pre-Maxwell GPUs get the nouveau provider here)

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
# (580xx-utils), but stops at device ID 0x1340. A pre-Maxwell GPU would have no
# vulkan-driver provider, so the first --noconfirm consumer would pick
# nvidia-580xx-utils and its nouveau blacklist would leave the machine on
# simpledrm with no real display-off.
if omarchy-hw-nvidia && ! omarchy-hw-nvidia-gsp && ! omarchy-hw-nvidia-without-gsp; then
  PACKAGES+=(vulkan-nouveau)
fi

if (( ${#PACKAGES[@]} > 0 )); then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add "${PACKAGES[@]}"
fi
