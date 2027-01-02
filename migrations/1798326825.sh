echo "Open Ghostty windows in the folder they were launched for"

desktop_id="com.mitchellh.ghostty.desktop"
installed="$HOME/.local/share/applications/$desktop_id"

omarchy-cmd-present ghostty || exit 0
[[ ! -e $installed && ! -L $installed ]] || exit 0

mkdir -p "$HOME/.local/share/applications"
cp "$OMARCHY_PATH/default/ghostty/$desktop_id" "$installed"
