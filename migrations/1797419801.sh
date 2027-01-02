echo "Enable the Bluetooth MPRIS proxy so headset transport controls reach the player"

# Only first-run enables the units we ship, so existing installs never picked
# this one up. bluez-utils ships mpris-proxy.service; omarchy-settings ships the
# drop-in that keeps it inert where there is no bluetooth. Enabling it without
# that drop-in would leave a failed unit on every machine with no adapter, so
# wait for the package rather than run ahead of it from a dev checkout.

unit=mpris-proxy.service
dropin=/usr/lib/systemd/user/$unit.d/10-omarchy.conf

if [[ ! -f /usr/lib/systemd/user/$unit ]]; then
  echo "Skipping: bluez-utils does not ship $unit here"
  exit 0
fi

if [[ ! -f $dropin ]]; then
  echo "Waiting for the omarchy-settings package that ships $dropin" >&2
  exit 75
fi

systemctl --user daemon-reload >/dev/null 2>&1 || true

# `systemctl enable` needs a live user manager, which an update from a TTY does
# not always have, so fall back to writing the symlink it would have written.
# The unit bluez ships is WantedBy=default.target, not graphical-session.target.
if ! systemctl --user enable "$unit" >/dev/null 2>&1; then
  wants_dir="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user/default.target.wants"
  mkdir -p "$wants_dir"
  ln -sfn "/usr/lib/systemd/user/$unit" "$wants_dir/$unit"
fi

# Nothing to start into over SSH; the next login handles it. A failed start
# only delays headset button support until that login, so it is reported
# rather than failing every later update.
if systemctl --user is-active --quiet default.target 2>/dev/null; then
  if ! error=$(systemctl --user start "$unit" 2>&1); then
    echo "Could not start $unit: $error"
    echo "Headset buttons start working at the next login."
  fi
fi
