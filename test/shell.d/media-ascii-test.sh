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
