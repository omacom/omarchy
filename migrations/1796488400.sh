echo "Let the ThinkPad X1 Carbon Gen 11 reach S0ix by powering off its NVMe root port in s2idle"

# See install/hardware/lenovo/fix-thinkpad-x1-carbon-gen11-sleep.sh.
if ! omarchy-hw-x86 || ! omarchy-hw-match "ThinkPad X1 Carbon Gen 11"; then
  exit 0
fi

unit=omarchy-thinkpad-x1-carbon-gen11-sleep.service

state=$(systemctl is-enabled "$unit" 2>/dev/null || true)
case $state in
  enabled | enabled-runtime | masked | masked-runtime) exit 0 ;;
esac

sudo install -Dm644 "$OMARCHY_PATH/default/systemd/system/$unit" "/etc/systemd/system/$unit"
sudo systemctl daemon-reload
sudo systemctl enable --now "$unit"
