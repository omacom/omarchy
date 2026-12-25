#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

OMARCHY_PATH="$ROOT" python "$ROOT/test/shell.d/input-method-checks.py"

XDG_CONFIG_HOME=$(mktemp -d)
export XDG_CONFIG_HOME
trap 'rm -rf "$XDG_CONFIG_HOME"' EXIT
unset LC_ALL LC_CTYPE LANGUAGE PANGO_LANGUAGE
export LANG=en_US.UTF-8 FC_LANG=en

fc_family() { fc-match -f '%{family}' "$1"; }
symbol_before=$(fc_family 'Cantarell:charset=2605')
python "$ROOT/default/input-methods/configure.py" font sc

han=$(fc_family 'Cantarell:charset=9aa8')
[[ $han == "Noto Sans CJK SC" ]] || fail "named fonts use the chosen Han forms" "matched $han"
pass "named fonts use the chosen Han forms"

tagged=$(fc_family 'Cantarell:charset=9aa8:lang=ja')
[[ $tagged == "Noto Sans CJK JP" ]] || fail "tagged Han keeps its language's forms" "matched $tagged"
pass "tagged Han keeps its language's forms"

symbol_after=$(fc_family 'Cantarell:charset=2605')
[[ $symbol_after == "$symbol_before" ]] || fail "CJK preference leaves unrelated symbols alone" "$symbol_before -> $symbol_after"
pass "CJK preference leaves unrelated symbols alone"

pango-view --no-display --font='Cantarell 30' --text='直骨今海令' --serialize-to="$XDG_CONFIG_HOME/han.json"
jq -e '[.output.lines[].runs[].font.description] | length > 0 and all(startswith("Noto Sans CJK SC "))' \
  "$XDG_CONFIG_HOME/han.json" >/dev/null || fail "Pango uses the chosen forms for untagged Han"
pass "Pango uses the chosen forms for untagged Han"
