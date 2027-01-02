echo "Set up Bluetooth on the Samsung Galaxy Book4 Edge 15"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree samsung,galaxy-book4-edge-15; then
  exit 0
fi

(( EUID == 0 )) || id -nG | grep -qw wheel || exit 0

if [[ -f /etc/systemd/system/omarchy-galaxy-book4-edge-15-bluetooth@.service &&
  -f /etc/udev/rules.d/63-omarchy-galaxy-book4-edge-15-bluetooth.rules ]]; then
  exit 0
fi

if [[ ! -x /usr/bin/omarchy-hw-galaxy-book4-edge-15-bluetooth ||
  ! -f /usr/share/omarchy/default/systemd/system/omarchy-galaxy-book4-edge-15-bluetooth@.service ||
  ! -f /usr/share/omarchy/default/udev/galaxy-book4-edge-15-bluetooth.rules ]]; then
  echo "Waiting for the Galaxy Book4 Edge 15 Bluetooth files from omarchy and omarchy-settings"
  exit 75
fi

if ! sudo -n true 2>/dev/null; then
  echo "Waiting for sudo authorization. Run omarchy update as a wheel user."
  exit 75
fi

sudo -n env OMARCHY_PATH=/usr/share/omarchy bash -euo pipefail /usr/share/omarchy/install/hardware/samsung/galaxy-book4-edge-15.sh
echo "If you previously set a Bluetooth address by hand, you may need to pair your devices again after reboot."
