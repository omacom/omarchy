# New installs get BlueZ device privacy, so Bluetooth LE controllers such as Xbox Series pads keep their pairing.
# Only while no LE device is paired: one paired before may not recognise the private address and need pairing again.

if ! grep -qs -E '^\[(LongTermKey|PeripheralLongTermKey|SlaveLongTermKey)\]' /var/lib/bluetooth/*/*/info; then
  omarchy-apply-bluetooth-privacy
fi
