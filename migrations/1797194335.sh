echo "Allow user session apps to deprioritize background tabs (LimitNICE=20)"

req="/etc/systemd/system/user@.service.d/28-omarchy-nice.conf"
if [[ ! -f $req ]]; then
  echo "Waiting for the omarchy-settings package that ships $req" >&2
  exit 75
fi

nice_limit_ready() {
  local val=$1
  [[ $val == "infinity" || $val == "unlimited" ]] && return 0
  [[ $val =~ ^[0-9]+$ ]] || return 1
  (( ${#val} > 18 )) || (( 10#$val >= 20 ))
}

uid=$(id -u)
lim=$(systemctl show -p LimitNICE --value "user@$uid.service" 2>/dev/null || true)
if ! nice_limit_ready "$lim"; then
  sudo systemctl daemon-reload
fi

pid=$(systemctl show -p MainPID --value "user@$uid.service" 2>/dev/null || true)
live_lim=""
if [[ $pid =~ ^[1-9][0-9]*$ ]] && [[ -r "/proc/$pid/limits" ]]; then
  live_lim=$(awk '/^Max nice priority/ { print $4; exit }' "/proc/$pid/limits" 2>/dev/null || true)
fi

if ! nice_limit_ready "$live_lim"; then
  echo "LimitNICE=20 will activate on next login."
fi
