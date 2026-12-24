# Delegate graphical xdg-open calls to gio open so file opening matches the
# file manager (shared-mime-info detection, parent-type mimeapps.list
# inheritance, and Terminal=true handling) instead of xdg-open's generic
# fallback.
xdg_open_wrapper="${OMARCHY_XDG_OPEN_WRAPPER:-/usr/local/bin/xdg-open}"

if [[ ! -L $xdg_open_wrapper ]] && {
  [[ ! -e $xdg_open_wrapper ]] ||
    grep -qF '# Omarchy: delegate graphical xdg-open calls to gio open' "$xdg_open_wrapper" 2>/dev/null
}; then
  install -Dm755 /dev/stdin "$xdg_open_wrapper" <<'EOF'
#!/bin/bash

# Omarchy: delegate graphical xdg-open calls to gio open so file opening
# matches the file manager (shared-mime-info detection, parent-type
# mimeapps.list inheritance, and Terminal=true handling).
if (( $# == 1 )) && [[ -n $1 && $1 != -* ]] &&
  [[ -n ${DISPLAY:-} || -n ${WAYLAND_DISPLAY:-} ]] &&
  [[ ! -f ${XDG_RUNTIME_DIR:-}/flatpak-info ]] &&
  command -v gio >/dev/null 2>&1; then
  if [[ -e $1 && $1 != /* && $1 != ./* ]]; then
    exec gio open "./$1"
  fi
  exec gio open "$1"
else
  exec /usr/bin/xdg-open "$@"
fi
EOF
fi
