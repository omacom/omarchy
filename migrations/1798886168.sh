echo "Configure PipeWire microphone gain filter for MacBookAir9,1"

omarchy-hw-pci 106b:1801 106b:1802 && omarchy-hw-match "^MacBookAir9,1$" || exit 0

[[ ! -e /etc/pipewire/pipewire.conf.d/90-apple-t2-mic-boost.conf ]] || exit 0

fix_script="$OMARCHY_PATH/install/hardware/apple/fix-mba9-1-mic-gain.sh"
if [[ ! -r $fix_script ]]; then
  echo "Waiting for fix-mba9-1-mic-gain.sh to be installed"
  exit 75
fi

omarchy-pkg-add lsp-plugins-lv2

sudo env \
  OMARCHY_IMAGE_DEFERRED_HARDWARE=1 \
  OMARCHY_PATH="$OMARCHY_PATH" \
  PATH="$OMARCHY_PATH/bin:$PATH" \
  bash -euo pipefail -c 'source "$1"' _ "$fix_script"

if systemctl --user is-active --quiet pipewire.service 2>/dev/null; then
  systemctl --user try-restart wireplumber.service pipewire.service pipewire-pulse.service || true
fi
