#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export OMARCHY_PATH="$ROOT"

run_node_test <<'JS'
const bar = requireFromRoot('shell/plugins/bar/BarModel.js')

// CSS-style margin parsing: N, "Y X", "T X B", "T R B L".
assertDeepEqual(bar.parseMarginSpec(undefined), { top: 0, right: 0, bottom: 0, left: 0 }, 'unset margin defaults to zeros')
assertDeepEqual(bar.parseMarginSpec(''), { top: 0, right: 0, bottom: 0, left: 0 }, 'empty margin defaults to zeros')
assertDeepEqual(bar.parseMarginSpec('10'), { top: 10, right: 10, bottom: 10, left: 10 }, 'scalar margin applies to all four sides')
assertDeepEqual(bar.parseMarginSpec('10 14'), { top: 10, right: 14, bottom: 10, left: 14 }, 'two-value margin sets Y X')
assertDeepEqual(bar.parseMarginSpec('10 14 4'), { top: 10, right: 14, bottom: 4, left: 14 }, 'three-value margin sets T X B')
assertDeepEqual(bar.parseMarginSpec('10 14 0 14'), { top: 10, right: 14, bottom: 0, left: 14 }, 'four-value margin sets T R B L')
assertDeepEqual(bar.parseMarginSpec('-5 300 4.6 abc'), { top: 0, right: 128, bottom: 5, left: 128 }, 'margin clamps negatives and oversized values')

// Optional px helper distinguishes unset from explicit 0.
assertEqual(bar.parseOptionalPx('', 64), null, 'empty optional px returns null')
assertEqual(bar.parseOptionalPx(undefined, 64), null, 'undefined optional px returns null')
assertEqual(bar.parseOptionalPx('0', 64), 0, 'explicit zero optional px returns 0')
assertEqual(bar.parseOptionalPx('14', 64), 14, 'positive optional px parses')
assertEqual(bar.parseOptionalPx('999', 999), 999, 'optional px allows 999 pill radius')
assertEqual(bar.parseOptionalPx('500', 64), 64, 'optional px clamps to max')

// Full pill clamping.
assertEqual(bar.clampedRadius(0, 100, 36), 0, 'zero radius stays zero')
assertEqual(bar.clampedRadius(12, 100, 36), 12, 'small radius stays intact')
assertEqual(bar.clampedRadius(999, 100, 36), 18, '999 radius clamps to half height on horizontal bar')
assertEqual(bar.clampedRadius(999, 28, 800), 14, '999 radius clamps to half width on vertical bar')
assertEqual(bar.clampedRadius(12, 0, 36), 0, 'zero width clamps radius to 0')

// Combined outer shadow envelope across bar and group chrome.
assertDeepEqual(bar.combineOuterShadow([null, { enabled: false, top: 20, right: 20, bottom: 20, left: 20 }]),
  { enabled: false, top: 0, right: 0, bottom: 0, left: 0 }, 'disabled shadows contribute no envelope')
assertDeepEqual(bar.combineOuterShadow([{ enabled: true, top: 0, right: 0, bottom: 0, left: 0 }]),
  { enabled: false, top: 0, right: 0, bottom: 0, left: 0 }, 'inset-only shadow contributes no outer envelope')
assertDeepEqual(bar.combineOuterShadow([
  { enabled: true, top: 10, right: 20, bottom: 12, left: 15 },
  { enabled: true, top: 16, right: 8, bottom: 24, left: 4 }
]), { enabled: true, top: 16, right: 20, bottom: 24, left: 15 }, 'multiple outer shadows merge by per-side max')

// Surface geometry across all four edges.
assertDeepEqual(bar.surfaceGeometry('top', 26, { top: 0, right: 0, bottom: 0, left: 0 }, null), {
  stripThickness: 26,
  exclusiveZone: 26,
  windowThickness: 26,
  marginTop: 0,
  marginRight: 0,
  marginBottom: 0,
  marginLeft: 0,
  hasPadding: false
}, 'default edge-to-edge top bar keeps exact legacy geometry')

