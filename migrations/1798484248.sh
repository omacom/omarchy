echo "Use shutdown hibernation mode on the Dell G15 5515"

# See install/hardware/dell/fix-dell-g15-5515-hibernate.sh.
if ! omarchy-hw-x86 || ! omarchy-hw-match "Dell G15 5515"; then
  exit 0
fi

sleep_conf="/etc/systemd/sleep.conf.d/dell-g15-5515-hibernate.conf"

if [[ -f $sleep_conf ]] && grep -qx 'HibernateMode=shutdown' "$sleep_conf"; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/dell/fix-dell-g15-5515-hibernate.sh"
'
