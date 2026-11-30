echo "Enable nvidia-powerd Dynamic Boost on supported NVIDIA laptops"

if ! omarchy-hw-nvidia-gsp || ! omarchy-battery-present ||
  ! compgen -G "/sys/bus/acpi/devices/NVDA0820:*" >/dev/null; then
  exit 0
fi

if [[ ! -f /usr/lib/systemd/system/nvidia-powerd.service ]]; then
  exit 0
fi

if ! systemctl is-enabled --quiet nvidia-powerd.service 2>/dev/null ||
  ! systemctl is-active --quiet nvidia-powerd.service 2>/dev/null; then
  sudo systemctl enable --now nvidia-powerd.service
fi
