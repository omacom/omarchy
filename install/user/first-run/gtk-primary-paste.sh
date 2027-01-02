#!/bin/bash

# Middle-click paste ships on, as it did when the default was a GNOME setting
# applied once at first login. Seed it only where the user has not already
# chosen a value in any store GTK reads: GTK 3 reads settings.ini, while GTK 4
# on Wayland reads the settings portal, which serves org.gnome.desktop.interface
# from dconf and overrides settings.ini. Theme switches never touch the key.

set -euo pipefail

chosen=0
if [[ -n $(dconf read /org/gnome/desktop/interface/gtk-enable-primary-paste 2>/dev/null) ]]; then
  chosen=1
fi
for version in gtk-3.0 gtk-4.0; do
  if [[ -n $(omarchy-gtk-settings get "$version" gtk-enable-primary-paste) ]]; then
    chosen=1
  fi
done

if (( chosen == 0 )); then
  # Best-effort: a chroot has no session bus to write dconf through.
  gsettings set org.gnome.desktop.interface gtk-enable-primary-paste true 2>/dev/null || true
  omarchy-gtk-settings gtk-3.0 gtk-enable-primary-paste=true
  omarchy-gtk-settings gtk-4.0 gtk-enable-primary-paste=true
fi
