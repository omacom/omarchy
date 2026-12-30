echo "Load the audio profiles on the Google Pixelbook (Eve)"

(( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]] || exit 0

pending=/var/lib/omarchy/migrations/1798584868-rebuild
source "$OMARCHY_PATH/install/hardware/google/fix-pixelbook-eve-audio.sh" --rebuild-marker "$pending"

# AVS can load before the root filesystem when included in mkinitcpio's MODULES.
if [[ -e $pending ]]; then
  sudo omarchy-boot-rebuild
  omarchy-state set reboot-required
  sudo rm -f "$pending"
fi
