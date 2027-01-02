echo "Unpack the initramfs synchronously so Plymouth survives early boot"

# Kernel 7.1 unpacks the initramfs asynchronously, which races /init: the
# early /proc, /sys, /dev, and /run mounts fail while unpacking settles, so
# plymouthd exits when it can't read /proc/cmdline and encrypted boots fall
# back to an unthemed text LUKS prompt. Force synchronous unpacking until the
# race is fixed upstream. default/limine/default.conf now carries the same
# parameter for fresh installs.

async_conf="${OMARCHY_LIMINE_ASYNC_CONF:-/etc/limine-entry-tool.d/omarchy-initramfs-async.conf}"
default_conf="${OMARCHY_LIMINE_DEFAULT_CONF:-/etc/default/limine}"
running_cmdline="${OMARCHY_RUNNING_CMDLINE:-/proc/cmdline}"
rebuild_marker="${OMARCHY_LIMINE_REBUILD_MARKER:-/var/lib/omarchy/migrations/1786479765}"

omarchy-cmd-present limine-mkinitcpio || exit 0

# Hardware fix scripts drop their own configs beside this one, and a fresh
# install already carries the parameter in the central config.
if ! grep -rqs "initramfs_async" "$(dirname "$async_conf")" "$default_conf"; then
  sudo mkdir -p "$(dirname "$async_conf")"

  # Appending to KERNEL_CMDLINE[default] with += makes limine-entry-tool ignore
  # /etc/kernel/cmdline and /proc/cmdline. On a legacy install without an
  # explicit KERNEL_CMDLINE[default] anywhere, this drop-in would become the
  # only definition and root= plus the LUKS unlock parameters would silently
  # drop out, landing the next boot in an emergency shell. Copy the
  # boot-critical parameters of the running kernel into the drop-in alongside
  # initramfs_async=0 so they survive.
  boot_params=()
  if [[ -r $running_cmdline ]]; then
    for param in $(<"$running_cmdline"); do
      key=${param%%=*}
      case $key in
        root | rw | ro | cryptdevice | cryptkey | rd.luks.name | rd.luks.uuid | rd.luks.options | rd.luks.key | rd.luks.crypttab | dm-mod.create | rootfstype | rootwait | rootdelay | resume | resume_offset | rd.lvm.lv | rd.lvm.vg | rd.md.uuid | rd.dm.uuid | quiet | splash)
          boot_params+=("$param")
          ;;
        rootflags)
          # Skip rootflags pointing into a snapshot: the user booted a
          # snapshot temporarily, and pinning rootflags=subvol=@/.snapshots/...
          # would make every future default boot mount that snapshot too.
          [[ $param == *".snapshots"* ]] || boot_params+=("$param")
          ;;
      esac
    done
  fi

  {
    echo "# Kernel 7.1 unpacks the initramfs asynchronously, which races /init and drops"
    echo "# Plymouth from the LUKS prompt. Unpack synchronously until the race is fixed"
    echo "# upstream. The boot-critical parameters of the running kernel are pinned here"
    echo "# because this += drop-in stops limine-entry-tool from reading"
    echo "# /etc/kernel/cmdline and /proc/cmdline."
    if ((${#boot_params[@]})); then
      echo "KERNEL_CMDLINE[default]+=\" initramfs_async=0 ${boot_params[*]}\""
    else
      echo "KERNEL_CMDLINE[default]+=\" initramfs_async=0\""
    fi
  } | sudo tee "$async_conf" >/dev/null
fi

# The running kernel keeps its old command line until reboot, so a marker
# records the machine-wide rebuild instead: another user's migration must not
# repeat it before then, while a missing marker still retries an interrupted
# rebuild.
[[ ! -e $rebuild_marker ]] || exit 0
[[ -r $running_cmdline ]] || exit 0

booted=$(<"$running_cmdline")
[[ " $booted " != *" initramfs_async=0 "* ]] || exit 0

# Only record the marker after a successful rebuild. If limine-mkinitcpio
# fails (for example when the ESP fills up), exiting non-zero keeps the
# migration pending so a retry rebuilds once space is freed.
if ! sudo limine-mkinitcpio; then
  echo "Failed to rebuild the boot image. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi
sudo install -Dm644 /dev/null "$rebuild_marker"
