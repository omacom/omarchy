echo "Enable cpuidle TEO governor and cap NVMe APST wake latency"

nvme_rule=/etc/udev/rules.d/60-omarchy-nvme-tuning.rules
rebuild_marker=/var/lib/omarchy/migrations/1795944906-boot

if [[ ! -r $nvme_rule ]]; then
  echo "Waiting for omarchy-settings to ship $nvme_rule"
  exit 75
fi

if grep -qx 100000 /sys/class/nvme/nvme*/power/pm_qos_latency_tolerance_us 2>/dev/null; then
  sudo udevadm control --reload
  sudo udevadm trigger --subsystem-match=nvme --action=change
fi

backends=$(omarchy-boot-backend --managed 2>/dev/null || true)
if [[ ! -e $rebuild_marker && -n $backends && $backends != "none" ]] &&
  ! grep -Eq '(^|[[:space:]])cpuidle\.governor=' /proc/cmdline; then
  if ! sudo omarchy-boot-rebuild; then
    echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
    exit 1
  fi
  sudo install -Dm644 /dev/null "$rebuild_marker"
  omarchy-state set reboot-required
fi
