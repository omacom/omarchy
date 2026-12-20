echo "Focus an open Obsidian vault from the application menu"

# The packaged Obsidian launcher starts the app again and leaves an already
# open vault on another workspace. A user launcher focuses that window.
system_desktop=/usr/share/applications/obsidian.desktop
user_desktop="$HOME/.local/share/applications/obsidian.desktop"

[[ -f $system_desktop ]] || exit 0
[[ -f $user_desktop ]] && grep -q '^Exec=omarchy-launch-or-focus ' "$user_desktop" && exit 0

mkdir -p "$HOME/.local/share/applications"
cat >"$user_desktop" <<'EOF'
[Desktop Entry]
Version=1.0
Name=Obsidian
Comment=Open or focus your Obsidian vault
Exec=omarchy-launch-or-focus md.obsidian.Obsidian -- obsidian
Icon=obsidian
Terminal=false
Type=Application
StartupWMClass=md.obsidian.Obsidian
Categories=Office;
EOF
