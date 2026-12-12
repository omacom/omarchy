echo "Install downloaded packages from the file manager"

# The handler the system mimeapps.list names for AppImages, Flatpak bundles
# and Arch packages. New installs get it with the other default launchers;
# an existing one gets it here. A copy already there is kept as it is.
launcher="$HOME/.local/share/applications/omarchy-install-file.desktop"
if [[ ! -e $launcher ]]; then
  mkdir -p "${launcher%/*}"
  cp "$OMARCHY_PATH/applications/omarchy-install-file.desktop" "$launcher"
  update-desktop-database "${launcher%/*}" 2>/dev/null || true
fi
