echo "Move Retro 82 to Afterglow, the theme that replaces it"

# Dated before 1787481315 so a 4.0 upgrade gets here before that swaps a removed
# theme for the default.
current="$HOME/.local/state/omarchy/current"
themes="$HOME/.config/omarchy/themes"
backgrounds="$HOME/.config/omarchy/backgrounds"

active=$(cat "$current/theme.name" 2>/dev/null || true)
wallpaper=$(readlink -f "$current/background" 2>/dev/null || true)
moved=""

# A Retro 82 of the user's own, with a palette and wallpapers, works without the
# bundled one and stays. Only a bundled wallpaper on screen has to go.
own="$themes/retro-82"
if [[ ( -f $own/colors.toml || -f $own/alacritty.toml ) && -d $own/backgrounds ]]; then
  if [[ $active == "retro-82" && $wallpaper == */current/theme/backgrounds/* && ! -f $own/backgrounds/${wallpaper##*/} ]]; then
    OMARCHY_THEME_WAIT=1 OMARCHY_RELOAD_SKIP_REPLACED=1 omarchy-theme-set retro-82
  fi
  exit 0
fi

# Overrides and backgrounds the user added to Retro 82 carry over to Afterglow.
for dir in "$themes" "$backgrounds"; do
  if [[ -d $dir/retro-82 && ! -e $dir/afterglow ]]; then
    mv "$dir/retro-82" "$dir/afterglow"
    wallpaper=${wallpaper/#"$dir/retro-82/"/"$dir/afterglow/"}
    moved=1
  fi
done

if [[ $active == "retro-82" ]]; then
  # A wallpaper of the user's own stays on screen; a bundled one gives way to the boat.
  if [[ ! -f $wallpaper ]] || [[ $wallpaper == */current/theme/backgrounds/* && ! -f $themes/afterglow/backgrounds/${wallpaper##*/} ]]; then
    wallpaper="$current/theme/backgrounds/0-the-forgotten-boat.webp"
  fi

  mkdir -p "$HOME/.local/state/omarchy/theme-backgrounds"
  printf '%s\n' "$wallpaper" >"$HOME/.local/state/omarchy/theme-backgrounds/afterglow"
fi

if [[ $active == "retro-82" || ( $active == "afterglow" && -n $moved ) ]]; then
  OMARCHY_THEME_WAIT=1 OMARCHY_RELOAD_SKIP_REPLACED=1 omarchy-theme-set afterglow
fi
