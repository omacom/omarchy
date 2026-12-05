echo "Install Wi-Fi hotspot dependencies"

for package in dnsmasq iw; do
  if omarchy-pkg-missing "$package"; then
    omarchy-pkg-add "$package"
  fi
done
