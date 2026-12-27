echo "Fix inverted split keybinding labels in user tmux config"

tmux_config="$HOME/.config/tmux/tmux.conf"
[[ -f $tmux_config ]] || exit 0

if grep -Eq '^bind -N "(Split pane vertically" (-n M-Enter|h) split-window -v|Split pane horizontally" (-n M-S-Enter|v) split-window -h) -c "#\{pane_current_path\}"$' "$tmux_config"; then
  if [[ -w $tmux_config ]] && sed -i --follow-symlinks -E \
    -e 's/^bind -N "Split pane vertically" ((-n M-Enter|h) split-window -v -c "#\{pane_current_path\}")$/bind -N "Split pane horizontally" \1/' \
    -e 's/^bind -N "Split pane horizontally" ((-n M-S-Enter|v) split-window -h -c "#\{pane_current_path\}")$/bind -N "Split pane vertically" \1/' \
    "$tmux_config"; then
    omarchy-restart-tmux || echo "Could not reload tmux. The new labels will apply when tmux starts again."
  else
    echo "Could not update $tmux_config; update the split keybinding labels manually."
  fi
fi
