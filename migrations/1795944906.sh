echo "Cap NVMe APST wake latency"

nvme_rule=/etc/udev/rules.d/60-omarchy-nvme-tuning.rules

if [[ ! -r $nvme_rule ]]; then
  echo "Waiting for omarchy-settings to ship $nvme_rule"
  exit 75
fi

if grep -qx 100000 /sys/class/nvme/nvme*/power/pm_qos_latency_tolerance_us 2>/dev/null; then
  sudo udevadm control --reload
  sudo udevadm trigger --subsystem-match=nvme --action=change
fi
