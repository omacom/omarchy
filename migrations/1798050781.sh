echo "Move Retro 82 to Afterglow, the theme that replaces it"

# Omarchy no longer ships Retro 82, and refreshing a theme that no longer exists
# fails. A user's own complete copy of it still works, so it stays.
theme=$(cat "$HOME/.local/state/omarchy/current/theme.name" 2>/dev/null || true)
[[ $theme == "retro-82" && ! -f $HOME/.config/omarchy/themes/retro-82/colors.toml ]] || exit 0

if [[ ! -d /usr/share/omarchy/themes/afterglow/backgrounds ]]; then
  echo "Waiting for omarchy-themes-backgrounds with the Afterglow backgrounds"
  exit 75
fi

# Backgrounds the user added to Retro 82 come along.
user_backgrounds="$HOME/.config/omarchy/backgrounds"
if [[ -d $user_backgrounds/retro-82 && ! -e $user_backgrounds/afterglow ]]; then
  mv "$user_backgrounds/retro-82" "$user_backgrounds/afterglow"
fi

OMARCHY_THEME_WAIT=1 omarchy-theme-set afterglow
