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
  # user@UID.service caches its delegated controller mask in manager_setup_cgroup
  # at startup; daemon-reexec re-evaluates it without ending the session.
  systemctl --user daemon-reexec
fi

ctrls="/sys/fs/cgroup/user.slice/user-${uid}.slice/user@${uid}.service/cgroup.controllers"
if [[ -r $ctrls ]] && ! grep -qw io "$ctrls"; then
  echo "I/O delegation will activate on next login."
fi
