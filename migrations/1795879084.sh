echo "Bring up the HP OmniBook X Flip 16 speakers and microphones"

# See install/hardware/hp/fix-hp-omnibook-x-flip-audio.sh. Adds missing 3-field
# TAS2783 firmware symlinks matching the board's HPSpeakerID EFI variable and
# restarts WirePlumber so PipeWire probes the card-specific UCM profile shipped
# in omarchy-settings.
if omarchy-hw-x86 && omarchy-hw-match "OmniBook X Flip Laptop 16-cc0"; then
  ucm_conf="/usr/share/alsa/ucm2/conf.d/amd-soundwire/HP-HPOmniBookXFlipLaptop16_cc0xxx-Type1ProductConfigId-8EA2.conf"
  if [[ ! -e $ucm_conf ]]; then
    echo "Waiting for omarchy-settings to install the HP OmniBook X Flip 16 UCM profile"
    exit 75
  fi

  for uid in 0x9 0xC; do
    if [[ ! -e /usr/lib/firmware/8EA2-0-${uid}.bin && ! -e /usr/lib/firmware/8EA2-0-${uid}.bin.zst ]]; then
      if ! compgen -G "/usr/lib/firmware/ti/audio/tas2783/8EA2-*-0-${uid}.bin.zst" >/dev/null; then
        echo "Waiting for linux-firmware-ti TAS2783 firmware blobs"
        exit 75
      fi
    fi
  done

  source "$OMARCHY_PATH/install/hardware/hp/fix-hp-omnibook-x-flip-audio.sh"
  systemctl --user try-restart wireplumber.service 2>/dev/null || true
fi
