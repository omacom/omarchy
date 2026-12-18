echo "Apply GPD Pocket 4 boot and touchscreen orientation"

marker="${OMARCHY_GPD_MIGRATION_MARKER:-/var/lib/omarchy/migrations/1788852858}"

# Machine-wide setup, but migration completion is recorded per user. A second
# account on the same Pocket 4 must not repeat privileged setup or wait on
# sudo access it does not have.
if [[ -e $marker ]]; then
  exit 0
fi

if omarchy-hw-gpd-pocket-4; then
  source "$OMARCHY_PATH/install/hardware/gpd-pocket-4.sh"

  # Boot entries must contain the new orientation before requesting reboot.
  # Fixed session orientation is supplied by the Hyprland defaults.
  sudo omarchy-boot-rebuild
  omarchy-state set reboot-required
  sudo install -Dm644 /dev/null "$marker"
fi
