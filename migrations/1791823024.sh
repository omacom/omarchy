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
  # An administrator can mask a packaged unit in place, unlike a missing
  # settings package. The Bolt startup guard itself must still be present.
  if [[ ( $required_file == *.service || $required_file == *.path ) && $required_file -ef /dev/null ]]; then
    continue
  fi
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

user_units=${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user
runtime=${XDG_RUNTIME_DIR:-/run/user/$UID}
wants_dir=$user_units/graphical-session.target.wants
manager=0
if systemctl --user daemon-reload; then
  manager=1
elif [[ -S $runtime/systemd/private ]]; then
  echo "Could not reload the running user service manager" >&2
  exit 1
fi

watchers=()
for unit in omarchy-usb-lock-watch.service omarchy-thunderbolt-lock-watch.path omarchy-thunderbolt-lock-notify.service; do
  # Masked units fail the entire enable transaction. Also check the files:
  # there may not be a user manager to report a mask until the next login.
  for dir in "$user_units" "$runtime/systemd/user" /etc/systemd/user /run/systemd/user "$wants_dir"; do
    if [[ $dir/$unit -ef /dev/null || ( -f $dir/$unit && ! -s $dir/$unit ) ]]; then
      continue 2
    fi
  done
  if (( manager )); then
    case $(systemctl --user is-enabled "$unit" 2>/dev/null) in
      masked | masked-runtime) continue ;;
    esac
  fi
  watchers+=("$unit")
done

if (( manager && ${#watchers[@]} )); then
  systemctl --user enable "${watchers[@]}"
  # A TTY update may share a manager with a desktop. Check the environment
  # the units actually see, not the terminal that launched the update.
  if systemctl --user is-active --quiet graphical-session.target &&
    systemctl --user show-environment | grep '^WAYLAND_DISPLAY=.' >/dev/null; then
    for unit in "${watchers[@]}"; do
      if ! systemctl --user start "$unit"; then
        echo "Could not start $unit. It is enabled for the next graphical login." >&2
      fi
    done
  fi
elif (( ${#watchers[@]} )); then
  # No user manager yet. Arrange the same activation at graphical login.
  mkdir -p "$wants_dir"
  for unit in "${watchers[@]}"; do
    ln -sfn "/etc/systemd/user/$unit" "$wants_dir/$unit"
  done
fi
# An update can still be running the previous shell. The updater restarts it
# after migrations; a current shell can apply its actual state immediately.
omarchy-shell -q lock refreshUsbPolicy >/dev/null 2>&1 || true
