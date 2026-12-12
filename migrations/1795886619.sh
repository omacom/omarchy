echo "Repair unescaped multiline secret corruption in GNOME Keyring"

command -v gnome-keyring-daemon >/dev/null 2>&1 || exit 0

service="gnome-keyring-daemon.service"
socket="gnome-keyring-daemon.socket"
present_units=()
active_units=()
masked_units=()

cleanup() {
  local unit
  for unit in "${masked_units[@]}"; do
    systemctl --user unmask --runtime "$unit" >/dev/null 2>&1 || true
    rm -f "${XDG_RUNTIME_DIR:-/run/user/$UID}/systemd/user/$unit" 2>/dev/null || true
  done

  systemctl --user daemon-reload >/dev/null 2>&1 || true

  for unit in "${active_units[@]}"; do
    systemctl --user start "$unit" >/dev/null 2>&1 || true
  done
}

if systemctl --user show-environment >/dev/null 2>&1; then
  for unit in "$socket" "$service"; do
    load_state=$(systemctl --user show -p LoadState --value "$unit" 2>/dev/null || true)
    [[ -n $load_state && $load_state != "not-found" ]] || continue
    present_units+=("$unit")
    if systemctl --user is-active --quiet "$unit" 2>/dev/null; then
      active_units+=("$unit")
    fi
  done

  trap 'exit 1' INT TERM
  trap cleanup EXIT

  # Stopping alone allows D-Bus/socket reactivation mid-repair, so mask both runtime units first.
  for unit in "${present_units[@]}"; do
    unit_state=$(systemctl --user is-enabled "$unit" 2>/dev/null || true)
    if [[ $unit_state != "masked" ]]; then
      if ! systemctl --user mask --runtime "$unit" >/dev/null 2>&1; then
        echo "Failed to mask $unit before keyring repair" >&2
        exit 1
      fi
      masked_units+=("$unit")
    fi
  done

  if (( ${#present_units[@]} )) && ! systemctl --user stop "${present_units[@]}"; then
    echo "Failed to stop ${present_units[*]} before keyring repair" >&2
    exit 1
  fi
fi

repair=$(command -v omarchy-keyring-repair || true)
[[ -n $repair ]] || repair="$OMARCHY_PATH/bin/omarchy-keyring-repair"
if [[ ! -x $repair ]]; then
  echo "Cannot repair keyrings: omarchy-keyring-repair is unavailable" >&2
  exit 1
fi

"$repair" || echo "Warning: left unrepairable keyring files untouched" >&2

install -Dm644 \
  "$OMARCHY_PATH/default/systemd/user/gnome-keyring-daemon.service.d/10-keyring-repair.conf" \
  "${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user/gnome-keyring-daemon.service.d/10-keyring-repair.conf"
