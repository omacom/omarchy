# The NVIDIA N1x laptop's on-package GPU (10de:2e06) is handled by
# install/hardware/n1x.sh: whether the GPU may drive the panel depends on the
# system firmware and on the DKMS build, and there are no 32-bit libraries.
if omarchy-hw-aarch64-n1x; then
  echo "NVIDIA N1x platform detected; GPU driver policy is owned by hardware/n1x.sh"
elif omarchy-hw-nvidia; then
  # No 32-bit libraries here. Only Steam and the other game launchers run
  # 32-bit code, and their installers add the driver's
  # (omarchy-install-gaming-gpu-lib32). Installed with the driver, they and
  # the multilib packages they pull in were 305 MB of the ISO's offline
  # mirror, for every machine.
  has_gsp=0
  if omarchy-hw-nvidia-gsp; then
    has_gsp=1
    # A Pascal card swapped for a Turing-or-newer GPU leaves the 580xx
    # packages behind. Those modules cannot drive the new card.
    leftover_r580=()
    for pkg in nvidia-580xx-dkms linux-omarchy-nvidia-580xx linux-omarchy-eevdf-nvidia-580xx linux-omarchy-muqss-nvidia-580xx nvidia-580xx-utils lib32-nvidia-580xx-utils; do
      if omarchy-pkg-present "$pkg"; then
        leftover_r580+=("$pkg")
      fi
    done
    PACKAGES=(linux-omarchy-nvidia-open nvidia-utils libva-nvidia-driver)
    # A Pascal card still beside the new one needs them.
    # Only swap automatically on stock single-kernel linux-omarchy installs;
    # EEVDF/MUQSS legacy modules still depend on nvidia-580xx-utils, and
    # DKMS modules are unsigned under Secure Boot lockdown.
    if (( ${#leftover_r580[@]} )) && ! omarchy-hw-nvidia-without-gsp &&
      omarchy-pkg-present linux-omarchy &&
      [[ $(cat /usr/lib/modules/*/pkgbase 2>/dev/null | sort -u) == "linux-omarchy" ]] &&
      ! omarchy-pkg-present linux-omarchy-eevdf-nvidia-580xx &&
      ! omarchy-pkg-present linux-omarchy-muqss-nvidia-580xx; then
      # One transaction with --ask 4: the open packages conflict with the
      # 580xx ones, so pacman replaces the family in place instead of
      # refusing to remove a Vulkan provider (e.g. for Steam) that nothing
      # replaces yet. lib32-nvidia-utils joins when its legacy counterpart
      # is installed, to keep Steam's lib32-vulkan-driver satisfied.
      if omarchy-pkg-present lib32-nvidia-580xx-utils; then
        PACKAGES+=(lib32-nvidia-utils)
      fi
      sudo pacman -S --noconfirm --ask 4 --needed -- "${PACKAGES[@]}"
      omarchy-pkg-drop "${leftover_r580[@]}"
    elif (( ${#leftover_r580[@]} )); then
      # The deferred install must keep the same driver family too.
      PACKAGES=("${leftover_r580[@]}")
    fi
  elif omarchy-hw-nvidia-without-gsp && omarchy-hw-x86; then
    installed_r580=()
    for pkg in nvidia-580xx-dkms linux-omarchy-nvidia-580xx linux-omarchy-eevdf-nvidia-580xx linux-omarchy-muqss-nvidia-580xx; do
      if omarchy-pkg-present "$pkg"; then
        installed_r580+=("$pkg")
      fi
    done
    if (( ${#installed_r580[@]} )); then
      PACKAGES=("${installed_r580[@]}" nvidia-580xx-utils)
    elif omarchy-pkg-present linux-omarchy &&
      [[ $(cat /usr/lib/modules/*/pkgbase 2>/dev/null | sort -u) == "linux-omarchy" ]]; then
      PACKAGES=(linux-omarchy-nvidia-580xx nvidia-580xx-utils)
    else
      PACKAGES=(nvidia-580xx-dkms nvidia-580xx-utils)
    fi
  fi

  # Bail if no supported GPU
  if [[ -z ${PACKAGES+x} ]]; then
    echo "No compatible driver for your NVIDIA GPU. See: https://wiki.archlinux.org/title/NVIDIA"
    exit 0
  fi

  # Local models run in Podman, which reaches the GPU through the CDI spec the
  # container toolkit writes.
  PACKAGES+=(nvidia-container-toolkit)

  OMARCHY_PKG_DEFER=1 omarchy-pkg-add "${PACKAGES[@]}"

  # Dynamic Boost raises mobile RTX power ceilings above the firmware fallback
  # (e.g. 95 W -> 175 W); NVDA0820 is the ACPI NVPCF device it talks to, so
  # gating on it keeps nvidia-powerd off desktops and unsupported laptops.
  if (( has_gsp )) && omarchy-battery-present &&
    compgen -G "/sys/bus/acpi/devices/NVDA0820:*" >/dev/null; then
    if [[ -n ${OMARCHY_PKG_QUEUE_FILE:-} && -n ${OMARCHY_SERVICE_QUEUE_FILE:-} ]]; then
      printf '%s\n' nvidia-powerd.service >>"$OMARCHY_SERVICE_QUEUE_FILE"
    else
      systemctl enable nvidia-powerd.service
    fi
  fi

  # Per-session Hyprland NVIDIA env vars are handled by default/hypr/nvidia.lua.

  # Configure modprobe for early KMS
  mkdir -p /etc/modprobe.d
  cat > /etc/modprobe.d/nvidia.conf <<'EOF'
options nvidia_drm modeset=1
EOF

  # Configure mkinitcpio for early loading
  mkdir -p /etc/mkinitcpio.conf.d
  cat > /etc/mkinitcpio.conf.d/nvidia.conf <<'EOF'
MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)
EOF
fi
