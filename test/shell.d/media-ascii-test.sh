#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

cd "$work"
magick -size 8x8 xc:black png:- >"-logo%d.png"
"$ROOT/bin/omarchy-media-ascii" --width 4 --height 2 -- "-logo%d.png" "-out.txt" >/dev/null
[[ -s ./-out.txt ]] || fail "ASCII export writes dash-prefixed paths after --"
pass "ASCII export accepts dash-prefixed paths after --"

# A file in place of the parent blocks mkdir. A dangling link blocks cp alone.
touch ./-exports
ln -s missing/art.txt ./-link
for destination in -exports/art.txt -link; do
  if "$ROOT/bin/omarchy-media-ascii" -- "-logo%d.png" "$destination" >output 2>&1; then
    fail "ASCII export fails for $destination" "$(cat output)"
  fi
  ! grep -Fq 'Wrote ASCII art' output || fail "failed export reports success for $destination"
done
pass "ASCII export reports directory and copy failures"
