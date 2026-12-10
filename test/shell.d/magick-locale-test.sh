#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command magick

if ! tr_locale=$(locale -a 2>/dev/null | grep -iE '^tr_TR\.utf-?8$' | head -1) || [[ -z $tr_locale ]]; then
  skip "ImageMagick coder queries work under Turkish locale (no Turkish locale installed)"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# Transparent white logo: if magick's info: coder fails under tr_TR.UTF-8,
# alpha_range is empty, use_alpha falls back to false, and a literal ./info:
# file is written in the working directory.
LC_ALL=C magick -size 16x16 xc:none -fill white -draw "rectangle 4,4 11,11" "$test_tmp/logo.png"

LC_ALL=C.UTF-8 "$ROOT/bin/omarchy-transcode-ascii" "$test_tmp/logo.png" "$test_tmp/out-c.txt" --width 8 --height 4 >/dev/null
(
  cd "$test_tmp"
  LC_ALL=$tr_locale "$ROOT/bin/omarchy-transcode-ascii" "$test_tmp/logo.png" "$test_tmp/out.txt" --width 8 --height 4 >/dev/null
)
[[ ! -e $test_tmp/info: && -s $test_tmp/out.txt ]] && cmp -s "$test_tmp/out-c.txt" "$test_tmp/out.txt" ||
  fail "omarchy-transcode-ascii reads alpha via info: without creating ./info: under Turkish locale" "$(ls -la "$test_tmp")"
pass "omarchy-transcode-ascii reads alpha via info: under Turkish locale"

mkdir -p "$test_tmp/theme/backgrounds"
cp "$ROOT/themes/tokyo-night/colors.toml" "$test_tmp/theme/colors.toml"
LC_ALL=C magick -size 1920x1080 gradient:#101020-#304060 "$test_tmp/theme/backgrounds/wall.png"

look_out=$(
  cd "$test_tmp"
  LC_ALL=$tr_locale "$ROOT/bin/omarchy-agent-look-theme" "$test_tmp/theme" 2>&1 || true
)
shot=$(sed -n 's/^screenshot: //p' <<<"$look_out")
[[ -n $shot ]] && rm -f "$shot"
[[ ! -e $test_tmp/info: && $look_out != *"can't be read as an image"* ]] ||
  fail "omarchy-agent-look-theme reads wallpaper stats via info: under Turkish locale" "$look_out"
pass "omarchy-agent-look-theme reads wallpaper stats via info: under Turkish locale"
