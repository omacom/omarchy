#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command magick
require_command python3
require_command fc-match

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

real_magick=$(command -v magick)

# A magick that takes forever on one wallpaper, the way a 4K WebP does on an
# aarch64 machine, answers the 480px measurement calls for the other wallpapers
# instantly so a loaded test run cannot make a healthy wallpaper miss a 1 s
# limit, and hands everything else -- corrupt files, the preview render -- to
# the real magick.
mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/magick" <<STUB
#!/bin/bash
for arg in "\$@"; do
  [[ \$arg == *2-slow.webp* ]] && sleep 3
done
if [[ \$* == *'-sample 480x'* ]]; then
  case \$* in
    *1-healthy.png*) printf '1920 1080 0.200000 0.300000\n'; exit 0 ;;
    *3-small.png*) printf '800 600 0.200000 0.300000\n'; exit 0 ;;
  esac
fi
exec "$real_magick" "\$@"
STUB
chmod +x "$test_tmp/bin/magick"

themes="$test_tmp/themes"
theme="$themes/look"
mkdir -p "$theme/backgrounds"
cp "$ROOT/themes/kanagawa/colors.toml" "$theme/colors.toml"
magick -size 1920x1080 gradient:'#101020-#3a3a5a' "$theme/backgrounds/1-healthy.png"
magick -size 1920x1080 gradient:'#101020-#3a3a5a' "$theme/backgrounds/2-slow.webp"
magick -size 800x600 gradient:'#101020-#3a3a5a' "$theme/backgrounds/3-small.png"
printf 'not an image' >"$theme/backgrounds/4-corrupt.jpg"

run_look() {
  PATH="$test_tmp/bin:$PATH" "$ROOT/bin/omarchy-agent-look-theme" "$@"
}

# A wallpaper slower than the limit is reported as slow, not unreadable, and
# the theme's other wallpapers are still measured.
status=0
output=$(OMARCHY_LOOK_THEME_TIMEOUT=1 run_look "$theme" --out "$test_tmp/preview.png" 2>&1) || status=$?
if (( status != 1 )); then
  fail "a slow wallpaper makes look theme exit 1" "$output"
fi
if ! grep -Fq "backgrounds/2-slow.webp took over 1s to measure; it may still be a valid image" <<<"$output"; then
  fail "a slow wallpaper is reported as slow" "$output"
fi
if grep -Fq "2-slow.webp can't be read as an image" <<<"$output"; then
  fail "a slow wallpaper is not called unreadable" "$output"
fi
if grep -Fq "1-healthy.png can't be read" <<<"$output"; then
  fail "the healthy wallpaper is still measured" "$output"
fi
if ! grep -Fq "backgrounds/3-small.png is 800x600, under 1920x1080" <<<"$output"; then
  fail "original dimensions are reported despite the 480px sample" "$output"
fi
if ! grep -Fq "backgrounds/4-corrupt.jpg can't be read as an image" <<<"$output"; then
  fail "a corrupt wallpaper is still called unreadable" "$output"
fi
pass "a slow wallpaper is reported as slow, not unreadable"

# An override the limit cannot use -- unparsable, non-finite, over 30, zero --
# keeps the default, so the slow wallpaper is measured instead of abandoned or
# called unreadable.
status=0
output=$(OMARCHY_LOOK_THEME_TIMEOUT=nan run_look "$theme" --out "$test_tmp/nan.png" 2>&1) || status=$?
if (( status != 1 )); then
  fail "an unusable override keeps the default limit" "$output"
fi
if grep -Fq "took over" <<<"$output"; then
  fail "an unusable override does not shrink the limit" "$output"
fi
if grep -Fq "2-slow.webp can't be read as an image" <<<"$output"; then
  fail "the default limit measures the slow wallpaper instead of calling it unreadable" "$output"
fi
if ! grep -Fq "backgrounds/3-small.png is 800x600, under 1920x1080" <<<"$output"; then
  fail "the default limit still reports the small wallpaper's dimensions" "$output"
fi
if ! grep -Fq "backgrounds/4-corrupt.jpg can't be read as an image" <<<"$output"; then
  fail "the default limit still flags the corrupt wallpaper" "$output"
fi
pass "an unusable override keeps the default limit"

# A theme whose wallpapers all measure stays problem-free, measured by the real
# magick at the default limit.
healthy="$test_tmp/healthy"
mkdir -p "$healthy/backgrounds"
cp "$ROOT/themes/kanagawa/colors.toml" "$healthy/colors.toml"
magick -size 1920x1080 gradient:'#101020-#3a3a5a' "$healthy/backgrounds/1-healthy.png"
status=0
output=$("$ROOT/bin/omarchy-agent-look-theme" "$healthy" --out "$test_tmp/healthy.png" 2>&1) || status=$?
if (( status != 0 )); then
  fail "a healthy theme exits 0" "$output"
fi
if ! grep -Fq "problems: none" <<<"$output"; then
  fail "a healthy theme reports no problems" "$output"
fi
pass "a healthy theme reports problems: none"
