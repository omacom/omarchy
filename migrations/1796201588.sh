echo "Configure s2idle sleep on the HP OmniBook X 14-kr1xxx"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree hp,omnibook-x14-kr1xxx; then
  exit 0
fi

unit_src="$OMARCHY_PATH/default/systemd/system/omarchy-hp-omnibook-x14-kr1-sleep.service"
unit_dst="/etc/systemd/system/omarchy-hp-omnibook-x14-kr1-sleep.service"
hook_src="$OMARCHY_PATH/default/systemd/system-sleep/hp-omnibook-x14-kr1-sleep"
hook_dst="/usr/lib/systemd/system-sleep/hp-omnibook-x14-kr1-sleep"

if [[ ! -f $unit_src || ! -f $hook_src ]]; then
  echo "Waiting for the omarchy-settings package that ships the HP OmniBook sleep service and hook" >&2
  exit 75
fi

if [[ -f $unit_dst && -x $hook_dst &&
  ! -e /etc/systemd/sleep.conf.d/60-hp-omnibook-x14-kr1.conf &&
  ! -e /etc/udev/rules.d/90-hp-omnibook-x14-kr1-sleep.rules ]] &&
  cmp -s "$unit_src" "$unit_dst" &&
  cmp -s "$hook_src" "$hook_dst" &&
  systemctl is-enabled -q omarchy-hp-omnibook-x14-kr1-sleep.service 2>/dev/null; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" \
  bash -euo pipefail -c 'source "$OMARCHY_PATH/install/hardware/hp/fix-hp-omnibook-x14-kr1-sleep.sh"'
