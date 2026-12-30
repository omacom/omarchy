echo "Enable Panel Self Refresh on the HP OmniBook Ultra 14 (X2 Elite)"

# See install/hardware/hp/fix-hp-omnibook-ultra-14-boot.sh. Adds
# msm.psr_enabled=1 to the hp-omnibook-ultra-14-psr boot drop-in and rebuilds
# the boot image once per machine.
rebuild_marker="${OMARCHY_LIMINE_REBUILD_MARKER:-/var/lib/omarchy/migrations/1798604600}"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree hp,omnibook-ultra-kg0xxx; then
  exit 0
fi

[[ ! -e $rebuild_marker ]] || exit 0

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/hp/fix-hp-omnibook-ultra-14-boot.sh"
'

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$rebuild_marker"
