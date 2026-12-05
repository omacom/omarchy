echo "Append Surface keyboard modules without clobbering early KMS modules, and install iptsd on Surface Laptop Studio 2"

if ! omarchy-hw-surface || ! omarchy-hw-x86; then
  exit 0
fi

surface_conf=/etc/mkinitcpio.conf.d/surface_device_modules.conf
pending_rebuild=/var/lib/omarchy/migrations/1796327108.rebuild

if [[ -f $surface_conf ]] && grep -q '^MODULES=(' "$surface_conf"; then
  sudo install -Dm644 /dev/null "$pending_rebuild"
  sudo sed -i 's/^MODULES=(/MODULES+=(/' "$surface_conf"
fi

if [[ -e $pending_rebuild ]]; then
  if ! sudo omarchy-boot-rebuild; then
    echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
    exit 1
  fi

  omarchy-state set reboot-required
  sudo rm -f "$pending_rebuild"
fi

if omarchy-hw-match "^Surface Laptop Studio 2$" && ! pacman -Q iptsd >/dev/null 2>&1; then
  if ! pacman -Si iptsd >/dev/null 2>&1; then
    echo "Waiting for iptsd package to become available in x86_64 repository"
    exit 75
  fi

  omarchy-pkg-add iptsd
fi
