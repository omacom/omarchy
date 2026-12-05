echo "Let systemd-sysctl manage reverse path filtering instead of UFW"

ufw_sysctl=/etc/ufw/sysctl.conf
strict='net/ipv4/conf/(default|all)/rp_filter=1'

if [[ ! -e /etc/ufw || (-x /etc/ufw && ! -e $ufw_sysctl) || -L $ufw_sysctl ]] ||
  mountpoint -q "$ufw_sysctl" ||
  { [[ -r $ufw_sysctl ]] && ! grep -qxE "$strict" "$ufw_sysctl"; }; then
  exit 0
fi

status=0
sudo bash -euo pipefail -c '
  [[ -f $1 && ! -L $1 ]] && ! mountpoint -q "$1" || exit 10
  grep -qxE "$2" "$1" || { rc=$?; (( rc == 1 )) && exit 10; exit "$rc"; }
  sed -i -E "s@^$2\$@#&@" "$1"
' _ "$ufw_sysctl" "$strict" || status=$?

if (( status == 0 )); then
  if [[ (-r /proc/sys/net/ipv4/conf/all/rp_filter && $(</proc/sys/net/ipv4/conf/all/rp_filter) == "1") || \
        (-r /proc/sys/net/ipv4/conf/default/rp_filter && $(</proc/sys/net/ipv4/conf/default/rp_filter) == "1") ]]; then
    echo "Reboot to apply the updated reverse path filtering setting."
    omarchy-state set reboot-required
  fi
elif (( status != 10 )); then
  exit "$status"
fi
