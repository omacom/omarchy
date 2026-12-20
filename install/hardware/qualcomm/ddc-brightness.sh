# Qualcomm Snapdragon DP AUX DDC buses, for the active desktop user, so the
# brightness keys can adjust an external monitor.

rules_dir=${OMARCHY_QUALCOMM_DDC_RULES_DIR:-/etc/udev/rules.d}

if omarchy-hw-aarch64-qualcomm; then
  # Without access to the DP AUX I2C buses, ddcutil fails with EACCES and the
  # brightness keys leave an external monitor unchanged.
  install -Dm644 "$OMARCHY_PATH/default/udev/qualcomm-ddc.rules" \
    "$rules_dir/70-qualcomm-ddc.rules"

  # An image's first boot runs this after udev has added the I2C devices, so
  # the rule would only apply from the next boot. Only there, as in
  # raspberry-pi-4.sh: an install writes it before the first boot.
  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    udevadm control --reload || true
    udevadm trigger --action=add --subsystem-match=i2c-dev || true
  fi
fi
