echo "Configure s2idle sleep on the HP OmniBook X 14-kr1xxx"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree hp,omnibook-x14-kr1xxx; then
  exit 0
fi

sleep_conf_dir=${OMARCHY_HP_OMNIBOOK_X14_KR1_SLEEP_CONF_DIR:-/etc/systemd/sleep.conf.d}
udev_rules_dir=${OMARCHY_HP_OMNIBOOK_X14_KR1_UDEV_RULES_DIR:-/etc/udev/rules.d}
system_sleep_dir=${OMARCHY_HP_OMNIBOOK_X14_KR1_SYSTEM_SLEEP_DIR:-/usr/lib/systemd/system-sleep}
hook_src="$OMARCHY_PATH/default/systemd/system-sleep/hp-omnibook-x14-kr1-sleep"

if [[ -f $sleep_conf_dir/60-hp-omnibook-x14-kr1.conf &&
  -f $udev_rules_dir/90-hp-omnibook-x14-kr1-sleep.rules &&
  -x $system_sleep_dir/hp-omnibook-x14-kr1-sleep ]] &&
  cmp -s "$hook_src" "$system_sleep_dir/hp-omnibook-x14-kr1-sleep"; then
  exit 0
fi

# Skip cleanly when the user removed linux-omarchy or booted another kernel so
# this migration never blocks later migrations indefinitely.
kernel_pkg_ver=$(pacman -Q linux-omarchy 2>/dev/null | awk '{print $2}') || kernel_pkg_ver=""
if [[ -z $kernel_pkg_ver ]]; then
  exit 0
fi

running_kernel=$(uname -r)
if [[ $running_kernel != *-omarchy ]]; then
  exit 0
fi

# Activating s2idle requires linux-omarchy >= 7.3.6-23 (gcc-glymur PCIe GDSC
# collapse-voting and pipe clock retention fixes) both installed and running;
# earlier linux-omarchy kernels suffer PS_HOLD resets during CX collapse.
if (( $(vercmp "$kernel_pkg_ver" 7.3.6-23) < 0 )); then
  echo "Waiting for linux-omarchy >= 7.3.6-23 before configuring s2idle sleep"
  exit 75
fi

running_ver=${running_kernel%-omarchy}
if (( $(vercmp "$running_ver" 7.3.6-23) < 0 )); then
  omarchy-state set reboot-required
  echo "Reboot required to load linux-omarchy >= 7.3.6-23 before configuring s2idle sleep"
  exit 75
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_SLEEP_CONF_DIR="$sleep_conf_dir" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_UDEV_RULES_DIR="$udev_rules_dir" \
  OMARCHY_HP_OMNIBOOK_X14_KR1_SYSTEM_SLEEP_DIR="$system_sleep_dir" \
  bash -euo pipefail -c 'source "$OMARCHY_PATH/install/hardware/hp/fix-hp-omnibook-x14-kr1-sleep.sh"'
