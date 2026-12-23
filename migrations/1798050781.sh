echo "Move Retro 82 to Afterglow, the theme that replaces it"

current="$HOME/.local/state/omarchy/current"
own_theme="$HOME/.config/omarchy/themes/retro-82"
user_backgrounds="$HOME/.config/omarchy/backgrounds"
still="0-the-forgotten-boat.webp"

# An earlier migration's refresh may already have turned Retro 82 into Afterglow,
# without its wallpaper.
theme=$(cat "$current/theme.name" 2>/dev/null || true)
[[ $theme == "retro-82" || $theme == "afterglow" ]] || exit 0

# A Retro 82 with the user's own palette still works, so it stays.
if [[ -f $own_theme/colors.toml || -f $own_theme/alacritty.toml ]]; then
  exit 0
fi

if [[ ! -f /usr/share/omarchy/themes/afterglow/backgrounds/$still ]]; then
  echo "Waiting for omarchy-themes-backgrounds with the Afterglow backgrounds"
  exit 75
fi

# Backgrounds the user added to Retro 82 come along.
if [[ -d $user_backgrounds/retro-82 && ! -e $user_backgrounds/afterglow ]]; then
  mv "$user_backgrounds/retro-82" "$user_backgrounds/afterglow"
fi

if [[ $theme == "retro-82" || ! -f $current/theme/backgrounds/$still || ! -e $current/background ]]; then
  OMARCHY_THEME_WAIT=1 OMARCHY_RELOAD_SKIP_REPLACED=1 omarchy-theme-set afterglow
fi
