#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command magick

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

export LOCPATH="$test_tmp"
localedef -i tr_TR -f UTF-8 "$LOCPATH/tr_TR.utf8"

# A broken info: lookup writes a file and leaves the alpha query empty.
LC_ALL=C magick -size 16x16 xc:none -fill white -draw "rectangle 4,4 11,11" "$test_tmp/logo.png"

LC_ALL=C.UTF-8 "$ROOT/bin/omarchy-transcode-ascii" "$test_tmp/logo.png" "$test_tmp/out-c.txt" --width 8 --height 4 >/dev/null
printf 'leftover from a prior run\n' >"$test_tmp/leftover"
cp "$test_tmp/leftover" "$test_tmp/info:"
(
  cd "$test_tmp"
  LC_ALL=tr_TR.UTF-8 "$ROOT/bin/omarchy-transcode-ascii" "$test_tmp/logo.png" "$test_tmp/out.txt" --width 8 --height 4 >/dev/null
)
cmp -s "$test_tmp/leftover" "$test_tmp/info:" && cmp -s "$test_tmp/out-c.txt" "$test_tmp/out.txt" ||
  fail "omarchy-transcode-ascii reads alpha under Turkish locale with a leftover info: file" "$(ls -la "$test_tmp")"
pass "omarchy-transcode-ascii reads alpha via info: under Turkish locale"

mkdir -p "$test_tmp/theme/backgrounds"
cp "$ROOT/themes/tokyo-night/colors.toml" "$test_tmp/theme/colors.toml"
LC_ALL=C magick -size 160x100 gradient:#101020-#304060 "$test_tmp/theme/backgrounds/wall.png"

status=0
look_out=$(
  cd "$test_tmp"
  LC_ALL=tr_TR.UTF-8 "$ROOT/bin/omarchy-agent-look-theme" "$test_tmp/theme" --out "$test_tmp/preview.png" 2>&1
) || status=$?
(( status == 1 )) && [[ -s $test_tmp/preview.png && $look_out == *"backgrounds/wall.png is 160x100, under 1920x1080"* ]] &&
  cmp -s "$test_tmp/leftover" "$test_tmp/info:" ||
  fail "omarchy-agent-look-theme reads wallpaper stats via info: under Turkish locale" "$look_out"
pass "omarchy-agent-look-theme reads wallpaper stats via info: under Turkish locale"
