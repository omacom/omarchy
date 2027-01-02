#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command magick
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
convert_logo="$ROOT/bin/omarchy-transcode-ascii"
magick -size 12x12 xc:white -fill black -draw 'rectangle 4,4 7,7' "$tmp/logo.png"
cp "$tmp/logo.png" "$tmp/original"
ln "$tmp/logo.png" "$tmp/alias"
! "$convert_logo" "$tmp/logo.png" "$tmp/alias" || fail "the input image cannot be its own output"
! "$convert_logo" "$tmp/logo.png" "$tmp/new/../alias" || fail "creating the output directory can make the output refer to the input"
cmp "$tmp/original" "$tmp/logo.png" || fail "a second name for the input preserves the image"

LC_ALL=C "$convert_logo" "$tmp/logo.png" "$tmp/art" --width 6 --height 3
grep -q '⣿' "$tmp/art" || fail "Braille dots are UTF-8 even in the C locale"
cp "$tmp/art" "$tmp/saved"
magick -size 12x12 xc:none "$tmp/blank.png"
! "$convert_logo" "$tmp/blank.png" "$tmp/art" || fail "an invisible image has no logo pixels"
cmp "$tmp/saved" "$tmp/art" || fail "an invisible image preserves the last logo"
pass "ASCII export preserves source images and emits visible Unicode artwork"
