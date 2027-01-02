echo "Configure boot display and webcam on the Lenovo IdeaPad Slim 5 15Q8Y11"

# See install/hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-boot.sh. Rebuilds
# the boot image once per machine.
rebuild_marker="${OMARCHY_LIMINE_REBUILD_MARKER:-/var/lib/omarchy/migrations/1798700000}"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree lenovo,ideapad-slim5x-15q8y11; then
  exit 0
fi

[[ ! -e $rebuild_marker ]] || exit 0

backends=$(omarchy-boot-backend --managed) || exit 75
[[ $backends != "none" ]] || exit 0

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-boot.sh"
'

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$rebuild_marker"
