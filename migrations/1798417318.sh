echo "Configure boot display and webcam on the ThinkPad T14s Gen 7"

# See install/hardware/lenovo/fix-lenovo-thinkpad-t14s-gen7-boot.sh. Rebuilds
# the boot image once per machine.
rebuild_marker="${OMARCHY_LIMINE_REBUILD_MARKER:-/var/lib/omarchy/migrations/1798417318}"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree lenovo,thinkpad-t14s-gen7; then
  exit 0
fi

[[ ! -e $rebuild_marker ]] || exit 0

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/lenovo/fix-lenovo-thinkpad-t14s-gen7-boot.sh"
'

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$rebuild_marker"
