echo "Suppress the unmuxed AMD ghost eDP connector on the MacBookPro16,1"

# See install/hardware/apple/fix-mbp16-1-gpu-order.sh and #21416. The udev rule
# and helper must be bundled into the boot image so the ghost eDP connector is
# forced off before the compositor starts. Set reboot-required before marking
# done so any failure leaves this migration pending and safely repeatable.
done_marker=/var/lib/omarchy/migrations/1796268081-done

if [[ -e $done_marker ]] || ! omarchy-hw-match "MacBookPro16,1"; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" \
  bash -euo pipefail "$OMARCHY_PATH/install/hardware/apple/fix-mbp16-1-gpu-order.sh"

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$done_marker"
