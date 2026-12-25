echo "Keep coding agents and browsers current between updates"

# omarchy-update-apps.timer downloads new agent and browser versions in the
# background, for an agent to install as it starts and a browser while it has
# no window open. New installs enable it at first run; this enables it on
# existing ones. Update > Automatically turns either off.

timer=omarchy-update-apps.timer

# omarchy-settings ships the timer and its service, and omarchy the helper and
# its polkit policy. A dev checkout can run ahead of both, so wait for them.
for file in /usr/lib/systemd/user/omarchy-update-apps.service "/usr/lib/systemd/user/$timer" /usr/share/polkit-1/actions/org.omarchy.update-apps.policy; do
  if [[ ! -f $file ]]; then
    echo "Waiting for the package that ships $file" >&2
    exit 75
  fi
done

systemctl --user daemon-reload >/dev/null 2>&1 || true

# `systemctl enable` needs a live user manager, which an update from a TTY does
# not always have, so fall back to writing the symlink it would have written.
if ! systemctl --user enable "$timer" >/dev/null 2>&1; then
  wants_dir="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user/graphical-session.target.wants"
  mkdir -p "$wants_dir"
  ln -sfn "/usr/lib/systemd/user/$timer" "$wants_dir/$timer"
fi

# The timer is PartOf graphical-session.target, so outside a graphical session
# the next login starts it.
if systemctl --user is-active --quiet graphical-session.target 2>/dev/null; then
  systemctl --user start "$timer" 2>/dev/null || true
fi
