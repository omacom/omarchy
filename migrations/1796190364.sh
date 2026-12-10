echo "Enable Bluetooth device privacy so Xbox controllers keep their pairing"

# Xbox controller support installed before the installer set this up leaves
# BLE controllers flashing after pairing. Controllers paired before the change
# must be forgotten and paired again to pick up the identity key. Only where
# someone ran the Xbox installer: xpadneo itself becomes a default package, and
# turning privacy on can make other LE devices paired here need pairing again.
if omarchy-pkg-present xpadneo-dkms || [[ -e /etc/modules-load.d/xpadneo.conf ]]; then
  # Only enable privacy automatically when the privileged check confirms there are no paired devices.
  # sudo -n: without cached credentials, as from the login reminder, it gives the advice below instead of a password prompt.
  if bonds=$(sudo -n bash -c 'compgen -G "/var/lib/bluetooth/*/*/info" >/dev/null || echo none' 2>/dev/null) &&
    [[ $bonds == "none" ]]; then
    # Left for the next start of Bluetooth: a device connected without pairing would drop on a restart.
    omarchy-apply-bluetooth-privacy --no-restart
    echo "If an Xbox controller still flashes after pairing, forget it and pair it again."
  else
    omarchy-apply-bluetooth-privacy --check || echo "If Bluetooth Xbox controllers keep flashing after pairing, run omarchy-apply-bluetooth-privacy. Other Bluetooth LE devices may then need pairing again."
  fi
fi
