# Enable S0ix deep sleep on the HONOR XWC-P (Intel Core Ultra Series 3 /
# Panther Lake, M1260).
#
# Firmware exposes a hidden LPSS UART (\_SB_.UAH1 / PNP0501:01 / SerialIoUart1)
# as a legacy serial device stuck in D0, keeping LPSS_D3_STS=0 and
# LPSS_PGD0_PG_STS=0 100% of the time and blocking SLP_S0 (~1.9 W standby
# drain). Putting \_SB.UAH1 into D3 via _PS3 and enabling PCIe ASPM
# powersupersave drops s2idle draw to ~0.25 W with 100% SLP_S0 residency.

limine_config_dir=${OMARCHY_HONOR_XWC_P_LIMINE_CONFIG_DIR:-/etc/limine-entry-tool.d}
modules_load_dir=${OMARCHY_HONOR_XWC_P_MODULES_LOAD_DIR:-/etc/modules-load.d}
systemd_dir=${OMARCHY_HONOR_XWC_P_SYSTEMD_DIR:-/etc/systemd/system}
sleep_hook_dir=${OMARCHY_HONOR_XWC_P_SLEEP_HOOK_DIR:-/usr/lib/systemd/system-sleep}

if omarchy-hw-x86 && omarchy-hw-match "XWC-P"; then
  omarchy-pkg-add acpi_call-dkms

  mkdir -p "$modules_load_dir"
  printf 'acpi_call\n' >"$modules_load_dir/omarchy-honor-xwc-p.conf"

  install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-honor-xwc-p-sleep.service" \
    "$systemd_dir/omarchy-honor-xwc-p-sleep.service"
  install -Dm755 "$OMARCHY_PATH/default/systemd/system-sleep/omarchy-honor-xwc-p-sleep" \
    "$sleep_hook_dir/omarchy-honor-xwc-p-sleep"

  systemctl enable omarchy-honor-xwc-p-sleep.service

  OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir omarchy-boot-cmdline set honor-xwc-p-sleep pcie_aspm.policy=powersupersave
fi
