echo "Force SPI PIO on MacBook8,1 so the built-in keyboard works"

done_marker=/var/lib/omarchy/migrations/1788318101

if [[ -e $done_marker ]] || ! omarchy-hw-match '^MacBook8,1$'; then
  exit 0
fi

sudo omarchy-boot-cmdline set macbook81-spi-pio initcall_blacklist=dw_pci_driver_init mem_sleep_default=s2idle

# A failed rebuild leaves the migration pending for the next run.
if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$done_marker"
