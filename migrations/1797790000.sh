echo "Enable early-boot Bluetooth HID bond sync"

(( EUID == 0 )) || id -nG | grep -qw wheel || exit 0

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

if [[ $state == enabled || $state == enabled-runtime ]] &&
  systemctl is-active --quiet omarchy-bluetooth-boot-sync.service 2>/dev/null; then
  exit 0
fi

as_root() {
  if (( EUID == 0 )); then
    "$@"
  else
    sudo -n "$@"
  fi
}

if (( EUID != 0 )) && ! sudo -n true 2>/dev/null; then
  echo "Waiting for sudo authorization to enable omarchy-bluetooth-boot-sync.service"
  exit 75
fi

if [[ $state == enabled || $state == enabled-runtime ]]; then
  as_root systemctl start --no-block omarchy-bluetooth-boot-sync.service || true
else
  as_root systemctl enable --now omarchy-bluetooth-boot-sync.service
fi
