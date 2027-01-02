#!/bin/bash
# omarchy:exclusive
# Adds an output to the test compositor, which would disturb other tests.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command magick
require_quickshell "border grid test"

output="BORDER-GRID"
qml_fixture_scratch
trap 'qml_fixture_cleanup; hyprctl output remove "$output" >/dev/null 2>&1 || true' EXIT
hyprctl output create headless "$output" >/dev/null
export GRAB="$QML_FIXTURE_TMP/grab.png" BORDER_GRID_OUTPUT="$output"

at_scale() {
  hyprctl -j monitors | jq -e --arg output "$output" --argjson scale "$1" \
    'any(.[]; .name == $output and ((.scale - $scale) | fabs) < 0.01)' >/dev/null
}

# The red of each pixel across the middle of a side, outermost first.
side() {
  local geometry="$1"
  magick "$GRAB" -alpha off -crop "$geometry" +repage -depth 8 txt:- |
    sed -n 's/^[0-9]*,[0-9]*: (\([0-9]*\),.*/\1/p' | sed -e '/^0$/d' | paste -sd,
}

# Common screens, each at a scale that leaves it a whole number of logical
# pixels, as Hyprland requires.
for screen in "1920x1080 1.25" "3840x2160 1.5" "2256x1504 1.175" "2560x1440 1.333333" "2160x3840 1.666667" "3840x2160 1.875"; do
  read -r mode scale <<<"$screen"
  hyprctl eval "hl.monitor({ output = \"$output\", mode = \"$mode@60\", position = \"auto\", scale = $scale })" >/dev/null
  for _ in {1..40}; do
    at_scale "$scale" && break
    sleep 0.05
  done
  at_scale "$scale" || fail "the output reaches ${scale}x" "$(hyprctl -j monitors | jq -c --arg output "$output" '.[] | select(.name == $output) | {width, height, scale}')"
  export BORDER_GRID_SCALE="$scale"

  run_qml_fixture border-grid "bordered rows draw at ${scale}x" Ui Commons

  # One logical pixel, rounded to whole physical ones.
  line=255
  if [[ $(jq '.scale >= 1.5' "$QML_FIXTURE_TMP/result.json") == "true" ]]; then
    line=255,255
  fi

  while read -r row x y width height; do
    left=$(side "8x1+$((x - 4))+$((y + height / 2))")
    right=$(side "8x1+$((x + width - 4))+$((y + height / 2))")
    top=$(side "1x8+$((x + width / 2))+$((y - 4))")
    bottom=$(side "1x8+$((x + width / 2))+$((y + height - 4))")
    [[ $left == "$line" && $right == "$line" && $top == "$line" && $bottom == "$line" ]] ||
      fail "a border is as thick on every side at ${scale}x" "row $row: left $left, right $right, top $top, bottom $bottom, expected $line"
  done < <(jq -r '.rows | to_entries[] | [.key, (.value[] | round)] | @tsv' "$QML_FIXTURE_TMP/result.json")
  pass "a border is as thick on every side at ${scale}x"

  while read -r x y; do
    drawn=$(side "1x8+$x+$((y - 4))")
    [[ $drawn == 255 ]] || fail "a line is one pixel thick wherever it lands at ${scale}x" "at $y: $drawn, expected 255"
  done < <(jq -r '.lines[] | map(round) | @tsv' "$QML_FIXTURE_TMP/result.json")
  pass "a line is one pixel thick wherever it lands at ${scale}x"

  # Green is the fill: none under the border, and all of it right after, give
  # or take the rounding of a path's edge.
  read -r x y width height < <(jq -r '.rounded | map(round) | @tsv' "$QML_FIXTURE_TMP/result.json")
  fill=$(magick "$GRAB" -alpha off -crop "6x1+$x+$((y + height / 2))" +repage -depth 8 txt:- |
    sed -n 's/^[0-9]*,[0-9]*: ([0-9]*,\([0-9]*\),.*/\1/p' |
    awk '{ print $1 >= 250 ? 255 : $1 <= 5 ? 0 : $1 }' | paste -sd,)
  expected=0,255,255,255,255,255
  [[ $line == 255,255 ]] && expected=0,0,255,255,255,255
  [[ $fill == "$expected" ]] || fail "a fill meets its translucent border at ${scale}x" "$fill, expected $expected"
  pass "a fill meets its translucent border at ${scale}x"

  # The next fixture run links these again.
  rm -rf "${QML_FIXTURE_TMP:?}/border-grid"
done
