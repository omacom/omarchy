echo "Install dnsmasq for NetworkManager Wi-Fi sharing"

if omarchy-pkg-missing dnsmasq; then
  omarchy-pkg-add dnsmasq
fi
