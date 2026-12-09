echo "Enable cgroup v2 CPU controller for desktop app scopes"

drop_in=/etc/systemd/user/app-.scope.d/10-omarchy-cpu.conf
if [[ ! -f $drop_in ]]; then
  echo "Waiting for the omarchy-settings package that ships $drop_in" >&2
  exit 75
fi

if systemctl --user show-environment >/dev/null 2>&1; then
  systemctl --user daemon-reload
fi
