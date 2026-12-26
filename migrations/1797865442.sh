echo "Draw Claude Code sessions in the desktop app in the current Omarchy theme"

"$OMARCHY_PATH/bin/omarchy-agent-skills-link"

# The current theme was staged before claude-desktop.json had a template. A
# theme the user removed can't be refreshed; theirs comes with the next switch.
theme=$(cat "$HOME/.local/state/omarchy/current/theme.name" 2>/dev/null || true)
if [[ -n $theme && ( -d $OMARCHY_PATH/themes/$theme || -d $HOME/.config/omarchy/themes/$theme ) ]]; then
  omarchy-theme-refresh
fi
