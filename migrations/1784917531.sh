echo "Unpack the initramfs synchronously so Plymouth survives early boot"

# Kernel 7.1 unpacks the initramfs asynchronously, which races /init: the
# early /proc, /sys, /dev, and /run mounts fail while unpacking settles, so
# plymouthd exits when it can't read /proc/cmdline and encrypted boots fall
# back to an unthemed text LUKS prompt. Force synchronous unpacking until the
# race is fixed upstream. The packaged omarchy-defaults.conf now carries the
# same parameter for fresh installs.

defaults_conf="${OMARCHY_LIMINE_DEFAULTS_CONF:-/etc/limine-entry-tool.d/omarchy-defaults.conf}"
defaults_dir="${OMARCHY_LIMINE_CONFIG_DIR:-/etc/limine-entry-tool.d}"
limine_default="${OMARCHY_LIMINE_DEFAULT:-/etc/default/limine}"

backends=$(omarchy-boot-backend --managed 2>/dev/null) || backends=""
if [[ -n $backends ]]; then
  grep -qx 'limine' <<<"$backends" || exit 0
fi

if omarchy-cmd-present limine-mkinitcpio &&
  [[ -f $defaults_conf ]] &&
  ! grep -rqs "initramfs_async" "$defaults_dir/" "$limine_default"; then
  echo 'KERNEL_CMDLINE[default]+=" initramfs_async=0"' |
    sudo tee -a "$defaults_conf" >/dev/null

  sudo limine-mkinitcpio
fi
