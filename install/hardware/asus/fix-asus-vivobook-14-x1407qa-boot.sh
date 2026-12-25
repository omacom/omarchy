# Sleep on the ASUS Vivobook 14 X1407QA/X1407QAB (Snapdragon X X1-26-100).

limine_config_dir=${OMARCHY_VIVOBOOK_X1407QA_LIMINE_CONFIG_DIR:-/etc/limine-entry-tool.d}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match "X1407QA"; then
  # Deep sleep with CX collapse unblocked intermittently hard-resets the
  # laptop and wakes it every 5 minutes, as on the Zenbook A14
  # (omacom/omarchy#22864). Hold CX at its minimum operating level. A kernel
  # without the parameter (linux-omarchy < 7.3.8-2) ignores it.
  OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir omarchy-boot-cmdline set vivobook-14-x1407qa \
    qcom_aoss.prevent_cx_collapse=1
fi
