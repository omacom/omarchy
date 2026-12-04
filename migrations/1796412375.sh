echo "Raise tmux's input buffer so full-screen sixel images survive"

tmux_config="$HOME/.config/tmux/tmux.conf"

# tmux silently drops any escape sequence larger than the 1 MiB default, which
# discards the single sixel DCS chafa sends for a full-screen image on foot.
# Appending writes through the path, so a tmux.conf symlinked out of a
# dotfiles repo keeps pointing where it pointed.
if [[ -f $tmux_config ]] && ! grep -q '^set -s input-buffer-size ' "$tmux_config"; then
  printf '\n# Let full-screen sixel images through the input buffer\nset -s input-buffer-size 16777216\n' >>"$tmux_config"
  omarchy-restart-tmux
fi
