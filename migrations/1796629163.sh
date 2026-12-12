echo "Remove initramfs_async=0 from boot entries"

cmdline_defaults="${OMARCHY_BOOT_CMDLINE_DEFAULTS:-/usr/share/omarchy/default/boot/cmdline-defaults.conf}"
limine_defaults="${OMARCHY_LIMINE_DEFAULTS_CONF:-/etc/limine-entry-tool.d/omarchy-defaults.conf}"
running_cmdline="${OMARCHY_RUNNING_CMDLINE:-/proc/cmdline}"
pending_rebuild="${OMARCHY_INITRAMFS_ASYNC_PENDING_REBUILD:-/var/lib/omarchy/migrations/1796629163.rebuild}"
rebuild_marker="${OMARCHY_INITRAMFS_ASYNC_REBUILD_MARKER:-/var/lib/omarchy/migrations/1796629163-boot}"

[[ ! -e $rebuild_marker ]] || exit 0

backends=$(omarchy-boot-backend --managed 2>/dev/null || true)
[[ -n $backends && $backends != "none" ]] || exit 0

if [[ -r $cmdline_defaults ]] &&
  grep -Eq '(^|[[:space:]])initramfs_async=0([[:space:]]|$)' "$cmdline_defaults"; then
  echo "Waiting for omarchy-settings to remove initramfs_async=0 from $cmdline_defaults"
  exit 75
fi

if grep -qx 'limine' <<<"$backends" && [[ -f $limine_defaults ]] &&
  grep -Fxq 'KERNEL_CMDLINE[default]+=" initramfs_async=0"' "$limine_defaults"; then
  sudo install -Dm644 /dev/null "$pending_rebuild"
  sudo sed -i '/^KERNEL_CMDLINE\[default\]+=" initramfs_async=0"$/d' "$limine_defaults"
fi

needs_rebuild=false
if [[ -e $pending_rebuild ]]; then
  needs_rebuild=true
elif [[ -r $running_cmdline ]] && grep -Eq '(^|[[:space:]])initramfs_async=0([[:space:]]|$)' "$running_cmdline"; then
  needs_rebuild=true
fi

[[ $needs_rebuild == "true" ]] || exit 0

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

sudo install -Dm644 /dev/null "$rebuild_marker"
sudo rm -f "$pending_rebuild"
omarchy-state set reboot-required
