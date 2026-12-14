echo "Tune reclaim for swap on zram"

# Everything here only applies the shipped config early; boot picks it up
# regardless. Nothing is worth failing the migration chain over, so each step
# falls back to asking for a reboot.

# Load our file specifically rather than --system, which returns nonzero for
# any invalid key in any admin sysctl file on the machine.
sudo sysctl -p /etc/sysctl.d/99-omarchy-sysctl.conf >/dev/null || true

# omarchy-system-zram-reapply leaves a zram that holds pages for the next boot, since resizing it faults them all
# back into memory, and survives udev holding the device busy, which a plain restart of dev-zram0.swap does not.
if sudo omarchy-system-zram-reapply; then
  exit 0
fi

omarchy-state set reboot-required
