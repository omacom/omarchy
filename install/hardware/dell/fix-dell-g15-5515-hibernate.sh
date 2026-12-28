# Hibernation mode for the Dell G15 5515 (Ryzen 7 5800H, board 0R3CDX).
#
# Default ACPI S4 (HibernateMode=platform) fails to resume on Dell firmware
# (tested through BIOS 1.32.0) with "Failed to load image" (CRC failure).
# Shutdown mode writes the hibernation image and powers the machine off via S5,
# after which resume restores cleanly from the swap signature on next boot.

sleep_config_dir=${OMARCHY_SLEEP_CONFIG_DIR:-/etc/systemd/sleep.conf.d}

if omarchy-hw-x86 && omarchy-hw-match "Dell G15 5515"; then
  mkdir -p "$sleep_config_dir"
  cat >"$sleep_config_dir/dell-g15-5515-hibernate.conf" <<'CONF'
[Sleep]
HibernateMode=shutdown
CONF
fi
