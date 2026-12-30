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
    PACKAGES=(linux-omarchy-nvidia-open nvidia-utils libva-nvidia-driver)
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

  # Configure modprobe for early KMS. Never truncate an existing file: a
  # retry with the driver already installed must keep any module options the
  # user or another tool added, so the line is only appended when missing.
  boot_config_changed=0
  mkdir -p /etc/modprobe.d
  if [[ ! -e /etc/modprobe.d/nvidia.conf ]]; then
    cat > /etc/modprobe.d/nvidia.conf <<'EOF'
options nvidia_drm modeset=1
EOF
    boot_config_changed=1
  elif ! grep -qx 'options nvidia_drm modeset=1' /etc/modprobe.d/nvidia.conf; then
    printf '%s\n' 'options nvidia_drm modeset=1' >> /etc/modprobe.d/nvidia.conf
    boot_config_changed=1
  fi

  # Configure mkinitcpio for early loading, again without truncating a file
  # that already carries early-load or other MODULES settings.
  mkdir -p /etc/mkinitcpio.conf.d
  if [[ ! -e /etc/mkinitcpio.conf.d/nvidia.conf ]]; then
    cat > /etc/mkinitcpio.conf.d/nvidia.conf <<'EOF'
MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)
EOF
    boot_config_changed=1
  elif ! grep -q 'nvidia_drm' /etc/mkinitcpio.conf.d/nvidia.conf; then
    printf '%s\n' 'MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)' >> /etc/mkinitcpio.conf.d/nvidia.conf
    boot_config_changed=1
  fi

  # First-boot provisioning rebuilds once after every hardware step. Asking
  # for that rebuild keeps an interrupted NVIDIA step from publishing a
  # half-finished image. A standalone retry still rebuilds when the drop-ins
  # are already in place but the previous rebuild never landed.
  pending=/var/lib/omarchy/nvidia-boot-rebuild-pending
  if [[ -n ${OMARCHY_IMAGE_BOOT_REBUILD:-} ]]; then
    # The provisioner rebuilds once at the end and clears only its own request.
    if (( boot_config_changed )) || [[ -f $pending ]]; then
      : >"$OMARCHY_IMAGE_BOOT_REBUILD"
      rm -f "$pending"
    fi
  else
    # A package queue skips packages that are already installed, so no pacman
    # hook rebuilds the initramfs after these drop-ins change.
    if (( boot_config_changed )); then
      mkdir -p /var/lib/omarchy
      : >"$pending"
    fi
    if [[ -f $pending ]]; then
      # apply hardware queues the driver and flushes it after this script.
      # Rebuilding before those modules exist makes mkinitcpio fail and stops
      # the install. Leave the marker so the next run rebuilds.
      if ! compgen -G "/usr/lib/modules/*/extramodules/nvidia*.ko*" >/dev/null &&
        ! compgen -G "/usr/lib/modules/*/kernel/nvidia*.ko*" >/dev/null &&
        ! compgen -G "/usr/lib/modules/*/updates/dkms/nvidia*.ko*" >/dev/null; then
        :
      else
        omarchy-boot-rebuild || exit 1
        rm -f "$pending"
      fi
    fi
  fi
fi
