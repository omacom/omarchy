echo "Enable s2idle deep sleep and USB power management on the HP OmniBook Ultra 14"

# See install/hardware/hp/fix-hp-omnibook-ultra-14-sleep.sh. Migrations run once
# per user, so a later user finds the package installed and leaves the machine
# as it is.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree hp,omnibook-ultra-kg0xxx || omarchy-pkg-present hp-omnibook-ultra-14-support; then
  exit 0
fi

# Reliable open-lid s2idle requires linux-omarchy-dtbs >= 7.3-97 (drops
# wakeup-event-action from switch-lid and disables unused uart21 so sync_state
# completes) installed and booted on the running kernel.
dt_root="${OMARCHY_DT_ROOT:-/sys/firmware/devicetree/base}"
dtbs_ver=$(pacman -Q linux-omarchy-dtbs 2>/dev/null | awk '{print $2}') || dtbs_ver=""
if [[ -z $dtbs_ver ]] || (( $(vercmp "$dtbs_ver" 7.3-97) < 0 )); then
  echo "Waiting for linux-omarchy-dtbs >= 7.3-97 before enabling s2idle sleep"
  exit 75
fi

if [[ ! -d $dt_root/gpio-keys/switch-lid || -e $dt_root/gpio-keys/switch-lid/wakeup-event-action ]]; then
  omarchy-state set reboot-required
  echo "Reboot required to load the updated HP OmniBook Ultra 14 device tree before enabling s2idle sleep"
  exit 75
fi

if ! pacman -Si hp-omnibook-ultra-14-support &>/dev/null; then
  echo "Waiting for hp-omnibook-ultra-14-support to land in the configured repositories"
  exit 75
fi

omarchy-pkg-add hp-omnibook-ultra-14-support
sudo udevadm control --reload >/dev/null 2>&1 || true
sudo udevadm trigger --action=change --subsystem-match=platform --subsystem-match=pci >/dev/null 2>&1 || true
