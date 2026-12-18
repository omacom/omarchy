echo "Keep the ASUS Pro WS W890E-SAGE SE's onboard audio awake so the machine stays off after a power-off"

if [[ ! -r /sys/class/dmi/id/board_name || $(</sys/class/dmi/id/board_name) != "Pro WS W890E-SAGE SE" ]]; then
  exit 0
fi

# The settings are machine-wide, but each user runs this migration.
if grep -Fqx 'options snd_hda_intel power_save=0 power_save_controller=N' \
  /etc/modprobe.d/asus-pro-ws-w890e-sage-se-audio.conf 2>/dev/null; then
  exit 0
fi

# The updater obtains sudo authorization before running migrations.
sudo -n /usr/bin/bash -euo pipefail "$OMARCHY_PATH/install/hardware/asus/fix-asus-pro-ws-w890e-sage-se-poweroff.sh"
