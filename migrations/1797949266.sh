echo "Enable Panel Self Refresh on the Lenovo Yoga Slim 7 14Q8Y11 (X2 Plus)"

# See install/hardware/lenovo/fix-lenovo-yoga-slim-7-14q8y11-boot.sh. Adds
# msm.psr_enabled=1 to the lenovo-yoga-slim-7-14q8y11 boot drop-in and rebuilds
# the boot image once per machine.
rebuild_marker="${OMARCHY_LIMINE_REBUILD_MARKER:-/var/lib/omarchy/migrations/1797949266}"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree lenovo,yoga-slim7x-gen11-kalambo; then
  exit 0
fi

[[ ! -e $rebuild_marker ]] || exit 0

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/lenovo/fix-lenovo-yoga-slim-7-14q8y11-boot.sh"
'

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$rebuild_marker"
