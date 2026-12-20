echo "Focus an open Obsidian vault from the application menu"

# The packaged Obsidian launcher starts the app again and leaves an already
# open vault on another workspace. A user launcher focuses that window.
system_desktop=/usr/share/applications/obsidian.desktop
user_desktop="$HOME/.local/share/applications/obsidian.desktop"
shipped="$OMARCHY_PATH/applications/Obsidian.desktop"

[[ -f $system_desktop && -f $shipped ]] || exit 0
[[ -f $user_desktop ]] && grep -q '^Exec=omarchy-launch-or-focus ' "$user_desktop" && exit 0

mkdir -p "$HOME/.local/share/applications"
cp "$shipped" "$user_desktop"
