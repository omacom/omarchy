echo "Enable s2idle deep sleep and USB power management on the Lenovo IdeaPad Slim 5 15Q8Y11"

# See install/hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-sleep.sh.
# Migrations run once per user, so a later user finds qualcomm-glymur-power
# >= 1-3 already installed and leaves the machine as it is.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree lenovo,ideapad-slim5x-15q8y11; then
  exit 0
fi

installed_ver=$(pacman -Q qualcomm-glymur-power 2>/dev/null | awk '{print $2}') || installed_ver=""
if [[ -n $installed_ver ]] && (( $(vercmp "$installed_ver" 1-3) >= 0 )); then
  exit 0
fi

# A custom kernel or boot loader never boots linux-omarchy-dtbs's tree.
omarchy-pkg-present linux-omarchy-dtbs || exit 0
backends=$(omarchy-boot-backend --managed) || exit 75
[[ $backends != "none" ]] || exit 0

# Reliable open-lid s2idle requires
# linux-omarchy-dtbs >= 7.3-225 installed and booted on the running kernel.
dt_root="${OMARCHY_DT_ROOT:-/sys/firmware/devicetree/base}"
dtbs_ver=$(pacman -Q linux-omarchy-dtbs 2>/dev/null | awk '{print $2}') || dtbs_ver=""
if [[ -z $dtbs_ver ]] || (( $(vercmp "$dtbs_ver" 7.3-225) < 0 )); then
  echo "Waiting for linux-omarchy-dtbs >= 7.3-225 before enabling s2idle sleep"
  exit 75
fi

if [[ ! -d $dt_root/gpio-keys/switch-lid || -e $dt_root/gpio-keys/switch-lid/wakeup-event-action ]]; then
  # A pinned tree survives every UKI rebuild. Secure Boot uses the signed
  # kernel's embedded trees instead of uki.conf.
  if ! grep -Fqx '# BEGIN OMARCHY QUALCOMM DEVICE TREES' /etc/kernel/uki.conf 2>/dev/null; then
    [[ $backends == "systemd-boot" ]] && grep -qx 'secure_boot=enabled' /var/lib/omarchy/boot/state 2>/dev/null || exit 0
  fi

  omarchy-state set reboot-required
  echo "Reboot required to load the updated Lenovo IdeaPad Slim 5 15Q8Y11 device tree before enabling s2idle sleep"
  exit 75
fi

avail_ver=$(LC_ALL=C pacman -Si qualcomm-glymur-power 2>/dev/null | awk -F': *' '$1 ~ /^Version/ { print $2; exit }') || avail_ver=""
if [[ -z $avail_ver ]] || (( $(vercmp "$avail_ver" 1-3) < 0 )); then
  echo "Waiting for qualcomm-glymur-power >= 1-3 to land in the configured repositories"
  exit 75
fi

if [[ -n $installed_ver ]]; then
  sudo pacman -S --noconfirm --needed qualcomm-glymur-power
else
  omarchy-pkg-add qualcomm-glymur-power
fi
sudo udevadm control --reload >/dev/null 2>&1 || true
sudo udevadm trigger --action=change --subsystem-match=platform --subsystem-match=pci >/dev/null 2>&1 || true
