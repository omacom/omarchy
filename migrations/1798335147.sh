echo "Enable Panel Self Refresh on the Microsoft Surface Pro 11 LCD"

# See install/hardware/microsoft/fix-surface-pro-11-boot.sh. Adds
# msm.psr_enabled=1 to the surface-pro-11 boot drop-in and rebuilds the boot
# image once per machine on LCD (X Plus, SoC 615) installs; OLED installs
# already ran migration 1795809357.sh.
rebuild_marker="${OMARCHY_LIMINE_REBUILD_MARKER:-/var/lib/omarchy/migrations/1798335147}"
soc_id="${OMARCHY_SURFACE_PRO11_SOC_ID:-/sys/devices/soc0/soc_id}"

if ! omarchy-hw-aarch64-qualcomm; then
  exit 0
fi

if ! omarchy-hw-match-device-tree microsoft,denali-lcd &&
  ! { omarchy-hw-match-device-tree microsoft,denali && [[ -r $soc_id && $(<"$soc_id") == "615" ]]; }; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/microsoft/fix-surface-pro-11-boot.sh"
'

if [[ ! -e $rebuild_marker ]]; then
  if ! sudo omarchy-boot-rebuild; then
    echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
    exit 1
  fi

  sudo install -Dm644 /dev/null "$rebuild_marker"
  omarchy-state set reboot-required
fi
