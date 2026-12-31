echo "Clean the wallpapers of themes installed from a git repo"

# These themes go without their wallpapers until the package is there. A
# checkout can run ahead of it.
if ! pacman -Si omarchy-wallpaper-clean &>/dev/null; then
  echo "Waiting for the omarchy-wallpaper-clean package to reach the repository" >&2
  exit 75
fi

omarchy-pkg-add omarchy-wallpaper-clean

# Such a theme in use was staged with its images as they came.
theme_name=$(cat "$HOME/.local/state/omarchy/current/theme.name" 2>/dev/null || true)
if [[ -n $theme_name && -d $HOME/.config/omarchy/themes/$theme_name/.git ]]; then
  omarchy-theme-refresh
fi

# The theme picker cleans their previews once. Its next open would wait for that.
omarchy-theme-switcher --print-rows >/dev/null || true
