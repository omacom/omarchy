echo "Enable Bluetooth device privacy so Xbox controllers keep their pairing"

# Xbox controller support installed before the installer set this up leaves
# BLE controllers flashing after pairing. Controllers paired before the change
# must be forgotten and paired again to pick up the identity key. Only where
# someone ran the Xbox installer: xpadneo itself becomes a default package, and
# turning privacy on can make other LE devices paired here need pairing again.
if omarchy-pkg-present xpadneo-dkms || [[ -e /etc/modules-load.d/xpadneo.conf ]]; then
  omarchy-apply-bluetooth-privacy
  echo "If an Xbox controller still flashes after pairing, forget it and pair it again."
fi
