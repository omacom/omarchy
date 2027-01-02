echo "Resize Ghostty splits with Ctrl+Alt+Shift+Arrows"

ghostty_config="$HOME/.config/ghostty/config"

if [[ -f $ghostty_config && -w $ghostty_config ]] && ! grep -Eq '^[[:space:]]*keybind[[:space:]]*=.*(resize_split:[a-z]+,10$|(ctrl|control)\+alt\+shift\+(arrow_)?(up|down|left|right)=)' "$ghostty_config"; then
  cat >>"$ghostty_config" <<'EOF'

# Hyprland takes Ghostty's own Super+Ctrl+Shift+Arrows, so resize with the tmux keys. Without a split, tmux still gets them.
keybind = performable:control+alt+shift+arrow_down=resize_split:down,10
keybind = performable:control+alt+shift+arrow_up=resize_split:up,10
keybind = performable:control+alt+shift+arrow_left=resize_split:left,10
keybind = performable:control+alt+shift+arrow_right=resize_split:right,10
EOF
fi