const recessedShadow = { enabled: true, top: 25, right: 30, bottom: 32, left: 25 }
const topFloating = bar.surfaceGeometry('top', 36, bar.parseMarginSpec('10 14 0 14'), recessedShadow)
assertEqual(topFloating.exclusiveZone, 46, 'top floating bar exclusive zone equals top margin + strip + bottom margin')
assertEqual(topFloating.windowThickness, 78, 'top floating bar window thickness reserves bottom outer shadow without clipping')
assertEqual(topFloating.hasPadding, true, 'top floating bar enables strip input masking')

const topLargeBottomMargin = bar.surfaceGeometry('top', 36, bar.parseMarginSpec('10 14 40 14'), recessedShadow)
assertEqual(topLargeBottomMargin.windowThickness, 86, 'larger bottom margin wins over smaller shadow extent')

const bottomFloating = bar.surfaceGeometry('bottom', 36, bar.parseMarginSpec('0 14 10 14'), recessedShadow)
assertEqual(bottomFloating.exclusiveZone, 46, 'bottom floating bar exclusive zone clears strip and margins')
assertEqual(bottomFloating.windowThickness, 71, 'bottom floating bar reserves top outer shadow extent')

const leftFloating = bar.surfaceGeometry('left', 36, bar.parseMarginSpec('14 0 14 10'), recessedShadow)
assertEqual(leftFloating.exclusiveZone, 46, 'left floating bar exclusive zone clears strip and horizontal margins')
assertEqual(leftFloating.windowThickness, 76, 'left floating bar reserves right outer shadow extent')

const rightFloating = bar.surfaceGeometry('right', 36, bar.parseMarginSpec('14 10 14 0'), recessedShadow)
assertEqual(rightFloating.exclusiveZone, 46, 'right floating bar exclusive zone clears strip and horizontal margins')
assertEqual(rightFloating.windowThickness, 71, 'right floating bar reserves left outer shadow extent')

const solidDropShadow = bar.surfaceGeometry('top', 26, { top: 0, right: 0, bottom: 0, left: 0 }, { enabled: true, top: 0, right: 0, bottom: 17, left: 0 })
assertEqual(solidDropShadow.exclusiveZone, 26, 'edge-to-edge drop shadow does not inflate exclusive zone')
assertEqual(solidDropShadow.windowThickness, 43, 'edge-to-edge drop shadow extends window to avoid clipping')
assertEqual(solidDropShadow.hasPadding, true, 'edge-to-edge drop shadow enables strip input masking')

// Painted strip screen rectangle on all four edges.
assertDeepEqual(bar.stripScreenRect('top', 1920, 1080, 36, bar.parseMarginSpec('10 14 0 14')),
  { x: 14, y: 10, width: 1892, height: 36 }, 'top floating strip rect is inset by top/left/right margins')
assertDeepEqual(bar.stripScreenRect('bottom', 1920, 1080, 36, bar.parseMarginSpec('0 14 10 14')),
  { x: 14, y: 1034, width: 1892, height: 36 }, 'bottom floating strip rect sits above bottom margin')
assertDeepEqual(bar.stripScreenRect('left', 1920, 1080, 36, bar.parseMarginSpec('14 0 14 10')),
  { x: 10, y: 14, width: 36, height: 1052 }, 'left floating strip rect is inset by left/top/bottom margins')
assertDeepEqual(bar.stripScreenRect('right', 1920, 1080, 36, bar.parseMarginSpec('14 10 14 0')),
  { x: 1874, y: 14, width: 36, height: 1052 }, 'right floating strip rect sits left of right margin')
JS

require_quickshell "bar supertheme test"

qml_fixture_scratch
printf '#!/bin/bash\nexit 0\n' >"$QML_FIXTURE_TMP/bin/omarchy-bar"
chmod +x "$QML_FIXTURE_TMP/bin/omarchy-bar"

run_qml_fixture bar-supertheme "floating pill bar, shadows, widget groups, and BarChip tokens work cleanly" Ui Commons
