# Active/idle USB + PHY runtime PM and deep-sleep (s2idle) plumbing shared
# across Qualcomm Snapdragon X2 (Glymur) laptops.
#
# - Enables runtime PM auto-suspend on idle Qualcomm USB controllers
#   (dwc3-qcom), xhci-hcd, and QMP USB/combo PHYs so unused USB/PHY GDSCs power
#   down at idle (skipped on live/Try ISO sessions backed by /run/archiso/bootmnt).
# - Installs the shared omarchy-qualcomm-glymur-sleep hook to release USB PHY
#   and Bluetooth UART bi_tcxo votes across s2idle.
# - Selects MemorySleepMode=s2idle once the running device tree no longer
#   carries a rising-edge wakeup-event-action on gpio-keys/switch-lid (PSCI
#   "deep" either fails/falls back or resets the SoC on Glymur).

udev_rules_dir=${OMARCHY_GLYMUR_POWER_UDEV_RULES_DIR:-/etc/udev/rules.d}
sleep_conf_dir=${OMARCHY_GLYMUR_POWER_SLEEP_CONF_DIR:-/etc/systemd/sleep.conf.d}
sleep_hook_dir=${OMARCHY_GLYMUR_POWER_SLEEP_HOOK_DIR:-/usr/lib/systemd/system-sleep}
run_udev_dir=${OMARCHY_GLYMUR_POWER_RUN_UDEV_DIR:-/run/udev}
archiso_bootmnt=${OMARCHY_GLYMUR_POWER_ARCHISO_BOOTMNT:-/run/archiso/bootmnt}
dt_root=${OMARCHY_GLYMUR_POWER_DT_ROOT:-/sys/firmware/devicetree/base}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree qcom,glymur; then
  mkdir -p "$udev_rules_dir"
  cat >"$udev_rules_dir/90-omarchy-qualcomm-glymur-power.rules" <<'RULES'
# Active/idle USB controller and PHY runtime PM on Qualcomm Snapdragon X2
# (Glymur) machines.

# Skip USB controller and PHY runtime PM on live/Try ISO sessions whose root
# filesystem is backed by squashfs loop mounts on the boot medium.
TEST=="/run/archiso/bootmnt", GOTO="omarchy_glymur_power_end"

ACTION=="add|bind|change", SUBSYSTEM=="platform", DRIVER=="dwc3-qcom", \
  ATTR{power/control}="auto", ATTR{power/autosuspend_delay_ms}="200"
ACTION=="add|bind|change", SUBSYSTEM=="platform", DRIVER=="xhci-hcd", \
  ATTR{power/control}="auto"
ACTION=="add|bind|change", SUBSYSTEM=="platform", DRIVER=="qcom-qmp-combo-phy|qcom-qmp-usb-phy", \
  ATTR{power/control}="auto"

LABEL="omarchy_glymur_power_end"
RULES

  install -Dm755 "$OMARCHY_PATH/default/systemd/system-sleep/omarchy-qualcomm-glymur-sleep" \
    "$sleep_hook_dir/omarchy-qualcomm-glymur-sleep"

  # Gate MemorySleepMode=s2idle on the running device tree so boards that have
  # not yet rebooted onto a fixed switch-lid DTB do not hit spurious lid wakes.
  if [[ ! -e $dt_root/gpio-keys/switch-lid/wakeup-event-action ]]; then
    mkdir -p "$sleep_conf_dir"
    cat >"$sleep_conf_dir/60-omarchy-qualcomm-glymur.conf" <<'CONF'
# Qualcomm Snapdragon X2 (Glymur): suspend with s2idle, which reaches the SoC's
# APSS, CX, AOSS and DDR low-power states. PSCI SYSTEM_SUSPEND ("deep") either
# fails/falls back or resets the SoC on Glymur firmware.
[Sleep]
MemorySleepMode=s2idle
CONF
  fi

  # Apply USB/PHY runtime PM immediately on a live booted system, skipping
  # install chroots and live ISO sessions.
  if [[ ($udev_rules_dir == "/etc/udev/rules.d" || -n ${OMARCHY_GLYMUR_POWER_RUN_UDEV_DIR:-}) && -d $run_udev_dir ]] &&
    [[ ! -e $archiso_bootmnt ]] &&
    ! systemd-detect-virt --chroot -q 2>/dev/null &&
    command -v udevadm >/dev/null 2>&1; then
    udevadm control --reload >/dev/null 2>&1 || true
    for drv in dwc3-qcom xhci-hcd qcom-qmp-combo-phy qcom-qmp-usb-phy; do
      udevadm trigger --action=change --subsystem-match=platform --property-match="DRIVER=$drv" >/dev/null 2>&1 || true
    done
  fi
fi
