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

  source "$OMARCHY_PATH/install/hardware/hp/fix-hp-omnibook-x-flip-audio.sh"

  for uid in 0x9 0xC; do
    if [[ ! -e $fw_dir/8EA2-0-${uid}.bin && ! -e $fw_dir/8EA2-0-${uid}.bin.zst ]]; then
      if [[ -z $spk_id ]]; then
        echo "Unable to determine HP OmniBook X Flip 16 speaker ID from $spkid_var" >&2
        exit 1
      fi
      if [[ ! -e $fw_dir/ti/audio/tas2783/8EA2-${spk_id}-0-${uid}.bin.zst ]]; then
        echo "Waiting for linux-firmware-ti TAS2783 firmware blob 8EA2-${spk_id}-0-${uid}.bin.zst"
        exit 75
      fi
      echo "TAS2783 firmware path 8EA2-0-${uid} is still missing after linking" >&2
      exit 1
    fi
  done

  systemctl --user try-restart wireplumber.service 2>/dev/null || true
fi
