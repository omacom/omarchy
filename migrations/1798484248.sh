echo "Use shutdown hibernation mode on the Dell G15 5515"

if ! omarchy-hw-x86 || ! omarchy-hw-match "Dell G15 5515"; then
  exit 0
fi

sleep_conf="/etc/systemd/sleep.conf.d/dell-g15-5515-hibernate.conf"

if [[ -f $sleep_conf ]] && grep -qx 'HibernateMode=shutdown' "$sleep_conf"; then
  exit 0
fi

sudo bash -euo pipefail "$OMARCHY_PATH/install/hardware/dell/fix-dell-g15-5515-hibernate.sh"
