echo "Put the MacBookPro16,1's panel on the Intel GPU at boot so sessions stay off the Radeon"

# See install/hardware/apple/fix-mbp16-1-gpu-order.sh. The kernel parameter,
# the initramfs modules and the softdep only take effect together once the boot
# image is rebuilt, so the done marker goes down after the rebuild: a failed
# rebuild leaves this pending and the next run repeats both. The leaf rewrites
# its own files rather than adding to them, so a repeat never doubles the
# parameter. The marker is machine-wide, so a second user's run does nothing.
done_marker=/var/lib/omarchy/migrations/1795986613-done

if [[ -e $done_marker ]] || ! omarchy-hw-match "MacBookPro16,1"; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" \
  bash -euo pipefail "$OMARCHY_PATH/install/hardware/apple/fix-mbp16-1-gpu-order.sh"

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

sudo install -Dm644 /dev/null "$done_marker"
omarchy-state set reboot-required
