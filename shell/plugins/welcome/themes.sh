#!/bin/bash

user_themes="$HOME/.config/omarchy/themes"
stock_themes="$OMARCHY_PATH/themes"

print_palette() {
  local line
  printf '===THEME===%s\n' "$1"
  while IFS= read -r line || [[ -n $line ]]; do
    if [[ $line =~ ^(accent|background|foreground|red|yellow|green|blue|magenta)[[:space:]]*= ]]; then
      printf '%s\n' "$line"
    fi
  done
}

while IFS= read -r id; do
  [[ -n $id ]] || continue
  user="$user_themes/$id"
  stock="$stock_themes/$id"
  # omarchy-theme-set unpacks the stock theme before applying user files.
  # A user's own theme.toml replaces their colors.toml.
  for file in "$user/theme.toml" "$user/colors.toml" "$stock/theme.toml" "$stock/colors.toml"; do
    [[ -f $file ]] || continue
    # A linked theme.toml delays unpacking until after the overlay. Git themes
    # drop the link during staging, so the bundled theme.toml wins if present.
    if [[ ${file%/*} == "$user" && -L $file && ! -L $user && -d $user/.git ]]; then
      [[ $file == "$user/theme.toml" && -f $stock/theme.toml ]] || continue
      file="$stock/theme.toml"
    fi
    if [[ ${file##*/} == "theme.toml" ]]; then
      colors=$(omarchy-theme-unpack --colors "$file" 2>/dev/null) || break
      print_palette "$id" <<<"$colors"
    else
      print_palette "$id" <"$file"
    fi
    break
  done
done < <(omarchy-theme-list --folders 2>/dev/null)
