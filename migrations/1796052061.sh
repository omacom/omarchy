echo "Enable nvidia-powerd Dynamic Boost on supported NVIDIA laptops"

if omarchy-hw-aarch64-n1x || ! omarchy-hw-nvidia-gsp || ! omarchy-battery-present ||
  ! compgen -G "/sys/bus/acpi/devices/NVDA0820:*" >/dev/null; then
  exit 0
fi

if [[ ! -f /usr/lib/systemd/system/nvidia-powerd.service ]]; then
  exit 0
fi

state=$(systemctl is-enabled nvidia-powerd.service 2>/dev/null || true)
case $state in
  enabled | enabled-runtime | masked | masked-runtime) exit 0 ;;
esac

sudo systemctl enable nvidia-powerd.service
sudo systemctl start nvidia-powerd.service ||
  echo "nvidia-powerd failed to start; see journalctl -u nvidia-powerd"
