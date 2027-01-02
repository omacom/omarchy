if { omarchy-hw-match '^MacBookPro12,1$' && omarchy-hw-pci 14e4:43ba; } ||
  { omarchy-hw-match '^MacBook[89],1$' && omarchy-hw-pci 14e4:43a3; }; then
  # Every sleep that writes a hibernation image saves the driver's state, so each is guarded.
  for unit in systemd-hibernate systemd-hybrid-sleep systemd-suspend-then-hibernate; do
    sudo install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-brcmfmac-hibernate.conf" \
      "/etc/systemd/system/$unit.service.d/omarchy-brcmfmac.conf"
  done
  sudo systemctl daemon-reload
fi
