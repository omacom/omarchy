#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "Elsewhen avatar test"
require_command magick

qml_fixture_scratch
shot="$QML_FIXTURE_TMP/drawn.png"
magick -size 96x96 xc:'#ff0000' "$QML_FIXTURE_TMP/face.png"

AVATAR_QML="file://$ROOT/shell/plugins/panels/elsewhen/Avatar.qml" \
AVATAR_IMAGE="$QML_FIXTURE_TMP/face.png" \
AVATAR_SHOT="$shot" \
  run_qml_fixture elsewhen-avatar "an Elsewhen avatar loads its picture after its first frame" Ui Commons

# Qt logs nothing when the mask is empty, so only the pixels tell.
center=$(LC_ALL=C magick "$shot" -gravity center -crop 1x1+0+0 +repage -format '%[hex:u.p{0,0}]' info:fd:1)
[[ ${center:0:6} == "FF0000" ]] || fail "a late picture is drawn through its round mask" "center pixel is $center"
corner=$(LC_ALL=C magick "$shot" -format '%[hex:u.p{0,0}]' info:fd:1)
[[ ${corner:0:6} != "FF0000" ]] || fail "the picture is cut to a disc" "corner pixel is $corner"
pass "a late picture is drawn through its round mask"
