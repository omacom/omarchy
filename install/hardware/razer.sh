# Install OpenRazer on Razer laptops so the keyboard lighting follows the theme.

if omarchy-hw-razer; then
  # linux-omarchy ships the modules prebuilt and signed with the kernel's own
  # key. Any other installed kernel has them built through DKMS.
  if [[ $(cat /usr/lib/modules/*/pkgbase 2>/dev/null | sort -u) == "linux-omarchy" ]]; then
    # The two drivers conflict, so --ask 4 lets pacman replace openrazer-driver-dkms.
    if omarchy-pkg-missing linux-omarchy-openrazer openrazer-driver; then
      pacman -S --noconfirm --needed --ask 4 linux-omarchy-openrazer openrazer-driver
    fi
  else
    # openrazer-driver provides openrazer-driver-dkms, so match the exact name.
    if [[ $(pacman -Qq openrazer-driver-dkms 2>/dev/null) != "openrazer-driver-dkms" ]]; then
      pacman -S --noconfirm --ask 4 openrazer-driver-dkms
    fi

    # DKMS builds for linux-omarchy too, so the prebuilt modules must not stay beside it.
    omarchy-pkg-drop linux-omarchy-openrazer
  fi

  # Only the openrazer group may write the lighting controls.
  if [[ -n ${OMARCHY_INSTALL_USER:-} ]]; then
    usermod -aG openrazer "$OMARCHY_INSTALL_USER"
  else
    mkdir -p /var/lib/omarchy/provisioning
    grep -qxF openrazer /var/lib/omarchy/provisioning/groups 2>/dev/null || echo openrazer >>/var/lib/omarchy/provisioning/groups
  fi
fi
