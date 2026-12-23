echo "Replace GNOME keyring, Disks, and Papers with Omarchy's C++ apps"

# Add Omasecrets before removing gnome-keyring. Its startup prompt discovers
# configured Rosec vaults and reuses their existing primary vault and password.
for package in omadoc omadisk omasecrets; do
  if ! pacman -Q "$package" >/dev/null 2>&1 && ! pacman -Si "$package" >/dev/null 2>&1; then
    echo "Waiting for $package to reach the configured package repositories" >&2
    exit 75
  fi
done

omarchy-pkg-add omadoc omadisk omasecrets

# Keep an existing Omarchy portal preference on the vault-aware replacement.
# Leave any other backend choice alone; it may be a deliberate customization.
portal_config_changed=0
portal_configs=(
  "${XDG_CONFIG_HOME:-$HOME/.config}/xdg-desktop-portal/hyprland-portals.conf"
  "${XDG_CONFIG_HOME:-$HOME/.config}/xdg-desktop-portal/portals.conf"
)

# These files can point into read-only dotfiles repositories. Only edit a
# matching override when its resolved target and destination directory allow
# the atomic replacement performed by sed -i.
user_config_writable() {
  local config="$1" target target_directory
  target=$(realpath -e -- "$config") || return 1
  target_directory="$(dirname -- "$target")"
  [[ -w $target && -w $target_directory ]]
}

for portal_config in "${portal_configs[@]}"; do
  if [[ -f $portal_config ]] &&
    grep -Eq '^org\.freedesktop\.impl\.portal\.Secret=(rosec|gnome-keyring)$' "$portal_config"; then
    if user_config_writable "$portal_config"; then
      sed --follow-symlinks -i \
        's/^org\.freedesktop\.impl\.portal\.Secret=\(rosec\|gnome-keyring\)$/org.freedesktop.impl.portal.Secret=omasecrets/' \
        "$portal_config"
      portal_config_changed=1
    else
      echo "Skipping protected user config: $portal_config" >&2
    fi
  fi
done

user_mimeapps_lists=(
  "${XDG_CONFIG_HOME:-$HOME/.config}/hyprland-mimeapps.list"
  "${XDG_CONFIG_HOME:-$HOME/.config}/mimeapps.list"
  "${XDG_DATA_HOME:-$HOME/.local/share}/applications/mimeapps.list"
)
for user_mimeapps in "${user_mimeapps_lists[@]}"; do
  if [[ -f $user_mimeapps ]] &&
    grep -Eq 'org\.gnome\.(Papers|Evince)\.desktop' "$user_mimeapps"; then
    if user_config_writable "$user_mimeapps"; then
      sed --follow-symlinks -i \
        -e 's/org\.gnome\.Papers\.desktop/omadoc.desktop/g' \
        -e 's/org\.gnome\.Evince\.desktop/omadoc.desktop/g' \
        "$user_mimeapps"
    else
      echo "Skipping protected user config: $user_mimeapps" >&2
    fi
  fi
done

omarchy-pkg-drop gnome-disk-utility papers gnome-keyring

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
