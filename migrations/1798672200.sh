echo "Configure boot display and webcam on the Acer Swift Spin 14 AI"

# See install/hardware/acer/fix-acer-swift-spin-14-ai-boot.sh. Rebuilds
# the boot image once per machine.
rebuild_marker="${OMARCHY_LIMINE_REBUILD_MARKER:-/var/lib/omarchy/migrations/1798672200}"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree acer,swift-sfsp14-q51t; then
  exit 0
fi

[[ ! -e $rebuild_marker ]] || exit 0

backends=$(omarchy-boot-backend --managed) || exit 75
[[ $backends != "none" ]] || exit 0

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/acer/fix-acer-swift-spin-14-ai-boot.sh"
'

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$rebuild_marker"
