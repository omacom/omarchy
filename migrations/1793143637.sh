echo "Leave the ASUS ProArt P16 the ProArt P14's room for docks behind its USB4 ports"

# See install/hardware/n1x.sh: the P16 has the P14's three USB4 host routers and
# tunnel root ports and now takes the P14's bus numbers and windows. Until now it
# got the other N1x laptops' bus numbers, from n1x.sh or 1790984600.
if ! omarchy-hw-aarch64-n1x || ! omarchy-hw-match "H7607BA"; then
  exit 0
fi

rebuild_marker="${OMARCHY_MIGRATION_MARKER:-/var/lib/omarchy/migrations/1793143637}"
if [[ -e $rebuild_marker ]]; then
  exit 0
fi

proart_params="pci=hpbussize=0x80,hpmmiosize=32M,hpmmioprefsize=32G"
current=$(omarchy-boot-cmdline get 00-omarchy-n1x-usb4)

# Dropping power_wrap_drv.usb4_release=0 requires linux-omarchy >= 7.3-3
# (patch 1112 keeps USB4 resources powered by default). Stay pending via
# EX_TEMPFAIL (75) if the kernel is held back or not yet upgraded so USB4
# routers are not lost on the next boot.
if [[ $current == *power_wrap_drv.usb4_release=0* ]]; then
  kernel_ver=$(pacman -Q linux-omarchy 2>/dev/null | awk '{print $2}') || kernel_ver=""
  if [[ -z $kernel_ver ]] || (( $(vercmp "$kernel_ver" 7.3-3) < 0 )); then
    echo "Waiting for linux-omarchy >= 7.3-3 before removing power_wrap_drv.usb4_release=0"
    exit 75
  fi
fi

# Replace only known Omarchy-written values (pre-7.3-3 1790984600 drop-in,
# post-7.3-3 n1x.sh default, or absent). Preserve any administrator override.
case "$current" in
  "" | "power_wrap_drv.usb4_release=0 pci=hpbussize=0x20" | "pci=hpbussize=0x20")
    sudo env PATH="$PATH" omarchy-boot-cmdline set 00-omarchy-n1x-usb4 "$proart_params"
    current=$proart_params
    ;;
  "$proart_params")
    ;;
  *)
    echo "Leaving your own 00-omarchy-n1x-usb4 kernel parameters in place; install/hardware/n1x.sh has the ProArt P16's USB4 settings"
    exit 0
    ;;
esac

# The bus numbers and windows are kernel parameters, so rebuild once. The
# marker keeps another user's run from repeating it, while a missing marker
# still retries an interrupted rebuild.
if ! sudo env PATH="$PATH" omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

sudo install -Dm644 /dev/null "$rebuild_marker"
omarchy-state set reboot-required
