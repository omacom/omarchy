echo "Bring up ASUS ProArt PX13 (HN7306EA) speakers, microphone, and RT721 SoundWire rule"

# The generic AMD SoundWire UCM profile cannot load on the ProArt PX13 HN7306EA
# because alsa-ucm-conf 1.2.16.1 lacks sof-soundwire/tas2783.conf, leaving
# PipeWire on Dummy Output with no microphone. The board profile ships in
# omarchy-settings, and the udev rule prevents rt721-sdca from entering runtime
# suspend where resume fails with -ENODATA.
if ! omarchy-hw-match "ProArt PX13 HN7306EA"; then
  exit 0
fi

ucm_profile="/usr/share/alsa/ucm2/AMD/amd-soundwire/ASUS-PROART-PX13-HN7306EA.conf"
source_rule="$OMARCHY_PATH/default/udev/asus-px13-rt721-soundwire.rules"
target_rule="/etc/udev/rules.d/90-asus-px13-rt721-soundwire.rules"

if [[ ! -f $ucm_profile || ! -f $source_rule ]]; then
  echo "Waiting for omarchy-settings to deliver the ProArt PX13 audio profile and udev rule"
  exit 75
fi

if ! cmp -s "$source_rule" "$target_rule" 2>/dev/null; then
  sudo install -Dm644 "$source_rule" "$target_rule"
  if sudo udevadm control --reload-rules &&
    sudo timeout 15s udevadm trigger --action=change --subsystem-match=soundwire --sysname-match='sdw:*:025d:0721:*' --settle; then
    # The kernel can accept the power setting even when the codec fails to resume.
    for codec in /sys/bus/soundwire/devices/sdw:*:025d:0721:*; do
      if [[ -r $codec/power/runtime_status ]] && [[ $(<"$codec/power/runtime_status") == "error" ]]; then
        omarchy-state set reboot-required
        break
      fi
    done
  else
    omarchy-state set reboot-required
  fi
fi

systemctl --user try-restart wireplumber.service 2>/dev/null || true
