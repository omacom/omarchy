echo "Enable s2idle deep sleep and USB power management on the Acer Swift Spin 14 AI"

# See install/hardware/acer/fix-acer-swift-spin-14-ai-sleep.sh.
# Migrations run once per user, so a later user finds qualcomm-glymur-power
# already installed and leaves the machine as it is.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree acer,swift-sfsp14-q51t || omarchy-pkg-present qualcomm-glymur-power; then
  exit 0
fi

# A custom kernel or boot loader never boots linux-omarchy-dtbs's tree.
omarchy-pkg-present linux-omarchy-dtbs || exit 0
backends=$(omarchy-boot-backend --managed) || exit 75
[[ $backends != "none" ]] || exit 0

# Full sync_state() completion and reliable open-lid s2idle require
# linux-omarchy-dtbs >= 7.3-221 installed and booted on the running kernel.
dt_root="${OMARCHY_DT_ROOT:-/sys/firmware/devicetree/base}"
dtbs_ver=$(pacman -Q linux-omarchy-dtbs 2>/dev/null | awk '{print $2}') || dtbs_ver=""
if [[ -z $dtbs_ver ]] || (( $(vercmp "$dtbs_ver" 7.3-221) < 0 )); then
  echo "Waiting for linux-omarchy-dtbs >= 7.3-221 before enabling s2idle sleep"
  exit 75
fi

if [[ ! -d $dt_root/gpio-keys/switch-lid || -e $dt_root/gpio-keys/switch-lid/wakeup-event-action ]]; then
  # A pinned tree survives every UKI rebuild. Secure Boot uses the signed
  # kernel's embedded trees instead of uki.conf.
  if ! grep -Fqx '# BEGIN OMARCHY QUALCOMM DEVICE TREES' /etc/kernel/uki.conf 2>/dev/null; then
    [[ $backends == "systemd-boot" ]] && grep -qx 'secure_boot=enabled' /var/lib/omarchy/boot/state 2>/dev/null || exit 0
  fi

  omarchy-state set reboot-required
  echo "Reboot required to load the updated Acer Swift Spin 14 AI device tree before enabling s2idle sleep"
  exit 75
fi

avail_ver=$(LC_ALL=C pacman -Si qualcomm-glymur-power 2>/dev/null | awk -F': *' '$1 ~ /^Version/ { print $2; exit }') || avail_ver=""
if [[ -z $avail_ver ]] || (( $(vercmp "$avail_ver" 1-2) < 0 )); then
  echo "Waiting for qualcomm-glymur-power >= 1-2 to land in the configured repositories"
  exit 75
fi

omarchy-pkg-add qualcomm-glymur-power
sudo udevadm control --reload >/dev/null 2>&1 || true
sudo udevadm trigger --action=change --subsystem-match=platform --subsystem-match=pci >/dev/null 2>&1 || true
