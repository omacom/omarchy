echo "Keep the Thunderbolt tunnel to an NVIDIA eGPU alive at boot"

# See install/hardware/nvidia/egpu-thunderbolt.sh. The thunderbolt driver's
# boot-time host reset drops an eGPU from under the NVIDIA driver loaded in the
# initramfs, on every boot. The done marker goes down after the rebuild: a
# failed rebuild leaves this pending and the next run retries both. The marker
# is machine-wide, so a second user's run does nothing.
done_marker=/var/lib/omarchy/migrations/1797196402-done
limine_dropins=${OMARCHY_BOOT_LIMINE_DROPINS:-/etc/limine-entry-tool.d}
cmdline_dir=${OMARCHY_BOOT_CMDLINE_DIR:-/etc/cmdline.d}
limine_default=${OMARCHY_KERNEL_LIMINE_CONF:-/etc/default/limine}

if [[ -e $done_marker ]] || ! omarchy-hw-nvidia-egpu; then
  exit 0
fi

# An administrator who already set host_reset, either way, has decided. Our own
# group is left out so a run whose rebuild failed retries it.
if grep -rqs --exclude=nvidia-egpu-thunderbolt.conf 'thunderbolt\.host_reset' "$limine_dropins" "$cmdline_dir" "$limine_default"; then
  exit 0
fi

sudo omarchy-boot-cmdline set nvidia-egpu-thunderbolt thunderbolt.host_reset=0

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$done_marker"
