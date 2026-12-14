#!/bin/bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

SHOW_LOGO="$ROOT/bin/omarchy-show-logo"

max_line_width() {
  python3 -c '
import re, sys
ansi = re.compile(r"\x1b\[[0-9;]*m")
lines = [ansi.sub("", l) for l in sys.stdin.read().splitlines()]
print(max((len(l) for l in lines), default=0))
'
}

for dims in "80:24" "50:12" "30:8" "18:6" "18:4" "18:3" "18:2" "10:4" "4:2"; do
  cols=${dims%%:*}
  rows=${dims##*:}
  output=$(COLUMNS=$cols LINES=$rows bash "$SHOW_LOGO" --no-clear)
  width=$(printf '%s\n' "$output" | max_line_width)
  height=$(printf '%s\n' "$output" | awk 'END { print NR }')
  (( width <= cols )) || fail "logo width $width exceeded terminal cols $cols at ${cols}x${rows}"
  (( height <= rows )) || fail "logo height $height exceeded terminal rows $rows at ${cols}x${rows}"
  [[ -n $output ]] || fail "logo output was empty at ${cols}x${rows}"
done

wide_output=$(COLUMNS=80 LINES=24 bash "$SHOW_LOGO" --no-clear)
[[ $wide_output == *"⣿"* ]] || fail "expected Braille Unicode characters in wide logo"

medium_output=$(COLUMNS=50 LINES=12 bash "$SHOW_LOGO" --no-clear)
[[ $medium_output == *"⣿"* && $medium_output != "$wide_output" ]] ||
  fail "expected medium Braille tier at 50x12"

compact_output=$(COLUMNS=30 LINES=8 bash "$SHOW_LOGO" --no-clear)
[[ $compact_output == *"⣿"* && $compact_output != "$medium_output" ]] ||
  fail "expected compact Braille tier at 30x8"

fallback_output=$(COLUMNS=10 LINES=4 bash "$SHOW_LOGO" --no-clear)
[[ $fallback_output == *"Omarchy"* ]] ||
  fail "expected compact Omarchy text fallback at 10x4"

# Verify SIGWINCH in --watch mode triggers a redraw without blocking.
winch_out=$(mktemp)
trap 'rm -f "$winch_out"' EXIT
COLUMNS=80 LINES=24 bash "$SHOW_LOGO" --no-clear --watch </dev/null >"$winch_out" 2>/dev/null &
watch_pid=$!
sleep 0.15
kill -WINCH "$watch_pid"
sleep 0.25
kill -TERM "$watch_pid" 2>/dev/null || true
wait "$watch_pid" 2>/dev/null || true

braille_renders=$(grep -c "⣿" "$winch_out" || true)
(( braille_renders >= 2 )) || fail "expected SIGWINCH in --watch mode to redraw logo (got $braille_renders)"

pass "omarchy-show-logo renders responsive Braille tiers and handles SIGWINCH"
