echo "Let SUPER+C/V copy and paste in VS Code's terminal"

# VS Code's Linux terminal pastes with Ctrl+Shift+V, so SUPER+V, which sends
# Ctrl+V to VS Code, did nothing there. Seed the keybindings for installs made
# before the VS Code installer shipped them, leaving any keybindings the user
# already has untouched.
keybindings="$HOME/.config/Code/User/keybindings.json"

if [[ -d $HOME/.config/Code/User && ! -e $keybindings && ! -L $keybindings ]]; then
  cp "$OMARCHY_PATH/default/vscode/keybindings.json" "$keybindings"
fi
