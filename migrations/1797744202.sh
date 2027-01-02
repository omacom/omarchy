echo "Switch leftover NVIDIA 580xx packages to the open driver on a GSP GPU"

# Hardware setup keeps the 580xx family when those packages are already
# installed. Replacing a Pascal card with a Turing-or-newer GPU leaves that
# legacy driver in place, and CUDA models then fail to start.
# A Pascal card still beside the new one needs the legacy driver.
if ! omarchy-hw-nvidia-gsp || omarchy-hw-nvidia-without-gsp; then
  exit 0
fi

legacy=()
for pkg in nvidia-580xx-dkms linux-omarchy-nvidia-580xx linux-omarchy-eevdf-nvidia-580xx linux-omarchy-muqss-nvidia-580xx nvidia-580xx-utils lib32-nvidia-580xx-utils; do
  if omarchy-pkg-present "$pkg"; then
    legacy+=("$pkg")
  fi
done

# Only swap automatically on stock single-kernel linux-omarchy installs.
# Falling back to nvidia-open-dkms on multi-kernel or custom-kernel systems
# replaces signed prebuilt modules with unsigned DKMS builds that can fail
# under Secure Boot lockdown.
if ! omarchy-pkg-present linux-omarchy ||
  [[ $(cat /usr/lib/modules/*/pkgbase 2>/dev/null | sort -u) != "linux-omarchy" ]] ||
  omarchy-pkg-present linux-omarchy-eevdf-nvidia-580xx ||
  omarchy-pkg-present linux-omarchy-muqss-nvidia-580xx; then
  exit 0
fi

packages=(linux-omarchy-nvidia-open nvidia-utils libva-nvidia-driver nvidia-container-toolkit)
# Steam depends on lib32-vulkan-driver, which the legacy lib32 package
# provides here, so its replacement joins the same transaction.
if omarchy-pkg-present lib32-nvidia-580xx-utils; then
  packages+=(lib32-nvidia-utils)
fi

# A retry after a partial failure must not look done: the legacy family can
# already be gone while the open driver or the boot image is still missing.
# The pending marker covers a failure after the packages switched.
pending="/var/lib/omarchy/migrations/1797744202.rebuild"
if (( ${#legacy[@]} == 0 )) && [[ ! -e $pending ]]; then
  exit 0
fi

if ! omarchy-pkg-present "${packages[@]}"; then
  # One transaction with --ask 4: the open packages conflict with the 580xx
  # ones, so pacman replaces the family in place instead of refusing to
  # remove a Vulkan provider (e.g. for Steam) that nothing replaces yet.
  sudo install -Dm644 /dev/null "$pending"
  sudo pacman -S --noconfirm --ask 4 --needed -- "${packages[@]}" || exit 1
fi

# Anything the conflict replacement left behind can go now that the open
# family (and the lib32 Vulkan provider Steam depends on) is installed.
if (( ${#legacy[@]} )); then
  omarchy-pkg-drop "${legacy[@]}" || exit 1
fi

sudo omarchy-boot-rebuild || exit 1
omarchy-state set reboot-required
sudo rm -f "$pending"
