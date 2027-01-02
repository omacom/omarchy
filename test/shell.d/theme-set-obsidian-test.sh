#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export HOME
HOME=$(mktemp -d)
trap 'rm -rf "$HOME"' EXIT
theme="$HOME/.local/state/omarchy/current/theme"
mkdir -p "$theme" "$HOME/.config/obsidian"
echo 'body { color: red; }' >"$theme/obsidian.css"

first="$HOME/"$'Work\nNotes'
second="$HOME/Books "
mkdir -p "$first/.obsidian" "$second/.obsidian" "$HOME/Books/.obsidian"
jq -n --arg a "$first" --arg b "$second" \
  '{vaults: {a: {path: $a}, broken: false, b: {path: $b}}}' >"$HOME/.config/obsidian/obsidian.json"
"$ROOT/bin/omarchy-theme-set-obsidian"
for vault in "$first" "$second"; do
  cmp "$theme/obsidian.css" "$vault/.obsidian/themes/Omarchy/theme.css"
done
[[ ! -e $HOME/Books/.obsidian/themes ]] || fail "sync wrote to the trimmed vault path"
pass "Obsidian sync preserves vault paths and skips malformed records"
