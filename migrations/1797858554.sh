echo "Lower the Bluetooth LE discovery scan duty so a scan left running cannot starve Bluetooth audio"

conf=/etc/bluetooth/main.conf
helper=/usr/bin/omarchy-apply-bluetooth-scan-duty

[[ -f $conf ]] || exit 0
(( EUID == 0 )) || id -nG | grep -qw wheel || exit 0

# Another user may have already applied the machine-wide setting.
if [[ -r $conf && -x $helper ]] && "$helper" --check; then
  exit 0
fi

if [[ ! -x $helper ]] || ! sudo -n true 2>/dev/null; then
  echo "Waiting for the packaged Bluetooth scan duty helper and sudo authorization. Run omarchy update to apply it."
  exit 75
fi

# Left for the next start of Bluetooth: a restart now would drop connected headphones, keyboards and mice.
sudo -n "$helper" --no-restart
