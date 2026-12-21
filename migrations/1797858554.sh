echo "Lower the Bluetooth LE discovery scan duty so a scan left running cannot starve Bluetooth audio"

[[ -f /etc/bluetooth/main.conf ]] || exit 0
(( EUID == 0 )) || id -nG | grep -qw wheel || exit 0

if [[ ! -x /usr/bin/omarchy-apply-bluetooth-scan-duty ]] || ! sudo -n true 2>/dev/null; then
  echo "Waiting for the packaged Bluetooth scan duty helper and sudo authorization. Run omarchy update to apply it."
  exit 75
fi

# Left for the next start of Bluetooth: a restart now would drop connected headphones, keyboards and mice.
sudo -n /usr/bin/omarchy-apply-bluetooth-scan-duty --no-restart
