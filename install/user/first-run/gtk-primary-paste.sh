#!/bin/bash

# Middle-click paste ships on, as it did when the default was a GNOME setting
# applied once at first login. Seed it only where the user has not already
# chosen a value in any store GTK reads: GTK 3 reads settings.ini, while GTK 4
# on Wayland reads the settings portal, which serves org.gnome.desktop.interface
# from dconf and overrides settings.ini. Theme switches never touch the key.
#
# A value in settings.ini but not dconf still leaves GTK 4 on the schema
# default, so mirror the settings.ini choice into dconf for the portal.

set -euo pipefail

dconf_value=$(dconf read /org/gnome/desktop/interface/gtk-enable-primary-paste 2>/dev/null || true)

if [[ -n $dconf_value ]]; then
  # The user already chose through dconf; the portal serves it to GTK 4.
  # Leave every store as the user set it.
  exit 0
fi

ini_value=""
for version in gtk-4.0 gtk-3.0; do
  ini_value=$(omarchy-gtk-settings get "$version" gtk-enable-primary-paste)
  [[ -n $ini_value ]] && break
done

if [[ -n $ini_value ]]; then
  # The user chose in settings.ini but dconf is unset; GTK 4 would fall back
  # to the schema default and ignore the settings.ini choice. Mirror it into
  # dconf so the portal serves the same value. The INI reader accepts 0/1 and
  # any-case true/false, but GVariant boolean text parses only true/false, so
  # normalize first or gsettings rejects the write and the mirror is lost.
  # Best-effort: a chroot has no session bus to write dconf through.
  case "${ini_value,,}" in
    0 | false) ini_value=false ;;
    1 | true) ini_value=true ;;
  esac
  gsettings set org.gnome.desktop.interface gtk-enable-primary-paste "$ini_value" 2>/dev/null || true
else
  # Nothing chosen anywhere: seed the default in every store GTK reads.
  gsettings set org.gnome.desktop.interface gtk-enable-primary-paste true 2>/dev/null || true
  omarchy-gtk-settings gtk-3.0 gtk-enable-primary-paste=true
  omarchy-gtk-settings gtk-4.0 gtk-enable-primary-paste=true
fi
