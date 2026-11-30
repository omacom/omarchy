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
limine_dropin="${OMARCHY_BOOT_LIMINE_DROPINS:-/etc/limine-entry-tool.d}/00-omarchy-n1x-usb4.conf"
cmdline_dropin="${OMARCHY_BOOT_CMDLINE_DIR:-/etc/cmdline.d}/00-omarchy-n1x-usb4.conf"

mapfile -t managed_backends < <(omarchy-boot-backend --managed)
if [[ ${managed_backends[*]} == "none" ]] || (( ${#managed_backends[@]} == 0 )); then
  managed_backends=(limine)
fi

read_backend_dropin() {
  local backend=$1 file active_lines
  case $backend in
    systemd-boot)
      file=$cmdline_dropin
      if [[ ! -e $file && ! -L $file ]]; then
        printf '%s\n' "__MISSING__"
        return
      fi
      [[ -f $file && -r $file ]] || { printf '%s\n' "__CUSTOM__"; return; }
      { grep -v '^[[:space:]]*#' "$file" || true; } | tr -s '[:space:]' ' ' | sed 's/^ //; s/ $//'
      ;;
    limine)
      file=$limine_dropin
      if [[ ! -e $file && ! -L $file ]]; then
        printf '%s\n' "__MISSING__"
        return
      fi
      [[ -f $file && -r $file ]] || { printf '%s\n' "__CUSTOM__"; return; }
      active_lines=$(grep -cvE '^[[:space:]]*(#.*)?$' "$file") || true
      if (( active_lines != 1 )); then
        printf '%s\n' "__CUSTOM__"
        return
      fi
      sed -n 's/^KERNEL_CMDLINE\[default\]+="[[:space:]]*\(.*\)"[[:space:]]*$/\1/p' "$file" | tr -s '[:space:]' ' ' | sed 's/^ //; s/ $//'
      ;;
    *)
      printf '%s\n' "__CUSTOM__"
      ;;
  esac
}

# Check every managed boot loader drop-in that omarchy-boot-cmdline set will
# rewrite. Replace only when every managed file is absent or holds a known
# Omarchy-written value (pre-7.3-3 1790984600 drop-in, post-7.3-3 n1x.sh
# default, or already ProArt). Preserve any administrator override, including
# emptied/commented opt-out files, custom entries, or dual-loader divergence.
needs_write=false
has_legacy_usb4_release=false

for backend in "${managed_backends[@]}"; do
  val=$(read_backend_dropin "$backend")
  case "$val" in
    "__MISSING__")
      needs_write=true
      ;;
    "power_wrap_drv.usb4_release=0 pci=hpbussize=0x20")
      has_legacy_usb4_release=true
      needs_write=true
      ;;
    "pci=hpbussize=0x20")
      needs_write=true
      ;;
    "$proart_params")
      ;;
    *)
      echo "Leaving your own 00-omarchy-n1x-usb4 kernel parameters in place; install/hardware/n1x.sh has the ProArt P16's USB4 settings"
      exit 0
      ;;
  esac
done

if [[ $has_legacy_usb4_release == "true" ]]; then
  # Dropping power_wrap_drv.usb4_release=0 requires linux-omarchy >= 7.3-3
  # (patch 1112 keeps USB4 resources powered by default). Stay pending via
  # EX_TEMPFAIL (75) if linux-omarchy-n1x is installed or linux-omarchy is
  # older than 7.3-3. On a custom/mainline kernel with neither package
  # installed, leave the drop-in untouched so omarchy-migrate is not wedged.
  if pacman -Q linux-omarchy-n1x >/dev/null 2>&1; then
    echo "Waiting for linux-omarchy >= 7.3-3 before removing power_wrap_drv.usb4_release=0"
    exit 75
  fi
  kernel_ver=$(pacman -Q linux-omarchy 2>/dev/null | awk '{print $2}') || kernel_ver=""
  if [[ -z $kernel_ver ]]; then
    echo "Leaving 00-omarchy-n1x-usb4 in place: neither linux-omarchy nor linux-omarchy-n1x is installed; install/hardware/n1x.sh has the ProArt P16's USB4 settings"
    exit 0
  fi
  if (( $(vercmp "$kernel_ver" 7.3-3) < 0 )); then
    echo "Waiting for linux-omarchy >= 7.3-3 before removing power_wrap_drv.usb4_release=0"
    exit 75
  fi
fi

if [[ $needs_write == "true" ]]; then
  sudo env PATH="$PATH" omarchy-boot-cmdline set 00-omarchy-n1x-usb4 "$proart_params"
fi

# The bus numbers and windows are kernel parameters, so rebuild once. The
# marker keeps another user's run from repeating it, while a missing marker
# still retries an interrupted rebuild.
if ! sudo env PATH="$PATH" omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

sudo install -Dm644 /dev/null "$rebuild_marker"
omarchy-state set reboot-required
