echo "Disable Wi-Fi power save on Intel BE211"

omarchy-hw-pci 8086:e440 || exit 0
[[ -x /usr/bin/omarchy-network-wifi-powersave ]] || exit 0

if grep -qF '0x8086:0xe440' /usr/bin/omarchy-network-wifi-powersave; then
  echo "Waiting for updated omarchy-network-wifi-powersave before disabling BE211 Wi-Fi power save"
  exit 75
fi

sudo /usr/bin/omarchy-network-wifi-powersave auto
