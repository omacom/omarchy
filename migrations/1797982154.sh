echo "Stop display corruption on the MSI Prestige 16 AI+ C3MTG"

# See install/hardware/msi/fix-msi-prestige-16-c3mtg-display.sh. The done marker
# goes down after the rebuild: a failed rebuild leaves this pending and the next
# run retries both. The marker is machine-wide, so a second user's run does
# nothing.
done_marker=/var/lib/omarchy/migrations/1797982154-done

if [[ -e $done_marker ]] || ! omarchy-hw-match "Prestige 16.*C3MTG" || ! omarchy-hw-intel-ptl; then
  exit 0
fi

sudo omarchy-boot-cmdline set msi-prestige-16-c3mtg-display xe.enable_panel_replay=0

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$done_marker"
