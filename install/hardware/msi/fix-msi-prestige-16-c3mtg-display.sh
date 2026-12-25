# Display corruption on the MSI Prestige 16 AI+ C3MTG and its Flip variant
# (Panther Lake, Samsung ATNA60HR07-0 OLED).
#
# With Panel Replay on, the top fifth of the built-in panel now and then shows
# noise or a copy of the bottom of the screen until something redraws it.
# Turning Panel Replay off is enough: PSR2 with selective fetch can stay on.
# Drop this once the xe driver handles Panel Replay on this panel. See #12875.

if omarchy-hw-match "Prestige 16.*C3MTG" && omarchy-hw-intel-ptl; then
  omarchy-boot-cmdline set msi-prestige-16-c3mtg-display xe.enable_panel_replay=0
fi
