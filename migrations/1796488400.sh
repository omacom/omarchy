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

unit_file="$OMARCHY_PATH/default/systemd/system/$unit"
table_file=/usr/share/omarchy/default/acpi/thinkpad-x1-carbon-gen11-peg0-rtd3.aml
if [[ ! -f $unit_file || ! -f $table_file ]]; then
  echo "Waiting for omarchy-settings to provide the ThinkPad sleep unit and ACPI table"
  exit 75
fi

sudo install -Dm644 "$unit_file" "/etc/systemd/system/$unit"
sudo systemctl daemon-reload
# A failed start leaves the unit disabled so the next migration run retries it.
sudo systemctl start "$unit"
sudo systemctl enable "$unit"
