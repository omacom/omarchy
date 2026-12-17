echo "Set the Wi-Fi regulatory country from the current time zone"

(( EUID == 0 )) || id -nG | grep -qw wheel || exit 0

if omarchy-pkg-missing wireless-regdb; then
  sudo -n /usr/bin/omarchy-pkg-add wireless-regdb
fi

if ! grep -qsE '^[[:blank:]]*(export[[:blank:]]+)?WIRELESS_REGDOM=' /etc/conf.d/wireless-regdom; then
  sudo -n /usr/bin/omarchy-apply-timezone
fi
