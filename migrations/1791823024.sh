echo "Enable USB and Thunderbolt protection while locked, preserving explicit opt-outs and independent policies"

# Only the shared machine-wide opt-out skips this migration. An existing USB
# setup still needs this user's watchers, even with independently managed Bolt.
[[ ! -e /etc/omarchy/usb-lock.disabled ]] || exit 0

for required_file in \
  /etc/systemd/user/omarchy-usb-lock-watch.service \
  /etc/systemd/user/omarchy-thunderbolt-lock-watch.path \
  /etc/systemd/user/omarchy-thunderbolt-lock-notify.service \
  /etc/systemd/system/omarchy-usb-lock.service \
  /etc/systemd/system/bolt.service.d/omarchy-lock.conf \
  /etc/systemd/system/omarchy-thunderbolt-lock.service; do
  if [[ ! -f $required_file ]]; then
    echo "Waiting for the omarchy-settings package that ships $required_file" >&2
    exit 75
  fi
done
if [[ ! -x /usr/bin/omarchy-usb-lock-admin || ! -x /usr/bin/omarchy-thunderbolt-lock-admin ]]; then
  echo "Waiting for the Omarchy package that ships the USB and Thunderbolt lock helpers" >&2
  exit 75
fi

# Machine-wide setup runs from an administrator's migration. Every user
# still needs the watcher links for their own graphical session.
if (( EUID == 0 )) || [[ " $(id -Gn) " == *" wheel "* ]]; then
  # The rules directory is private to root and polkitd.
  sudo true || exit 1
  for rule in 40-omarchy-usb-lock.rules 40-omarchy-thunderbolt-lock.rules; do
    if ! sudo /usr/bin/test -f "/etc/polkit-1/rules.d/$rule"; then
      echo "Waiting for the omarchy-settings package that ships $rule" >&2
      exit 75
    fi
  done
  # Accept installed providers without asking pacman to replace them.
  pacman -T usbguard >/dev/null || omarchy-pkg-add usbguard
  pacman -T bolt >/dev/null || omarchy-pkg-add bolt
  sudo /usr/bin/omarchy-usb-lock-admin defaults
fi

watchers=(omarchy-usb-lock-watch.service omarchy-thunderbolt-lock-watch.path omarchy-thunderbolt-lock-notify.service)
if systemctl --user daemon-reload; then
  # A TTY update may share a manager with a desktop. Check the environment
  # the units actually see, not the terminal that launched the update.
  graphical=false
  if systemctl --user is-active --quiet graphical-session.target &&
    systemctl --user show-environment | grep '^WAYLAND_DISPLAY=.' >/dev/null; then
    graphical=true
  fi
  for unit in "${watchers[@]}"; do
    [[ $(systemctl --user is-enabled "$unit" 2>/dev/null) == masked* ]] && continue
    systemctl --user enable "$unit"
    if [[ $graphical == "true" ]] && ! systemctl --user start "$unit"; then
      echo "Could not start $unit. It is enabled for the next graphical login." >&2
    fi
  done
elif [[ -S ${XDG_RUNTIME_DIR:-/run/user/$UID}/systemd/private ]]; then
  echo "Could not reload the running user service manager" >&2
  exit 1
else
  # No user manager yet. Arrange the same activation at graphical login.
  user_units=${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user
  wants_dir=$user_units/graphical-session.target.wants
  mkdir -p "$wants_dir"
  for unit in "${watchers[@]}"; do
    [[ $user_units/$unit -ef /dev/null ]] && continue
    ln -sfn "/etc/systemd/user/$unit" "$wants_dir/$unit"
  done
fi
# An update can still be running the previous shell. The updater restarts it
# after migrations; a current shell can apply its actual state immediately.
omarchy-shell -q lock refreshUsbPolicy >/dev/null 2>&1 || true
