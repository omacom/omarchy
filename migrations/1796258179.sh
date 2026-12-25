echo "Clamp Intel RAPL power limits to hardware TDP on pre-T2 Intel MacBooks"

if omarchy-hw-aarch64-apple || ! omarchy-hw-intel || ! omarchy-battery-present; then
  exit 0
fi

sys_vendor=$(cat /sys/class/dmi/id/sys_vendor 2>/dev/null || true)
if [[ $sys_vendor != Apple* ]]; then
  exit 0
fi

if omarchy-hw-pci 106b:1801 106b:1802; then
  exit 0
fi

marker=/var/lib/omarchy/migrations/1796258179-apple-intel-power-limit
if [[ -e $marker ]]; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/apple/fix-intel-power-limit.sh"
  modprobe intel_rapl_msr 2>/dev/null || true
  udevadm control --reload-rules
  systemctl daemon-reload
  if systemctl is-active --quiet thermald.service; then
    systemctl restart thermald.service
  else
    /usr/bin/omarchy-hw-apple-intel-power-limit --wait || true
  fi
  install -Dm644 /dev/null /var/lib/omarchy/migrations/1796258179-apple-intel-power-limit
'
