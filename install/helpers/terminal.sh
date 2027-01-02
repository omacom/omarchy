set_terminal_preference() {
  local desktop_id=$1 config_dir="${XDG_CONFIG_HOME:-$HOME/.config}"
  local list="$config_dir/xdg-terminals.list"

  mkdir -p "$config_dir" || return 1
  [[ ! -e $list || ( -f $list && -w $list ) ]] || return 1
  if [[ -s $list ]]; then
    # Move the selection to the front without losing fallbacks or exclusions.
    sed --follow-symlinks -i -e "1i$desktop_id" -e "/^[[:space:]]*${desktop_id//./[.]}[[:space:]]*$/d" "$list"
  else
    printf '%s\n' "$desktop_id" >"$list"
  fi
}
