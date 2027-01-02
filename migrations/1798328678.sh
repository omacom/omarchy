echo "Let Ghostty's gtk-single-instance setting apply from the app launcher"

installed="$HOME/.local/share/applications/com.mitchellh.ghostty.desktop"

if [[ -f $installed ]] && grep -qx "Exec=omarchy-launch-ghostty" "$installed"; then
  sed --follow-symlinks -i 's/^DBusActivatable=true$/DBusActivatable=false/' "$installed"
fi
