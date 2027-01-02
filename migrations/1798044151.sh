echo "Leave waking the HP ZBook Ultra G3a 16 from sleep to the kernel"

# linux-omarchy 7.3.10-6 skips the BIOS handler that froze every wake for 80
# seconds, so the IOMMU no longer has to run in passthrough. The option is part
# of the boot image, so taking it back rebuilds that and applies from the next
# boot.

# Written before the group goes and removed only after the rebuild: once the
# group is gone, it no longer shows that a rebuild is owed.
owed_marker=/var/lib/omarchy/migrations/1798044151-owed

if [[ ! -e $owed_marker ]]; then
  if [[ -z $(omarchy-boot-cmdline get hp-zbook-ultra-g3a) ]]; then
    exit 0
  fi

  # The option applies to every installed kernel, so it stays while one of them
  # still needs it.
  for pkgbase_file in /usr/lib/modules/*/pkgbase; do
    [[ -f $pkgbase_file ]] || continue
    # kernel-modules-hook can leave an unowned tree for a removed kernel.
    kernel=$(pacman -Qoq -- "${pkgbase_file%/pkgbase}/modules.builtin" 2>/dev/null) || continue

    case $kernel in
    linux-omarchy | linux-omarchy-eevdf | linux-omarchy-muqss) ;;
    *)
      echo "Keeping iommu.passthrough=1: $kernel may not have the sleep fix."
      exit 0
      ;;
    esac

    kernel_ver=$(pacman -Q "$kernel" | awk '{print $2}')
    if (( $(vercmp "$kernel_ver" 1:7.3.10-6) < 0 )); then
      echo "Waiting for $kernel 7.3.10-6, which has the sleep fix."
      exit 75
    fi
  done

  sudo install -Dm644 /dev/null "$owed_marker"
fi

sudo omarchy-boot-cmdline unset hp-zbook-ultra-g3a

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo rm -f "$owed_marker"
