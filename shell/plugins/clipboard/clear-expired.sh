#!/bin/bash

# Empties the live clipboard when it still holds a text that just expired from
# the history. The expired texts arrive on stdin as a JSON array, and both they
# and the live text, which may be a copy the history never kept, reach jq over
# stdin: a command line is readable by other users. They are already gone from
# the history, so nothing offers them again once the clipboard is empty.

set -o pipefail

expired=$(timeout 2s jq -c '[.[] | strings]' 2>/dev/null) || exit 0
[[ $expired == "[]" ]] && exit 0
current=$(timeout 2s wl-paste --type text --no-newline 2>/dev/null | jq -Rs .) || exit 0
[[ $current == '""' ]] && exit 0

if printf '%s\n%s\n' "$expired" "$current" | jq -se '.[1] as $current | .[0] | index($current) != null' >/dev/null 2>&1; then
  timeout 5s wl-copy --clear </dev/null >/dev/null 2>&1 || true
fi
