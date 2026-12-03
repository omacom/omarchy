echo "Restore wired Xbox controller support alongside xpadneo"

legacy_blacklist=/etc/modprobe.d/blacklist-xpad.conf

# hid-tmff2 suggests this same file for Thrustmaster wheels, so only where Xbox support was installed, DKMS or prebuilt.
if [[ -e $legacy_blacklist ]] && { omarchy-pkg-present xpadneo-dkms || omarchy-pkg-present xpadneo; }; then
  # Read as root: the installer's sudo tee could leave it unreadable, which must fail here rather than pass as someone else's file.
  contents=$(sudo cat -- "$legacy_blacklist")

  if [[ $contents == "blacklist xpad" ]]; then
    sudo rm -f -- "$legacy_blacklist"

    # --use-blacklist leaves xpad alone where another driver, such as xone, still blacklists it.
    # A kernel upgraded in this update has removed the running kernel's modules; udev loads xpad after the reboot.
    if ! sudo modprobe --use-blacklist xpad; then
      echo "Reboot to load the wired Xbox controller driver."
    fi
  fi
fi
