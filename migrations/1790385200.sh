echo "Activate the Omarchy Bluetooth pairing agent"

# Package updates refresh the unit file and shell, but leave a running
# bluez-tools bt-agent process in place. Reload the user manager and restart
# only an already-active agent so intentionally inactive units stay off.

user_manager_socket="${XDG_RUNTIME_DIR:-/run/user/$UID}/systemd/private"
if ! error=$(systemctl --user show-environment 2>&1); then
  if [[ -S $user_manager_socket ]]; then
    echo "Could not reach the running user service manager: $error"
    echo "Bluetooth agent activation will be retried by omarchy-migrate."
    exit 1
  fi
  exit 0
fi

if ! error=$(systemctl --user daemon-reload 2>&1); then
  echo "Could not reload the user service manager: $error"
  echo "Bluetooth agent activation will be retried by omarchy-migrate."
  exit 1
fi

if ! agent_state=$(systemctl --user show --property=ActiveState --value bt-agent.service 2>&1); then
  echo "Could not inspect bt-agent.service: $agent_state"
  echo "Bluetooth agent activation will be retried by omarchy-migrate."
  exit 1
fi

if [[ $agent_state != "active" ]]; then
  exit 0
fi

# A dev checkout can run this before omarchy-settings ships the new unit.
if ! grep -q omarchy-bluetooth-agent /usr/lib/systemd/user/bt-agent.service 2>/dev/null; then
  echo "Waiting for the omarchy-settings package that runs omarchy-bluetooth-agent."
  exit 75
fi

if ! exec_start=$(systemctl --user show --property=ExecStart --value bt-agent.service 2>&1); then
  echo "Could not inspect bt-agent.service: $exec_start"
  echo "Bluetooth agent activation will be retried by omarchy-migrate."
  exit 1
fi

# A user's own override of the unit keeps whatever agent it runs.
if [[ $exec_start != *"path=/usr/bin/omarchy-bluetooth-agent ;"* ]]; then
  exit 0
fi

# Stopping bluez-tools' bt-agent waits out the 90s stop timeout, so kill it and
# start the new agent; if Restart=on-failure gets there first, start has nothing to do.
if ! error=$(systemctl --user kill --signal=SIGKILL bt-agent.service 2>&1); then
  echo "Could not stop bt-agent.service: $error"
  echo "Bluetooth agent activation will be retried by omarchy-migrate."
  exit 1
fi

if ! error=$(systemctl --user start bt-agent.service 2>&1); then
  echo "Could not start bt-agent.service: $error"
  echo "Bluetooth agent activation will be retried by omarchy-migrate."
  exit 1
fi
