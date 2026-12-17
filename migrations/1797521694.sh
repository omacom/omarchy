echo "Set the Wi-Fi regulatory country from the current time zone"

(( EUID == 0 )) || id -nG | grep -qw wheel || exit 0
omarchy-pkg-add wireless-regdb

if ! grep -qsE '^[[:blank:]]*(export[[:blank:]]+)?WIRELESS_REGDOM=' /etc/conf.d/wireless-regdom; then
  sudo "$OMARCHY_PATH/bin/omarchy-apply-timezone"
fi
