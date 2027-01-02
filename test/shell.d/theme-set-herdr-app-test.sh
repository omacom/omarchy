#!/bin/bash

set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

home=$(mktemp -d)
trap 'rm -rf "$home"' EXIT
export HOME=$home HERDR_APP_HOME="$home/herdr" XDG_RUNTIME_DIR=$home
source_file="$home/.local/state/omarchy/current/theme/herdr-app.json"
target="$HERDR_APP_HOME/themes/omarchy.json"
mkdir -p "${source_file%/*}" "$HERDR_APP_HOME"

publish() {
  "$ROOT/bin/omarchy-theme-set-herdr-app"
}

palette=$(jq -n '{background:"#000000", foreground:"#ffffff", selection:"#abcdef", ansi:[range(16) | "#222222"]}')
printf '%s\n' "$palette" >"$source_file"
publish
cmp -s "$source_file" "$target" || fail "Herdr accepts a palette without an optional cursor"

for invalid in \
  "$palette"$'\n'"$palette" \
  "$(jq '.cursor = false' <<<"$palette")" \
  "$(jq '.ansi[5] += "\n"' <<<"$palette")" \
  "$(jq '.colors = {button:"#112233\n"}' <<<"$palette")"; do
  printf '%s\n' "$invalid" >"$source_file"
  publish
  [[ $(<"$target") == "$palette" ]] || fail "Herdr keeps the last good palette" "$invalid"
done

rm "$target"
mkdir "$target"
printf '%s\n' "$palette" >"$source_file"
if publish || [[ -n $(ls -A "$target") ]]; then
  fail "Herdr publication must fail without leaving a file inside a directory at the theme path"
fi
pass "Herdr publishes one valid palette to the exact theme path"
