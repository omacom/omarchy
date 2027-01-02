# Disk unlock and sleep on the ASUS Zenbook 14 UX3480QA/UX3480QAB (Snapdragon
# X X1-26-100).

mkinitcpio_dir=${OMARCHY_ZENBOOK_UX3480QA_MKINITCPIO_DIR:-/etc/mkinitcpio.conf.d}
sleep_config_dir=${OMARCHY_ZENBOOK_UX3480QA_SLEEP_CONFIG_DIR:-/etc/systemd/sleep.conf.d}
limine_config_dir=${OMARCHY_ZENBOOK_UX3480QA_LIMINE_CONFIG_DIR:-/etc/limine-entry-tool.d}
dt_root=${OMARCHY_ZENBOOK_UX3480QA_DT_ROOT:-/sys/firmware/devicetree/base}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match "UX3480QA"; then
  # msm lights the panel only once both USB-C DisplayPort controllers have
  # their bridges, which come from pmic_glink's altmode through the ports' SBU
  # muxes. Without these in the initramfs the panel stays dark at the unlock
  # prompt. The ? skips a module a kernel does not have.
  mkdir -p "$mkinitcpio_dir"
  cat >"$mkinitcpio_dir/zenbook-14-ux3480qa-initramfs.conf" <<'CONF'
MODULES+=(qrtr? pmic_glink_altmode? gpio_sbu_mux?)
CONF

  # Overnight closed-lid tests on UX3480QA (BIOS .304) and UX3480QAB (BIOS .303)
  # reported no resets with AOSS awake and CX allowed to collapse (omacom/omarchy#23794).
  OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir omarchy-boot-cmdline set zenbook-14-ux3480qa \
    qcom_aoss.prevent_aoss_sleep=1

  # Use PSCI deep suspend once the updated lid-wake DTB is installed and booted.
  # Until then keep s2idle so open-lid suspend stays reliable.
  dtbs_ver=$(pacman -Q linux-omarchy-dtbs 2>/dev/null | awk '{print $2}') || dtbs_ver=""
  mkdir -p "$sleep_config_dir"
  if [[ -n $dtbs_ver ]] && (( $(vercmp "$dtbs_ver" 7.3-77) >= 0 )) &&
    [[ -d $dt_root/gpio-keys/switch-lid && ! -e $dt_root/gpio-keys/switch-lid/wakeup-event-action ]]; then
    cat >"$sleep_config_dir/zenbook-14-ux3480qa.conf" <<'CONF'
[Sleep]
MemorySleepMode=deep
AllowHibernation=no
AllowSuspendThenHibernate=no
AllowHybridSleep=no
CONF
  else
    cat >"$sleep_config_dir/zenbook-14-ux3480qa.conf" <<'CONF'
[Sleep]
MemorySleepMode=s2idle
AllowHibernation=no
AllowSuspendThenHibernate=no
AllowHybridSleep=no
CONF
  fi
fi
