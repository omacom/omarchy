# Install Sound Open Firmware for Intel audio DSPs. The sof-audio-pci-intel-*
# driver family requires this firmware; without it PipeWire exposes only a
# Dummy Output sink.
#
# Kept as a standalone hardware leaf (rather than a default/hardware/quirks.tsv
# row) because omarchy-iso checks for this exact path to suppress archinstall's
# unconditional sof-firmware install on AMD ACP70 machines.

if omarchy-hw-intel-sof; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add sof-firmware
fi
