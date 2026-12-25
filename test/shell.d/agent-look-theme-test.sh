#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command magick
require_command python3
require_command fc-match

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

unset OMARCHY_LOOK_THEME_TIMEOUT
theme="$test_tmp/look"
mkdir -p "$theme/backgrounds" "$test_tmp/bin"
cp "$ROOT/themes/kanagawa/colors.toml" "$theme/colors.toml"
magick -size 1920x1080 gradient:'#101020-#3a3a5a' "$theme/backgrounds/1-healthy.png"

look=("$ROOT/bin/omarchy-agent-look-theme" "$theme" --out "$test_tmp/preview.png")
output=$("${look[@]}" 2>&1) || fail "a healthy theme exits 0" "$output"
[[ $output == *"problems: none"* ]] || fail "a healthy theme reports no problems" "$output"
pass "a healthy theme reports problems: none"

magick -size 1920x1080 gradient:'#101020-#3a3a5a' "$theme/backgrounds/2-slow.webp"
magick -size 800x600 gradient:'#101020-#3a3a5a' "$theme/backgrounds/3-small.png"
printf 'not an image' >"$theme/backgrounds/4-corrupt.jpg"

# Keep the other measurements fast even on a loaded runner. The preview and
# corrupt file still go through ImageMagick.
real_magick=$(command -v magick)
export real_magick
export MAGICK_CALL_LOG="$test_tmp/magick-calls.log"
cat >"$test_tmp/bin/magick" <<'STUB'
#!/bin/bash
[[ -n ${MAGICK_CALL_LOG:-} ]] && printf '%s\n' "$*" >>"$MAGICK_CALL_LOG"
if [[ $* == *"-sample 480x"* ]]; then
  case $1 in
    *1-healthy.png*) echo "1920 1080 0.2 0.3"; exit 0 ;;
    *2-slow.webp*) sleep 3 ;;
    *3-small.png*) echo "800 600 0.2 0.3"; exit 0 ;;
  esac
fi
exec "$real_magick" "$@"
STUB
chmod +x "$test_tmp/bin/magick"

for limit in 1 nan; do
  : >"$MAGICK_CALL_LOG"
  status=0
  output=$(PATH="$test_tmp/bin:$PATH" OMARCHY_LOOK_THEME_TIMEOUT="$limit" "${look[@]}" 2>&1) || status=$?
  (( status == 1 )) || fail "a theme with problems exits 1" "$output"
  [[ $output != *"backgrounds/1-healthy.png "* ]] || fail "the healthy wallpaper is still measured" "$output"
  [[ $output != *"2-slow.webp can't be read as an image"* ]] || fail "the slow wallpaper is readable" "$output"
  [[ $output == *"backgrounds/3-small.png is 800x600, under 1920x1080"* ]] || fail "original dimensions survive sampling" "$output"
  [[ $output == *"backgrounds/4-corrupt.jpg can't be read as an image"* ]] || fail "the corrupt wallpaper is unreadable" "$output"
  # Output alone cannot prove a measurement ran, so the stub's call log does:
  # every wallpaper must have seen a 480px measurement this pass.
  for wallpaper in 1-healthy.png 2-slow.webp 3-small.png; do
    grep -F "$wallpaper" "$MAGICK_CALL_LOG" | grep -qF -- "-sample 480x" ||
      fail "the 480px measurement ran for $wallpaper" "$(cat "$MAGICK_CALL_LOG")"
  done

  if [[ $limit == "1" ]]; then
    [[ $output == *"backgrounds/2-slow.webp took over 1s to measure; it may still be a valid image"* ]] || fail "the timeout is reported" "$output"
    pass "a slow wallpaper is reported as slow, not unreadable"
  else
    [[ $output != *"took over"* ]] || fail "an unusable override does not shrink the limit" "$output"
    pass "an unusable override keeps the default limit"
  fi
done
