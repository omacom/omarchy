echo "Disable Panel Self Refresh on the ASUS Zenbook A14 (UX3407NA)"

# See install/hardware/asus/fix-asus-zenbook-a14-ux3407na-boot.sh and
# omacom/omarchy#24693. Removes msm.psr_enabled=1 from the zenbook-a14-ux3407na
# boot drop-in and rebuilds the boot image once per machine. The owed marker is
# written before changing the drop-in and cleared only after the rebuild
# succeeds, so a failed rebuild retries on the next omarchy-migrate run.
done_marker=/var/lib/omarchy/migrations/1798320275-done
owed_marker=/var/lib/omarchy/migrations/1798320275-owed

if [[ -e $done_marker ]] || ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree asus,zenbook-a14-ux3407na; then
  exit 0
fi

if [[ ! -e $owed_marker ]]; then
  current=$(omarchy-boot-cmdline get zenbook-a14-ux3407na)
  padded=" $current "
  if [[ $padded != *" msm.psr_enabled=1 "* ]]; then
    exit 0
  fi
  sudo install -Dm644 /dev/null "$owed_marker"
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
sudo rm -f "$owed_marker"
