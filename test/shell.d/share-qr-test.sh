#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

stub="$tmpdir/bin"
mkdir -p "$stub" "$tmpdir/home"
# Keep the developer's language setting out of the expected strings.
export HOME="$tmpdir/home"
nothing_title=$(OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-i18n" qr.nothingTitle)
too_much_title=$(OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-i18n" qr.tooMuchTitle)

cat >"$stub/qrencode" <<'SH'
#!/bin/bash
margin=4
while [[ $# -gt 0 ]]; do
  if [[ $1 == --margin ]]; then
    margin=$2
    shift 2
  else
    shift
  fi
done
printf 'margin=%s\n' "$margin" >>"${QRENCODE_LOG:-/dev/null}"
cat >"$QRENCODE_IN"
printf 'QR:%s\n' "$(<"$QRENCODE_IN")"
i=0
while (( i < QR_STUB_ROWS + margin )); do
  printf '\n'
  ((i++))
done
SH
cat >"$stub/tput" <<'SH'
#!/bin/bash
if [[ $1 == lines ]]; then
  printf '%s\n' "${TPUT_LINES:-0}"
else
  printf '%s\n' "${TPUT_COLS:-0}"
fi
SH
cat >"$stub/wl-paste" <<'SH'
#!/bin/bash
printf '%s' "${PASTE:-}"
SH
cat >"$stub/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"$NOTIFY_LOG"
SH
cat >"$stub/omarchy-launch-floating-terminal-with-presentation" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"$LAUNCH_LOG"
SH
chmod +x "$stub"/*

run_qr() {
  OMARCHY_PATH="$ROOT" PATH="$stub:$ROOT/bin:$PATH" QRENCODE_IN="$tmpdir/qr-in" NOTIFY_LOG="$tmpdir/notify" LAUNCH_LOG="$tmpdir/launch" \
    "$ROOT/bin/omarchy-cmd-qr" "$@"
}

: >"$tmpdir/notify"
if OMARCHY_PATH="$ROOT" PATH="$stub:$ROOT/bin:$PATH" PASTE="" NOTIFY_LOG="$tmpdir/notify" "$ROOT/bin/omarchy-cmd-qr" --display; then
  fail "share-qr refuses an empty clipboard"
fi
grep -Fq -- "$nothing_title" "$tmpdir/notify" ||
  fail "share-qr names an empty clipboard" "$(cat "$tmpdir/notify")"
pass "share-qr refuses an empty clipboard"

output=$(OMARCHY_PATH="$ROOT" PATH="$stub:$ROOT/bin:$PATH" QRENCODE_IN="$tmpdir/qr-in" "$ROOT/bin/omarchy-cmd-qr" --display "https://omarchy.org")
[[ $output == "QR:https://omarchy.org" ]] ||
  fail "share-qr encodes an explicit argument" "$output"
[[ $(<"$tmpdir/qr-in") == "https://omarchy.org" ]] ||
  fail "share-qr hands the argument to qrencode" "$(cat "$tmpdir/qr-in")"
pass "share-qr encodes an explicit argument"

output=$(OMARCHY_PATH="$ROOT" PATH="$stub:$ROOT/bin:$PATH" PASTE="hello from clip" QRENCODE_IN="$tmpdir/qr-in" "$ROOT/bin/omarchy-cmd-qr" --display)
[[ $output == "QR:hello from clip" ]] ||
  fail "share-qr encodes the clipboard" "$output"
pass "share-qr encodes the clipboard"

OMARCHY_PATH="$ROOT" PATH="$stub:$ROOT/bin:$PATH" PASTE="x" LAUNCH_LOG="$tmpdir/launch" \
  "$ROOT/bin/omarchy-cmd-qr" </dev/null >/dev/null ||
  fail "share-qr succeeds when it hands off to the floating terminal"
[[ $(<"$tmpdir/launch") == "omarchy-cmd-qr --display" ]] ||
  fail "share-qr opens a floating terminal when stdout is not a tty" "$(cat "$tmpdir/launch")"
pass "share-qr opens a floating terminal when stdout is not a tty"

PATH="$stub:$ROOT/bin:$PATH" PASTE=$'hello\n' OMARCHY_PATH="$ROOT" QRENCODE_IN="$tmpdir/qr-in" "$ROOT/bin/omarchy-cmd-qr" --display >/dev/null
[[ $(wc -c <"$tmpdir/qr-in" | tr -d ' ') == 6 ]] || fail "share-qr keeps a copied trailing newline"
pass "share-qr keeps a copied trailing newline"

long=$(python3 -c 'print("a"*2001)')
: >"$tmpdir/notify"
if OMARCHY_PATH="$ROOT" PATH="$stub:$ROOT/bin:$PATH" NOTIFY_LOG="$tmpdir/notify" "$ROOT/bin/omarchy-cmd-qr" --display "$long"; then
  fail "share-qr refuses a payload that cannot fit in a QR"
fi
grep -Fq -- "$too_much_title" "$tmpdir/notify" ||
  fail "share-qr names an oversized payload" "$(cat "$tmpdir/notify")"
pass "share-qr refuses a payload that cannot fit in a QR"

too_big_title=$(OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-i18n" qr.tooBigTitle)

# A code taller than the terminal must be refused, not printed scrolled.
: >"$tmpdir/notify"
if OMARCHY_PATH="$ROOT" PATH="$stub:$ROOT/bin:$PATH" QRENCODE_IN="$tmpdir/qr-in" \
  QRENCODE_LOG="$tmpdir/qrencode.log" QR_STUB_ROWS=40 NOTIFY_LOG="$tmpdir/notify" \
  TPUT_LINES=24 TPUT_COLS=80 "$ROOT/bin/omarchy-cmd-qr" --display "tall"; then
  fail "share-qr refuses a code taller than the terminal"
fi
grep -Fq -- "$too_big_title" "$tmpdir/notify" ||
  fail "share-qr names a code too tall for the terminal" "$(cat "$tmpdir/notify")"
pass "share-qr refuses a code taller than the terminal"

# A code that only fits with a tighter quiet zone is retried with margin 1.
# Inside the presentation wrapper the logo scrolls off first and only the
# two-row Done prompt shares the screen with the code, leaving 23 of 25 rows.
: >"$tmpdir/qrencode.log"
lines=$(OMARCHY_PATH="$ROOT" PATH="$stub:$ROOT/bin:$PATH" QRENCODE_IN="$tmpdir/qr-in" \
  QRENCODE_LOG="$tmpdir/qrencode.log" QR_STUB_ROWS=21 \
  TPUT_LINES=25 TPUT_COLS=80 "$ROOT/bin/omarchy-cmd-qr" --display "wide" | wc -l) ||
  fail "share-qr prints a code that fits the terminal"
(( lines == 23 )) ||
  fail "share-qr prints a code that fits the terminal" "$lines lines"
grep -Fq -- "margin=1" "$tmpdir/qrencode.log" ||
  fail "share-qr retries a tight fit with margin 1" "$(cat "$tmpdir/qrencode.log")"
pass "share-qr shrinks the quiet zone to fit the terminal"

# A code that fits the terminal itself but not with the two-row Done prompt
# below it must still be refused, or its top scrolls off the screen.
: >"$tmpdir/notify"
if OMARCHY_PATH="$ROOT" PATH="$stub:$ROOT/bin:$PATH" QRENCODE_IN="$tmpdir/qr-in" \
  QR_STUB_ROWS=23 NOTIFY_LOG="$tmpdir/notify" \
  TPUT_LINES=25 TPUT_COLS=80 "$ROOT/bin/omarchy-cmd-qr" --display "tall"; then
  fail "share-qr refuses a code the wrapper chrome pushes off screen"
fi
grep -Fq -- "$too_big_title" "$tmpdir/notify" ||
  fail "share-qr names a code too tall for the wrapped terminal" "$(cat "$tmpdir/notify")"
pass "share-qr refuses a code the wrapper chrome pushes off screen"
