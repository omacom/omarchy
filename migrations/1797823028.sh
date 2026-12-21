echo "Install shared Qualcomm Snapdragon X2 (Glymur) power and deep-sleep plumbing"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree qcom,glymur; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/qualcomm/glymur-power.sh"
'

# If the running device tree still carries a rising-edge lid wakeup action,
# wait for a reboot onto a fixed linux-omarchy-dtbs before finishing s2idle
# activation.
if [[ -e /sys/firmware/devicetree/base/gpio-keys/switch-lid/wakeup-event-action ]]; then
  omarchy-state set reboot-required
  exit 75
fi
