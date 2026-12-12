#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const Model = {}
vm.runInNewContext(fs.readFileSync(root + '/shell/plugins/panels/elsewhen/Model.js', 'utf8').replace(/^\.pragma.*$/mg, ''), Model)
const relative = Model.relativeOffsetLabel

// From Kathmandu (UTC+5:45), every other zone is a quarter hour off the hour.
assertEqual(relative(0, 345), '-5:45h', 'a quarter-hour gap reads as hours and minutes, not -5.7h')
assertEqual(relative(540, 345), '+3:15h', 'a zone ahead keeps its minutes')
assertEqual(relative(540, 0), '+9h', 'a whole-hour gap has no minutes')
const persian = { t: (key, english) => key === 'elsewhen.hoursShort' ? '%1 ساعت' : english, fmt: (value) => '۰۱۲۳۴۵۶۷۸۹'[value] }
assertEqual(relative(0, 345, persian), '-۵:۴۵ ساعت', "the label keeps the language's unit and digits")
JS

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
center=$(magick "$shot" -gravity center -crop 1x1+0+0 +repage -format '%[hex:u.p{0,0}]' info:)
[[ ${center:0:6} == "FF0000" ]] || fail "a late picture is drawn through its round mask" "center pixel is $center"
corner=$(magick "$shot" -format '%[hex:u.p{0,0}]' info:)
[[ ${corner:0:6} != "FF0000" ]] || fail "the picture is cut to a disc" "corner pixel is $corner"
pass "a late picture is drawn through its round mask"
