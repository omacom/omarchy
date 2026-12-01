echo "Configure thermald fallback for Intel Macs without DPTF"

if omarchy-hw-aarch64-apple || ! omarchy-hw-intel || ! omarchy-battery-present; then
  exit 0
fi

sys_vendor=$(cat /sys/class/dmi/id/sys_vendor 2>/dev/null || true)
if [[ $sys_vendor != Apple* ]]; then
  exit 0
fi

if [[ -e /etc/thermald/thermal-conf.xml ]] || ! omarchy-pkg-present thermald; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/apple/fix-thermald.sh"
  if [[ -f /etc/thermald/thermal-conf.xml ]] && systemctl is-active --quiet thermald.service; then
    systemctl restart thermald.service
  fi
'
