echo "Keep CX from collapsing during sleep on the ASUS Zenbook A14 (UX3407NA)"

# See install/hardware/asus/fix-asus-zenbook-a14-ux3407na-boot.sh. Adds
# qcom_aoss.prevent_cx_collapse=1 to the zenbook-a14-ux3407na boot drop-in and
# rebuilds the boot image once per machine.
done_marker="${OMARCHY_LIMINE_REBUILD_MARKER:-/var/lib/omarchy/migrations/1798257210}"

if [[ -e $done_marker ]] || ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree asus,zenbook-a14-ux3407na; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/asus/fix-asus-zenbook-a14-ux3407na-boot.sh"
'

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$done_marker"
