echo "Enable the ASUS Zenbook A14 (UX3407NA) front camera relay and tuning"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree asus,zenbook-a14-ux3407na; then
  exit 0
fi

if omarchy-pkg-missing asus-zenbook-a14-ux3407na-support; then
  if ! pacman -Si asus-zenbook-a14-ux3407na-support >/dev/null 2>&1; then
    echo "Waiting for asus-zenbook-a14-ux3407na-support to land in the repository"
    exit 75
  fi

  omarchy-pkg-add asus-zenbook-a14-ux3407na-support
  sudo modprobe v4l2loopback || true
  sudo udevadm control --reload-rules || true
  sudo udevadm trigger --subsystem-match=dma_heap || true
  omarchy-state set reboot-required
fi

if ! omarchy-camera-tuning on; then
  echo "Camera tuning not applied yet. After logging in, run: omarchy camera tuning on" >&2
  exit 1
fi
