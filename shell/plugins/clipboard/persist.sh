#!/bin/bash

# Re-offers the last captured clipboard entry after its source app closes,
# only when the live Wayland clipboard is still empty. Exits 2 when skipped
# so Clipboard.qml knows wl-copy never ran.

set -o pipefail

clipboard_empty() {
  timeout 1s wl-paste --list-types >/dev/null 2>&1
  (( $? == 1 ))
}

case "${1:-}" in
text)
  clipboard_empty || exit 2
  jq -rj '.' | wl-copy --type text/plain >/dev/null 2>&1
  ;;
rich)
  clipboard_empty || exit 2
  omarchy-clipboard-copy-rich >/dev/null 2>&1
  ;;
image)
  mime=${2:-}
  path=${3:-}
  [[ -n $mime && -r $path ]] || exit 2
  clipboard_empty || exit 2
  wl-copy --type "$mime" <"$path" >/dev/null 2>&1
  ;;
*)
  exit 2
  ;;
esac
