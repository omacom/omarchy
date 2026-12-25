# Keep the Realtek RT721-SDCA SoundWire headset codec awake on the ASUS ProArt
# PX13 (HN7306EA). Once rt721-sdca enters runtime suspend on kernel 7.3,
# rt721_sdca_dev_resume() can fail regcache_sync() and return -ENODATA when
# opening the headphone/headset PCMs, causing PipeWire to reject the HiFi verb.

if omarchy-hw-match "ProArt PX13 HN7306EA"; then
  install -Dm644 "$OMARCHY_PATH/default/udev/asus-px13-rt721-soundwire.rules" \
    /etc/udev/rules.d/90-asus-px13-rt721-soundwire.rules
  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    udevadm control --reload-rules &&
      timeout 15s udevadm trigger --action=change --subsystem-match=soundwire --sysname-match='sdw:*:025d:0721:*' --settle || true
  fi
fi
