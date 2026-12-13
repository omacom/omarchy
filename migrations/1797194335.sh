echo "Allow user session apps to deprioritize background tabs (LimitNICE=20)"

req="/etc/systemd/system/user@.service.d/28-omarchy-nice.conf"
if [[ ! -f $req ]]; then
  echo "Waiting for the omarchy-settings package that ships $req" >&2
  exit 75
fi

uid=$(id -u)
lim=$(systemctl show -p LimitNICE --value "user@$uid.service" 2>/dev/null || true)
if [[ ! $lim =~ ^[0-9]+$ ]] || (( lim < 20 )); then
  sudo systemctl daemon-reload
  echo "LimitNICE=20 will activate on next login."
fi
