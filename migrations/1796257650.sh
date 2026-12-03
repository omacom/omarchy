echo "Enable s2idle deep sleep and USB power management on the HP OmniBook Ultra 14"

# See install/hardware/hp/fix-hp-omnibook-ultra-14-sleep.sh. Migrations run once
# per user, so a later user finds the package installed and leaves the machine
# as it is.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree hp,omnibook-ultra-kg0xxx || omarchy-pkg-present hp-omnibook-ultra-14-support; then
  exit 0
fi

if ! pacman -Si hp-omnibook-ultra-14-support &>/dev/null; then
  echo "Waiting for hp-omnibook-ultra-14-support to land in the configured repositories"
  exit 75
fi

omarchy-pkg-add hp-omnibook-ultra-14-support
sudo udevadm control --reload >/dev/null 2>&1 || true
sudo udevadm trigger --action=change --subsystem-match=platform --subsystem-match=pci >/dev/null 2>&1 || true

# Open-lid s2idle also needs linux-omarchy-dtbs >= 7.3-97 booted (which drops
# wakeup-event-action from gpio-keys/switch-lid).
if [[ -e /sys/firmware/devicetree/base/gpio-keys/switch-lid/wakeup-event-action ]]; then
  omarchy-state set reboot-required
fi
