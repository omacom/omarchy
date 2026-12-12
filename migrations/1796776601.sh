echo "Enable LocalSend background receive server with dedicated downloads folder"

omarchy-localsend-daemon --init-config >/dev/null 2>&1 || true

systemctl --user daemon-reload >/dev/null 2>&1 || true

if ! systemctl --user enable omarchy-localsend.service >/dev/null 2>&1; then
  wants_dir="$HOME/.config/systemd/user/graphical-session.target.wants"
  mkdir -p "$wants_dir"
  ln -sfn /usr/lib/systemd/user/omarchy-localsend.service \
    "$wants_dir/omarchy-localsend.service"
fi

if systemctl --user is-active --quiet graphical-session.target; then
  systemctl --user start omarchy-localsend.service >/dev/null 2>&1 || true
fi
