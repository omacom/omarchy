echo "Delegate cgroup v2 io controller to user desktop app scopes"

for req in \
  /etc/systemd/system/user@.service.d/25-omarchy-io.conf \
  /etc/systemd/user/app-.scope.d/20-omarchy-io.conf; do
  if [[ ! -f $req ]]; then
    echo "Waiting for the omarchy-settings package that ships $req" >&2
    exit 75
  fi
done

uid=$(id -u)
delegated=$(systemctl show -p DelegateControllers --value "user@$uid.service" 2>/dev/null || true)
if [[ " $delegated " != *" io "* ]]; then
  sudo systemctl daemon-reload
fi

if systemctl --user show-environment >/dev/null 2>&1; then
  systemctl --user daemon-reload
fi
