# Display power management on the Microsoft Surface Pro 11 (OLED X Elite and
# LCD X Plus X1P-64-100).

limine_config_dir=${OMARCHY_SURFACE_PRO11_LIMINE_CONFIG_DIR:-/etc/limine-entry-tool.d}

# Both the OLED (microsoft,denali-oled) and LCD (microsoft,denali-lcd) device
# trees carry microsoft,denali. Enable Panel Self Refresh (msm.psr_enabled=1) on
# the internal panel so the display controller stops sending frames on a still
# screen (PSR1: OLED 4.62 W to 3.92 W, LCD LG LP129WT342166 4.524 W to 3.804 W
# at idle, battery, 120 Hz).
if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree microsoft,denali; then
  OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir omarchy-boot-cmdline set surface-pro-11 msm.psr_enabled=1
fi
