echo "Move Retro 82 to Afterglow, the theme that replaces it"

# Afterglow has Retro 82's palette with other wallpapers. Dated before 1787481315
# so a 4.0 upgrade gets here before that swaps a removed theme for the default.
current="$HOME/.local/state/omarchy/current"
themes="$HOME/.config/omarchy/themes"
backgrounds="$HOME/.config/omarchy/backgrounds"
packaged_backgrounds="/usr/share/omarchy/themes/afterglow/backgrounds"

active=$(cat "$current/theme.name" 2>/dev/null || true)
wallpaper=$(readlink -f "$current/background" 2>/dev/null || true)
theme="afterglow"
moved=""

# A Retro 82 of the user's own, with a palette and wallpapers, works without the
# bundled one and stays. Anything less sat on top of it, so it moves to Afterglow.
if [[ ( -f $themes/retro-82/colors.toml || -f $themes/retro-82/alacritty.toml ) && -d $themes/retro-82/backgrounds ]]; then
  theme="retro-82"
  packaged_backgrounds="$themes/retro-82/backgrounds"
else
  for dir in "$themes" "$backgrounds"; do
    if [[ -d $dir/retro-82 && ! -e $dir/afterglow ]]; then
      mv "$dir/retro-82" "$dir/afterglow"
      wallpaper=${wallpaper/#"$dir/retro-82/"/"$dir/afterglow/"}
      moved=1
    fi
  done
fi

# Keep the wallpaper on screen, saving a copy when the theme no longer has it.
if [[ $active == "retro-82" && -f $wallpaper ]]; then
  if [[ $wallpaper == */current/theme/backgrounds/* && ! -f $packaged_backgrounds/${wallpaper##*/} ]]; then
    mkdir -p "$backgrounds/$theme"
    cp --update=none "$wallpaper" "$backgrounds/$theme/"
    wallpaper="$backgrounds/$theme/${wallpaper##*/}"
    ln -nsf "$wallpaper" "$current/background"
  fi

  mkdir -p "$HOME/.local/state/omarchy/theme-backgrounds"
  printf '%s\n' "$wallpaper" >"$HOME/.local/state/omarchy/theme-backgrounds/$theme"
fi

if [[ $theme == "afterglow" ]] && [[ $active == "retro-82" || ( $active == "afterglow" && -n $moved ) ]]; then
  OMARCHY_THEME_WAIT=1 OMARCHY_RELOAD_SKIP_REPLACED=1 omarchy-theme-set afterglow
fi
