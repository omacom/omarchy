echo "Disable spurious PCIe Wi-Fi and ADSP GLINK sleep wakeups on Qualcomm Snapdragon machines"

if ! omarchy-hw-aarch64-qualcomm; then
  exit 0
fi

rules_file="/etc/udev/rules.d/90-omarchy-qualcomm-sleep-wakeups.rules"
if [[ -f $rules_file ]] &&
  grep -qF 'ATTR{vendor}=="0x17cb"' "$rules_file" &&
  grep -qF 'ATTR{device/rpmsg_name}=="lpass"' "$rules_file"; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/qualcomm/sleep-wakeups.sh"
'
