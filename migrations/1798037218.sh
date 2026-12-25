echo "Light the Intel Mac keyboard backlight for the LUKS prompt"

# Fresh installs get this from install/hardware/apple/fix-smc-kbd-backlight.sh.
# The hook only lights the keyboard once it is in the boot image, so the done
# marker goes down after the rebuild: a failed rebuild leaves this pending and
# the next run repeats both. The marker is machine-wide, so a second user's run
# does nothing.
led=/sys/class/leds/smc::kbd_backlight
done_marker=/var/lib/omarchy/migrations/1798037218-done

if [[ -e $done_marker ]] || [[ ! -e $led ]]; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" \
  bash -euo pipefail "$OMARCHY_PATH/install/hardware/apple/fix-smc-kbd-backlight.sh"

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$done_marker"
