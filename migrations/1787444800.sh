echo "Reload a wedged Wi-Fi radio without waiting for the user"

# first-run only runs once, so existing installs need the unit enabled here.

src="$OMARCHY_PATH/install/helpers/wifi-recover.service"
packaged_unit=${OMARCHY_WIFI_RECOVER_PACKAGED_UNIT:-/usr/lib/systemd/user/omarchy-wifi-recover.service}
config_home="${XDG_CONFIG_HOME:-$HOME/.config}"

staged="$config_home/systemd/user/omarchy-wifi-recover.service"
if [[ -f $packaged_unit ]]; then
  # Only when it is still stock. An edited copy is the user's, and a copy
  # matching either shipped version is one of ours to clean up.
  if [[ -f $staged ]] &&
    { cmp -s "$staged" "$packaged_unit" ||
      { [[ -f $src ]] && cmp -s "$staged" "$src"; }; }; then
    rm -f "$staged"
  fi
elif [[ -f $src && ! -f $staged ]]; then
  install -Dm644 "$src" "$staged"
fi

systemctl --user daemon-reload >/dev/null 2>&1 || true

# `systemctl enable` needs a live user manager, which an update from a TTY does
# not have, so fall back to writing the symlink it would have written.
if ! systemctl --user enable omarchy-wifi-recover.service >/dev/null 2>&1; then
  wants_dir="$config_home/systemd/user/graphical-session.target.wants"
  mkdir -p "$wants_dir"
  if [[ -f $packaged_unit ]]; then
    ln -sfn "$packaged_unit" \
      "$wants_dir/omarchy-wifi-recover.service"
  elif [[ -f $config_home/systemd/user/omarchy-wifi-recover.service ]]; then
    ln -sfn ../omarchy-wifi-recover.service \
      "$wants_dir/omarchy-wifi-recover.service"
  fi
fi

if systemctl --user is-active --quiet graphical-session.target; then
  systemctl --user start omarchy-wifi-recover.service >/dev/null 2>&1 || true
fi
