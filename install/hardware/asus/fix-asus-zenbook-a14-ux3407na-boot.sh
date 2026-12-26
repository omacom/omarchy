# Display power management on the ASUS Zenbook A14 X2 (UX3407NA, Snapdragon X2 Elite / Glymur).

limine_config_dir=${OMARCHY_ZENBOOK_A14_UX3407NA_LIMINE_CONFIG_DIR:-/etc/limine-entry-tool.d}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree asus,zenbook-a14-ux3407na; then
  # Panel Self Refresh (msm.psr_enabled=1) on the Samsung ATNA40CT06-0 OLED
  # panel triggers intermittent dpu_encoder_virt_atomic_disable enc42 timeouts,
  # a self-refresh vblank WARNING on every boot, and visible screen flicker
  # (omacom/omarchy#24693). Leave msm's default (PSR off) in effect, and remove
  # msm.psr_enabled=1 if a prior install or migration wrote it while preserving
  # any other parameters in the group.
  current=$(OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir omarchy-boot-cmdline get zenbook-a14-ux3407na)
  padded=" $current "
  if [[ $padded == *" msm.psr_enabled=1 "* ]]; then
    remaining=()
    for token in $current; do
      if [[ $token != "msm.psr_enabled=1" ]]; then
        remaining+=("$token")
      fi
    done
    if ((${#remaining[@]})); then
      OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir omarchy-boot-cmdline set zenbook-a14-ux3407na "${remaining[@]}"
    else
      OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir omarchy-boot-cmdline unset zenbook-a14-ux3407na
    fi
  fi
fi
