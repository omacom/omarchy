echo "Fix Intel I219-V Ethernet boot probe failures on the Lenovo ThinkCentre M90n-1"

# See install/hardware/lenovo/fix-thinkcentre-m90n-ethernet.sh.
rebuild_marker="${OMARCHY_LIMINE_REBUILD_MARKER:-/var/lib/omarchy/migrations/1795455420}"

# The machine-wide marker is written after the rebuild so a failure retries.
if [[ -e $rebuild_marker ]] || ! omarchy-hw-x86 || ! omarchy-hw-match "ThinkCentre M90n-1" || ! omarchy-hw-pci --class 0200 8086:15be; then
  exit 0
fi

backends=$(omarchy-boot-backend --managed)
[[ -n $backends && $backends != "none" ]] || exit 0

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" \
  bash -euo pipefail "$OMARCHY_PATH/install/hardware/lenovo/fix-thinkcentre-m90n-ethernet.sh"

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$rebuild_marker"
