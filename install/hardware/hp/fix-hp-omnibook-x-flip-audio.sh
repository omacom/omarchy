# TI TAS2783 SoundWire speaker amp firmware on the HP OmniBook X Flip 16-cc0xxx (board 8EA2).
#
# Kernel snd_soc_tas2783_sdw (<= 7.2) requests 3-field firmware filenames
# (8EA2-0-0x9.bin, 8EA2-0-0xC.bin), while linux-firmware-ti ships 4-field blobs
# keyed by BIOS speaker ID (0 = AAC, 1 = FG) under
# ti/audio/tas2783/8EA2-<spkid>-0-0x{9,C}.bin.zst. Read HP's HPSpeakerID EFI
# variable so each machine links its actual speaker vendor's DSP protection
# firmware rather than guessing. Drop this once the kernel driver reads the
# 4-field spkid filename directly.

if omarchy-hw-x86 && omarchy-hw-match "OmniBook X Flip Laptop 16-cc0"; then
  fw_dir=${OMARCHY_HP_OMNIBOOK_FW_DIR:-/usr/lib/firmware}
  spkid_var=${OMARCHY_HP_OMNIBOOK_SPKID_EFIVAR:-/sys/firmware/efi/efivars/HPSpeakerID-c49593a4-d099-419b-a2c3-67e980e61d1e}
  spk_id=""

  if [[ -r $spkid_var ]]; then
    raw_byte=$(tail -c +5 "$spkid_var" 2>/dev/null | head -c 1 | od -An -tu1 | tr -d '[:space:]')
    if [[ $raw_byte =~ ^[0-9]+$ ]]; then
      if (( raw_byte >= 48 && raw_byte <= 57 )); then
        spk_id=$(( raw_byte - 48 ))
      elif (( raw_byte <= 9 )); then
        spk_id=$raw_byte
      fi
    fi
  fi

  if [[ -n $spk_id ]]; then
    for uid in 0x9 0xC; do
      rel_target="ti/audio/tas2783/8EA2-${spk_id}-0-${uid}.bin.zst"
      link_path="$fw_dir/8EA2-0-${uid}.bin.zst"
      if [[ -e $fw_dir/$rel_target && ! -e $link_path && ! -e $fw_dir/8EA2-0-${uid}.bin ]]; then
        if (( EUID == 0 )); then
          ln -sfn "$rel_target" "$link_path"
        else
          sudo ln -sfn "$rel_target" "$link_path"
        fi
      fi
    done
  elif [[ ! -e $fw_dir/8EA2-0-0x9.bin && ! -e $fw_dir/8EA2-0-0x9.bin.zst ]] ||
       [[ ! -e $fw_dir/8EA2-0-0xC.bin && ! -e $fw_dir/8EA2-0-0xC.bin.zst ]]; then
    echo "fix-hp-omnibook-x-flip-audio: unable to read HPSpeakerID from $spkid_var" >&2
  fi
fi
