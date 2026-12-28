#!/bin/bash

# Lists available Omarchy themes and the palette keys Welcome draws swatches
# from, following omarchy-theme-set precedence (user theme over stock).

user_themes="$HOME/.config/omarchy/themes"
stock_themes="$OMARCHY_PATH/themes"

while IFS= read -r id; do
  [[ -n $id ]] || continue
  if [[ -f $user_themes/$id/colors.toml ]]; then
    colors="$user_themes/$id/colors.toml"
  elif [[ -f $stock_themes/$id/colors.toml ]]; then
    colors="$stock_themes/$id/colors.toml"
  else
    continue
  fi
  printf '===THEME===%s\n' "$id"
  while IFS= read -r line || [[ -n $line ]]; do
    if [[ $line =~ ^(accent|background|foreground|red|yellow|green|blue|magenta)[[:space:]]*= ]]; then
      printf '%s\n' "$line"
    fi
  done <"$colors"
done < <(omarchy-theme-list --folders 2>/dev/null)
