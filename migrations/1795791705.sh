echo "Enable power tuning and PSCI deep sleep on the ASUS Zenbook 14 (UX3480QA)"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match "UX3480QA"; then
  exit 0
fi

dt_root="${OMARCHY_DT_ROOT:-/sys/firmware/devicetree/base}"

# Apply USB/PHY runtime PM + webcam wakeup rules immediately; safe on any
# kernel/DTB version. (Wi-Fi power save on WCN6855 is handled dynamically on
# battery by omarchy-network-wifi-powersave.)
sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/asus/fix-asus-zenbook-14-ux3480qa-power.sh"
'

# Switching from s2idle to PSCI deep sleep requires linux-omarchy-dtbs >= 7.3-77
# (drops wakeup-event-action from switch-lid so open-lid deep suspend does not
# wake on CX collapse exit) booted on the running kernel.
dtbs_ver=$(pacman -Q linux-omarchy-dtbs 2>/dev/null | awk '{print $2}') || dtbs_ver=""
if [[ -z $dtbs_ver ]] || (( $(vercmp "$dtbs_ver" 7.3-77) < 0 )); then
  echo "Waiting for linux-omarchy-dtbs >= 7.3-77 before switching to deep sleep"
  exit 75
fi

if [[ ! -d $dt_root/gpio-keys/switch-lid || -e $dt_root/gpio-keys/switch-lid/wakeup-event-action ]]; then
  omarchy-state set reboot-required
  echo "Reboot required to load the updated ASUS Zenbook 14 device tree before switching to deep sleep"
  exit 75
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" OMARCHY_ZENBOOK_UX3480QA_DT_ROOT="$dt_root" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/asus/fix-asus-zenbook-14-ux3480qa-boot.sh"
'
