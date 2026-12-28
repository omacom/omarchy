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
  # omarchy-theme-set overlays files first, then replaces colors.toml from
  # theme.toml. It drops symlinks inside themes installed from git.
  for name in theme.toml colors.toml; do
    file="$user/$name"
    if [[ ! -f $file || ( -L $file && ! -L $user && -d $user/.git ) ]]; then
      file="$stock_themes/$id/$name"
    fi
    [[ -f $file ]] || continue
    if [[ $name == "theme.toml" ]]; then
      colors=$(omarchy-theme-unpack --colors "$file" 2>/dev/null) || break
      print_palette "$id" <<<"$colors"
    else
      print_palette "$id" <"$file"
    fi
    break
  done
done < <(omarchy-theme-list --folders 2>/dev/null)
