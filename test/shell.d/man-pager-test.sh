#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export PATH="$ROOT/bin:$PATH"
export _OMARCHY_ENV_BOOTSTRAPPED=1 BAT_PAGING=never
source "$ROOT/default/bash/envs"

# bat can split a link terminator while highlighting an option argument.
open=$'\e]8;;https://example.org/ls\e\\'
close=$'\e]8;;\e\\'
page=$'LS(1)\n\nOPTIONS\n     --block-size=SIZE\n     Next line'
linked=${page/--block-size=SIZE/"$open--block-size=SIZE$close"}
export BAT_CONFIG_PATH
BAT_CONFIG_PATH=$(mktemp)
trap 'rm -f "$BAT_CONFIG_PATH"' EXIT
echo --color=always >"$BAT_CONFIG_PATH"

out=$(sh -c "$MANPAGER" <<<"${linked/--block-size=SIZE/$'\e[1m--block-size=SIZE\e[0m'}")
plain=${out//"$open"/}
[[ ${plain//"$close"/} == "$(bat -l man -p <<<"$page")" ]] || fail "man pages keep bat highlighting"
[[ $(sed -E $'s/\033\\[[0-9;]*m//g' <<<"$out") == "$linked" ]] ||
  fail "the man page link covers just the option and its argument"
pass "man pages keep OSC 8 links and bat highlighting"

# col expands the tab on the line carrying the closing marker.
span=$'part 1\n\tpart 2'
out=$(printf '%s%s%s\nnext\n' "$open" "$span" "$close" | sh -c "$MANPAGER")
[[ $out == "$(printf '%s\nnext\n' "$span" | col -bx | bat -l man -p)" ]] ||
  fail "an unmappable link leaves neither the next line nor the terminal linked"
pass "man pages drop both ends of an unmappable link"
