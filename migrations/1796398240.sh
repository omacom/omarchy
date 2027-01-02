echo "Replace GNOME keyring, Disks, and Papers with Omarchy's C++ apps"

# Add Omasecrets before removing gnome-keyring. Its startup prompt discovers
# configured Rosec vaults and reuses their existing primary vault and password.
omarchy-pkg-add omadoc omadisk omasecrets

# GTK's print preview looked for papers-previewer, which the Papers removal
# takes away; point it at Omadoc where the user has not chosen a command.
bash "$OMARCHY_PATH/install/user/first-run/gtk-print-preview.sh" ||
  echo "Could not set the GTK print preview command" >&2

# Keep an existing Omarchy portal preference on the vault-aware replacement.
# Leave any other backend choice alone; it may be a deliberate customization.
portal_config_changed=0
portal_configs=(
  "${XDG_CONFIG_HOME:-$HOME/.config}/xdg-desktop-portal/hyprland-portals.conf"
  "${XDG_CONFIG_HOME:-$HOME/.config}/xdg-desktop-portal/portals.conf"
)
for portal_config in "${portal_configs[@]}"; do
  if [[ -f $portal_config ]] &&
    grep -Eq '^org\.freedesktop\.impl\.portal\.Secret=(rosec|gnome-keyring)$' "$portal_config"; then
    sed --follow-symlinks -i \
      's/^org\.freedesktop\.impl\.portal\.Secret=\(rosec\|gnome-keyring\)$/org.freedesktop.impl.portal.Secret=omasecrets/' \
      "$portal_config"
    portal_config_changed=1
  fi
done

user_mimeapps_lists=(
  "${XDG_CONFIG_HOME:-$HOME/.config}/hyprland-mimeapps.list"
  "${XDG_CONFIG_HOME:-$HOME/.config}/mimeapps.list"
  "${XDG_DATA_HOME:-$HOME/.local/share}/applications/mimeapps.list"
)
# Only redirect PDF entries. Evince and Papers also handled DjVu, PS, and
# other formats that Omadoc rejects; Evince stays installed for those.
for user_mimeapps in "${user_mimeapps_lists[@]}"; do
  if [[ -f $user_mimeapps ]]; then
    sed --follow-symlinks -i \
      -e '/^application\/pdf=/ s/org\.gnome\.Papers\.desktop/omadoc.desktop/g' \
      -e '/^application\/pdf=/ s/org\.gnome\.Evince\.desktop/omadoc.desktop/g' \
      "$user_mimeapps"
  fi
done

omarchy-pkg-drop gnome-disk-utility papers
# GNOME Keyring may still be required by a package-backed Omarchy runtime or
# by Chromium's gnome-libsecret password store, so removing it is best-effort.
omarchy-pkg-drop gnome-keyring || true

# Older SDDM installs may still have the optional GNOME Keyring PAM hooks.
if [[ -f /etc/pam.d/sddm ]]; then
  sudo sed -i \
    -e '/-auth.*pam_gnome_keyring\.so/d' \
    -e '/-password.*pam_gnome_keyring\.so/d' \
    /etc/pam.d/sddm
fi

if (( portal_config_changed )) &&
  systemctl --user is-active --quiet xdg-desktop-portal.service 2>/dev/null; then
  if ! systemctl --user restart xdg-desktop-portal.service; then
    echo "Failed to restart xdg-desktop-portal" >&2
  fi
fi
