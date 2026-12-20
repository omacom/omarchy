echo "Enable early-boot Bluetooth HID bond sync"

unit=/etc/systemd/system/omarchy-bluetooth-boot-sync.service
state=$(systemctl is-enabled omarchy-bluetooth-boot-sync.service 2>/dev/null || true)
case $state in
  masked | masked-runtime) exit 0 ;;
esac

# Check persistent mask symlinks before -f, since /dev/null is not a regular file.
if [[ -L $unit && $(readlink -f "$unit" 2>/dev/null || true) == /dev/null ]]; then
  exit 0
fi

if [[ ! -f $unit ]]; then
  echo "Waiting for omarchy-settings with omarchy-bluetooth-boot-sync.service"
  exit 75
fi

case $state in
  enabled | enabled-runtime)
    if ! systemctl is-active --quiet omarchy-bluetooth-boot-sync.service 2>/dev/null; then
      sudo systemctl start --no-block omarchy-bluetooth-boot-sync.service || true
    fi
    exit 0
    ;;
esac

sudo systemctl enable --now omarchy-bluetooth-boot-sync.service
