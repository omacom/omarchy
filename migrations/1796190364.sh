echo "Enable Bluetooth device privacy so Xbox controllers keep their pairing"

# Xbox controller support installed before the installer set this up leaves
# BLE controllers flashing after pairing. Controllers paired before the change
# must be forgotten and paired again to pick up the identity key.
if omarchy-pkg-present xpadneo-dkms || omarchy-pkg-present xpadneo; then
  omarchy-apply-bluetooth-privacy
  echo "If an Xbox controller still flashes after pairing, forget it and pair it again."
fi
