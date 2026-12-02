echo "Configure thermald fallback for Intel Macs without DPTF"

if omarchy-hw-aarch64-apple || ! omarchy-hw-intel || ! omarchy-battery-present; then
  exit 0
fi

sys_vendor=$(cat /sys/class/dmi/id/sys_vendor 2>/dev/null || true)
if [[ $sys_vendor != Apple* ]]; then
  exit 0
fi

config=/etc/thermald/thermal-conf.xml
restart_pending=/var/lib/omarchy/migrations/1796157039-thermald-restart
if [[ ! -e $restart_pending && ( -e $config || -L $config ) ]] || ! omarchy-pkg-present thermald; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  config=$1
  restart_pending=$2
  exec 9>/run/lock/omarchy-thermald-migration.lock
  flock 9

  if [[ ! -e $config && ! -L $config ]]; then
    # Keep the restart pending until it succeeds, even if the config is already on disk.
    if systemctl is-active --quiet thermald.service; then
      install -Dm644 /dev/null "$restart_pending"
    fi
    source "$OMARCHY_PATH/install/hardware/apple/fix-thermald.sh"
  fi

  if [[ -e $restart_pending ]]; then
    if [[ -f $config ]]; then
      systemctl restart thermald.service
    fi
    rm -f "$restart_pending"
  fi
' bash "$config" "$restart_pending"
