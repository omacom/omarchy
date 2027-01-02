echo "Install sof-firmware for all Intel SOF audio DSP platforms (Arrow Lake, Meteor Lake, etc.)"

# Intel SOF platforms beyond Panther Lake and Wildcat Lake (Arrow Lake, Meteor
# Lake, Tiger Lake, Alder Lake) were not covered by the original sof-firmware
# install guard. Without sof-firmware the DSP fails to boot and PipeWire exposes
# only a Dummy Output. Install it now for all qualifying Intel systems.

if omarchy-hw-intel-sof && omarchy-pkg-missing sof-firmware; then
  # Only mark reboot-required when the install actually succeeded. If pacman
  # fails, exiting non-zero keeps the migration pending so a retry reinstalls
  # once the package manager is usable again.
  if ! omarchy-pkg-add sof-firmware; then
    echo "Failed to install sof-firmware. Fix the error above, then run omarchy-migrate again." >&2
    exit 1
  fi
  omarchy-state set reboot-required
fi
