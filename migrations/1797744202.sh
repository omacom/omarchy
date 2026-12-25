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

if (( ${#legacy[@]} == 0 )); then
  exit 0
fi

omarchy-pkg-drop "${legacy[@]}"

packages=(nvidia-utils libva-nvidia-driver nvidia-container-toolkit)
if omarchy-pkg-present linux-omarchy &&
  [[ $(cat /usr/lib/modules/*/pkgbase 2>/dev/null | sort -u) == "linux-omarchy" ]]; then
  packages=(linux-omarchy-nvidia-open "${packages[@]}")
else
  packages=(nvidia-open-dkms "${packages[@]}")
fi

omarchy-pkg-add "${packages[@]}"
sudo omarchy-boot-rebuild
omarchy-state set reboot-required
