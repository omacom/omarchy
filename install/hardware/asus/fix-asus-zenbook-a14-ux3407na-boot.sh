# Display and sleep power management on the ASUS Zenbook A14 X2 (UX3407NA, Snapdragon X2 Elite / Glymur).

limine_config_dir=${OMARCHY_ZENBOOK_A14_UX3407NA_LIMINE_CONFIG_DIR:-/etc/limine-entry-tool.d}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree asus,zenbook-a14-ux3407na; then
  # Enable Panel Self Refresh (msm.psr_enabled=1) on the Samsung ATNA40CT06-0
  # 60 Hz OLED panel (DPCD 0x70 = 0x03, PSR2) so ae01000.display-controller
  # suspends on static screens.
  # Keep the AOSS out of sleep (qcom_aoss.prevent_aoss_sleep=1): extended
  # s2idle sleep with AOSS collapse allowed hard-resets the UX3407NA
  # overnight (empty pstore), while CXSD + DDR collapse stays active.
  OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir omarchy-boot-cmdline set zenbook-a14-ux3407na \
    msm.psr_enabled=1 qcom_aoss.prevent_aoss_sleep=1
fi
