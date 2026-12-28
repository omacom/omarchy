#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export HOME=$tmp TMPDIR=$tmp
cat >"$tmp/app" <<'APP'
#!/bin/bash
printf '%s\n' "$1" >"$OMARCHY_LOOK_SCREENSHOT"
APP
chmod +x "$tmp/app"

preview() {
  "$ROOT/bin/omarchy-agent-look-app" --out "${2:-$tmp/last shot.png}" -- "$tmp/app" "$1" >"$tmp/result" 2>&1
}

echo previous >"$tmp/last shot.png"
preview invalid && fail "an unreadable screenshot fails the preview"
[[ $(<"$tmp/last shot.png") == "previous" ]] || fail "a failed preview keeps the previous screenshot"
! grep -q '^screenshot:' "$tmp/result" || fail "a failed preview announces no screenshot"
preview $'P3\n1 1\n255\n255 0 0' || fail "a valid preview succeeds" "$(cat "$tmp/result")"
[[ $(magick identify -format '%m' "$tmp/last shot.png") == "PNG" ]] || fail "a successful preview replaces the previous screenshot"
pass "app previews replace the requested file only after conversion succeeds"

preview $'P3\n1 1\n255\n255 0 0' "$tmp/last shot.jpg" || fail "a JPEG preview succeeds" "$(cat "$tmp/result")"
[[ $(magick identify -format '%m' "$tmp/last shot.jpg") == "JPEG" ]] || fail "a .jpg preview contains JPEG data"
pass "app previews use the requested output format"
