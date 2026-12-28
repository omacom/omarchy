#!/bin/bash

# Re-offers the last captured clipboard entry after its source app closes,
# only when the live Wayland clipboard is still empty. Exits 2 when skipped
# so Clipboard.qml knows wl-copy never ran.

set -o pipefail

resolve_clipboard_core() {
  [[ ${OMARCHY_CLIPBOARD_DISABLE_RUST:-0} == "1" ]] && return 1

  local candidate
  if [[ -n ${OMARCHY_PATH:-} ]]; then
    for candidate in \
      "$OMARCHY_PATH/bin/omarchy-clipboard-core" \
      "$OMARCHY_PATH/cmd/omarchy-clipboard/build/omarchy-clipboard-core" \
      "$OMARCHY_PATH/cmd/omarchy-clipboard/target/release/omarchy-clipboard-core"; do
      if [[ -x $candidate ]]; then
        printf '%s' "$candidate"
        return 0
      fi
    done
  fi

  command -v omarchy-clipboard-core 2>/dev/null
}

if core=$(resolve_clipboard_core); then
  exec "$core" persist "$@"
fi

clipboard_empty() {
  timeout 1s wl-paste --list-types >/dev/null 2>&1
  (( $? == 1 ))
}

case "${1:-}" in
text)
  clipboard_empty || exit 2
  jq -rj '.' | wl-copy --type text/plain >/dev/null 2>&1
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
