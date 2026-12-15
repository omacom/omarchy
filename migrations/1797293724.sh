echo "Point existing Bilibili web app launchers at the namespaced icon"

desktop="$HOME/.local/share/applications/Bilibili.desktop"
[[ -f $desktop ]] || exit 0

grep -qx 'Icon=bilibili' "$desktop" || exit 0

sed -i 's/^Icon=bilibili$/Icon=omarchy-bilibili/' "$desktop"
update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true