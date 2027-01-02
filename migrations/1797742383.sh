echo "Disable Wi-Fi 7 on Intel BE201 adapters that drop while roaming"

# See install/hardware/intel/fix-wifi7-eht.sh. Existing installs never re-ran
# that leaf after the BE201 PCI ID was missing from it.
if ! omarchy-hw-pci 8086:7740; then
  exit 0
fi

conf=/etc/modprobe.d/iwlwifi-disable-eht.conf
if [[ -f $conf ]] && grep -qE '^[[:space:]]*options[[:space:]]+iwlwifi[[:space:]].*disable_11be=' "$conf"; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/intel/fix-wifi7-eht.sh"
' || exit 1

if [[ -f $conf ]] && grep -qE '^[[:space:]]*options[[:space:]]+iwlwifi[[:space:]].*disable_11be=' "$conf"; then
  omarchy-state set reboot-required
fi
