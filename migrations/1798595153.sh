echo "Ensure python-gobject is explicitly installed for the sleep monitor"

# omarchy-system-sleep-monitor imports gi (Gio, GLib, GLibUnix) under
# /usr/bin/python3 -I. Accept any package supplying those bindings (such as
# python-gobject-git) and mark the owning package explicit so omarchy update's
# orphan cleanup cannot remove it if another dependent is uninstalled.
gi_probe='import gi; gi.require_version("Gio", "2.0"); gi.require_version("GLib", "2.0"); gi.require_version("GLibUnix", "2.0"); from gi.repository import Gio, GLib, GLibUnix; print(gi.__file__ or "")'

if ! gi_file=$(/usr/bin/python3 -I -c "$gi_probe" 2>/dev/null) || [[ -z $gi_file ]]; then
  omarchy-pkg-add python-gobject
  gi_file=$(/usr/bin/python3 -I -c "$gi_probe")
fi

gi_pkg=$(pacman -Qqo -- "$gi_file" 2>/dev/null || true)
if [[ -n $gi_pkg ]] && ! pacman -Qqe -- "$gi_pkg" &>/dev/null; then
  if (( EUID == 0 )); then
    pacman -D --asexplicit -- "$gi_pkg"
  else
    sudo pacman -D --asexplicit -- "$gi_pkg"
  fi
fi

if systemctl --user is-failed --quiet omarchy-sleep-lock.service 2>/dev/null; then
  systemctl --user reset-failed omarchy-sleep-lock.service 2>/dev/null || true
  systemctl --user start omarchy-sleep-lock.service 2>/dev/null || true
fi
