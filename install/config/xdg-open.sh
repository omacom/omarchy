# Delegate graphical xdg-open calls to gio open so file opening matches the
# file manager (shared-mime-info detection, parent-type mimeapps.list
# inheritance, and Terminal=true handling) instead of xdg-open's generic
# fallback.
xdg_open_wrapper="${OMARCHY_XDG_OPEN_WRAPPER:-/usr/local/bin/xdg-open}"

if [[ ! -e $xdg_open_wrapper && ! -L $xdg_open_wrapper ]] ||
  grep -qxF '  exec gio open "$1"' "$xdg_open_wrapper" 2>/dev/null; then
  install -Dm755 /dev/stdin "$xdg_open_wrapper" <<'EOF'
#!/bin/bash

# Omarchy: delegate graphical xdg-open calls to gio open so file opening
# matches the file manager (shared-mime-info detection, parent-type
# mimeapps.list inheritance, and Terminal=true handling).
if (( $# == 1 )) && [[ -n $1 && $1 != -* ]] &&
  [[ -n ${DISPLAY:-} || -n ${WAYLAND_DISPLAY:-} ]] &&
  [[ ! -f ${XDG_RUNTIME_DIR:-}/flatpak-info ]] &&
  command -v gio >/dev/null 2>&1; then
  gio open "$1"
  gio_status=$?

  # gio reports 1 for a missing file, where xdg-open documents 2.
  if (( gio_status != 0 )); then
    target="$1"
    case $target in
      file://localhost/*) target=${target#file://localhost} ;;
      file:///*) target=${target#file://} ;;
    esac

    if [[ ! -e $target ]] && ! [[ $target =~ ^[A-Za-z][A-Za-z0-9+.-]*: ]]; then
      exit 2
    fi
  fi

  exit "$gio_status"
else
  exec /usr/bin/xdg-open "$@"
fi
EOF
fi
