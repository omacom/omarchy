echo "Disable Wi-Fi power save on Qualcomm QCC2072"

omarchy-hw-pci 17cb:1112 || exit 0
[[ -x /usr/bin/omarchy-network-wifi-powersave ]] || exit 0

if grep -qF '0x17cb:0x1112' /usr/bin/omarchy-network-wifi-powersave; then
  echo "Waiting for updated omarchy-network-wifi-powersave before disabling QCC2072 Wi-Fi power save"
  exit 75
fi

sudo /usr/bin/omarchy-network-wifi-powersave auto
