# The ThinkPad X1 Carbon Gen 11's firmware keeps the NVMe drive's root port
# powered through s2idle (GNVS STD3=1, so PEG0._S0W returns D0). That holds
# the CPU package at PC3, so the machine never reaches S0ix and sleeps at
# ~2.8 W. Loading default/acpi/thinkpad-x1-carbon-gen11-peg0-rtd3.asl at boot
# lets the port power off: S0ix 100% and ~1.3 W. Kernel lockdown under Secure
# Boot refuses ACPI tables from userspace, so the service skips itself there.

if omarchy-hw-x86 && omarchy-hw-match "ThinkPad X1 Carbon Gen 11"; then
  install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-thinkpad-x1-carbon-gen11-sleep.service" \
    /etc/systemd/system/omarchy-thinkpad-x1-carbon-gen11-sleep.service
  systemctl enable omarchy-thinkpad-x1-carbon-gen11-sleep.service

  # An image's first boot runs this after the boot's start jobs are queued, so
  # load the table now rather than waiting for a second boot.
  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    systemctl start --no-block omarchy-thinkpad-x1-carbon-gen11-sleep.service || true
  fi
fi
