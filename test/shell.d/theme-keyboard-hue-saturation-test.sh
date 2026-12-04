#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
require_command awk

hue_saturation() {
  "$ROOT/bin/omarchy-theme-keyboard-hue-saturation" "$1"
}

# Values match Python's colorsys.rgb_to_hsv scaled and truncated to 0-255.
[[ $(hue_saturation "#ff0000") == "0 255" ]] || fail "red is hue 0, full saturation"
[[ $(hue_saturation 0000ff) == "170 255" ]] || fail "blue is hue 170 with or without a leading #"
[[ $(hue_saturation "#7aa2f7") == "156 129" ]] || fail "a theme accent truncates like colorsys"
[[ $(hue_saturation "#888888") == "0 0" ]] || fail "grey has no hue or saturation"
! hue_saturation "#zzzzzz" >/dev/null || fail "invalid colors are rejected"
pass "theme keyboard colors convert to QMK hue and saturation"
