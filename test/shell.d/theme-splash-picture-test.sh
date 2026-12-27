#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin" "$test_tmp/login"
set_picture="$ROOT/bin/omarchy-theme-set-splash-picture"
picture="$test_tmp/login/shutdown-picture.png"

# The user's half: any image becomes a small grid for the other side of sudo.
printf '#!/bin/bash\ncat >"%s/grid"\n' "$test_tmp" >"$test_tmp/bin/sudo"
chmod +x "$test_tmp/bin/sudo"
magick -size 1000x500 gradient:red-blue -set comment "a comment" "png:$test_tmp/big.png"
PATH="$test_tmp/bin:$PATH" "$set_picture" shutdown "$test_tmp/big.png" black
[[ $(stat -c %s "$test_tmp/grid") == $((4 + 48 + 320 * 160)) ]] || fail "an image is shrunk to a grid"
printf 'not an image' >"$test_tmp/bad.png"
! PATH="$test_tmp/bin:$PATH" "$set_picture" shutdown "$test_tmp/bad.png" black 2>/dev/null || fail "what isn't a PNG is refused"
pass "an image becomes a small grid of colors"

if ! unshare --user --map-root-user --mount true 2>/dev/null || [[ ! -d /var/lib/omarchy/login ]]; then
  skip "unshare or /var/lib/omarchy/login unavailable; skipping the root half"
  exit
fi

as_root() {
  unshare --user --map-root-user --mount bash -c 'mount --bind "$1" /var/lib/omarchy/login && "$2" "$3"' _ "$test_tmp/login" "$set_picture" "${1:-shutdown}"
}

as_root <"$test_tmp/grid"
[[ $(magick identify -format '%wx%h' "$picture") == 960x480 && $(stat -c %a "$picture") == 644 ]] || fail "root writes the grid enlarged in whole steps"
[[ $(magick "$test_tmp/big.png" -format '%[fx:p{500,10}.r>0.8]' info:)$(magick "$picture" -format '%[fx:p{480,10}.r>0.8]' info:) == 11 ]] || fail "the picture keeps its colors"
pass "root writes the grid as a PNG of its own"

before=$(sha256sum <"$picture")
for bad in "$(printf 'short')" "$(tail -c +5 "$test_tmp/grid" | head -c 100 | base64)"; do
  ! as_root <<<"$bad" 2>/dev/null || fail "a grid that is off is refused"
done
! { cat "$test_tmp/grid"; printf 'x'; } | as_root 2>/dev/null || fail "a grid with more after it is refused"
[[ $(sha256sum <"$picture") == "$before" ]] || fail "a refused grid leaves the picture there is"
pass "a grid that is off is refused"

as_root </dev/null
[[ ! -e $picture ]] || fail "an empty grid takes the picture away"
pass "an empty grid takes the picture away"

as_root unlock <"$test_tmp/grid"
[[ $(magick identify -format '%wx%h' "$test_tmp/login/unlock-picture.png") == 320x160 ]] || fail "the unlock picture keeps its size"
cmp -s "$test_tmp/grid" "$test_tmp/login/unlock-picture" || fail "the boot splash gets the checked grid"
pass "the unlock picture is kept as a PNG and as the grid the boot splash reads"
as_root unlock </dev/null
[[ ! -e $test_tmp/login/unlock-picture.png && ! -e $test_tmp/login/unlock-picture ]] || fail "an empty grid takes both copies away"
pass "an empty grid takes both copies of the unlock picture away"
