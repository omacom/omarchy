xdg_open_source="${BASH_SOURCE[0]%/*}/xdg-open"
xdg_open_wrapper="${OMARCHY_XDG_OPEN_WRAPPER:-/usr/local/bin/xdg-open}"

# Keep custom wrappers and let later users finish the migration without sudo.
[[ ! -L $xdg_open_wrapper ]] || return 0
if [[ -e $xdg_open_wrapper ]]; then
  grep -qF '# Omarchy: delegate graphical xdg-open calls to gio open' "$xdg_open_wrapper" || return 0
  if [[ -x $xdg_open_wrapper ]] && cmp -s "$xdg_open_source" "$xdg_open_wrapper"; then
    return 0
  fi
fi

if (( EUID == 0 )) || [[ -n ${OMARCHY_XDG_OPEN_WRAPPER:-} ]]; then
  install -Dm755 "$xdg_open_source" "$xdg_open_wrapper"
else
  sudo install -Dm755 "$xdg_open_source" "$xdg_open_wrapper"
fi
