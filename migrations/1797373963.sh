echo "Lift the boot-time power limit on AC on the Lenovo Yoga Pro 9 15N1X11"

if ! omarchy-hw-aarch64-n1x || ! omarchy-hw-match "Yoga Pro 9 15N1X11"; then
  exit 0
fi

unit_src="$OMARCHY_PATH/default/systemd/system/omarchy-yoga-pro9-n1x-power.service"
unit_dst="/etc/systemd/system/omarchy-yoga-pro9-n1x-power.service"

if [[ ! -f $unit_src ]]; then
  echo "Waiting for the omarchy package that ships the Yoga Pro 9 power service" >&2
  exit 75
fi

if [[ -f $unit_dst ]] && cmp -s "$unit_src" "$unit_dst" &&
  systemctl is-enabled -q omarchy-yoga-pro9-n1x-power.service 2>/dev/null; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" \
  bash -euo pipefail -c 'source "$OMARCHY_PATH/install/hardware/lenovo/fix-yoga-pro9-n1x-power.sh"'
