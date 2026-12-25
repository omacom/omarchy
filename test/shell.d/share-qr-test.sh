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
cat >"$QRENCODE_IN"
printf 'QR:%s\n' "$(<"$QRENCODE_IN")"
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
  "$ROOT/bin/omarchy-cmd-qr" </dev/null >/dev/null || true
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
