#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test "tray model helpers" <<'JS'
const tray = requireFromRoot('shell/plugins/bar/widgets/TrayModel.js')

assert(tray.itemNamed({ id: 'dropbox-client' }, 'dropbox'), 'tray matches item ids')
assert(tray.itemNamed({ title: 'Dropbox' }, 'dropbox'), 'tray matches item titles')
assert(tray.itemNamed({ tooltipTitle: 'LocalSend' }, 'localsend'), 'tray matches item tooltips')
assert(!tray.itemNamed({ id: 'nextcloud' }, 'dropbox'), 'tray ignores items named for something else')

const layout = {
  left: [{ id: 'omarchy.menu' }],
  center: [],
  right: [{ id: 'omarchy.dropbox' }, { id: 'omarchy.tray' }]
}

assert(tray.layoutHasWidget(layout, 'omarchy.dropbox'), 'tray finds dedicated dropbox widget in layout')
assert(tray.ownedByOmarchy({ id: 'dropbox' }, layout), 'tray suppresses dropbox when dedicated widget is in bar')
assert(!tray.ownedByOmarchy({ id: 'dropbox' }, { left: [], center: [], right: [] }), 'tray keeps dropbox when dedicated widget is absent')
assert(tray.ownedByOmarchy({ id: 'qlBCprNUqU', title: 'localsend' }, { left: [], center: [], right: [] }), 'tray suppresses localsend regardless of layout')
assert(!tray.ownedByOmarchy({ id: 'nextcloud' }, layout), 'tray keeps unrelated tray items')
assert(tray.ownedByOmarchy({ id: 'superwhisper' }, { left: [], center: [], right: [{ id: 'superwhisper.panel' }] }), 'tray suppresses superwhisper when its panel widget is in bar')
assert(!tray.ownedByOmarchy({ id: 'superwhisper' }, { left: [], center: [], right: [] }), 'tray keeps superwhisper when its panel widget is absent')
assert(tray.ownedByOmarchy({ id: 'dropbox' }, { left: [], center: [], right: [{ id: 'omarchy.tray' }], tray: [{ id: 'omarchy.dropbox' }] }), 'tray suppresses dropbox when its widget is in the tray section')

// Wine needs a double-click's second activate to see a double-click; a native
// app that toggles its window on each activate would close again.
assert(tray.activatesOnDoubleClick({ id: 'wine-0x200d4-0' }), 'a double-click activates a Wine item again')
assert(!tray.activatesOnDoubleClick({ id: 'qbittorrent' }), 'a double-click activates a native item once')
assert(!tray.activatesOnDoubleClick({ id: 'wine-0x200d4-0', onlyMenu: true }), 'a double-click on a menu-only Wine item activates nothing more')

// The bar outlines as much of the tray section as the sliding drawer shows,
// never past the drawer.
assertDeepEqual(tray.shownSpan(0, 100, 20, 30), { start: 20, length: 30 }, 'a section inside the open drawer shows whole')
assertDeepEqual(tray.shownSpan(0, 40, 20, 30), { start: 20, length: 20 }, 'a section past the drawer\'s far edge is cut there')
assertDeepEqual(tray.shownSpan(10, 100, 0, 30), { start: 10, length: 20 }, 'a section sliding in from behind the drawer\'s near edge is cut there')
assertEqual(tray.shownSpan(0, 10, 50, 30), null, 'a section still outside the drawer shows nothing')
assertDeepEqual(tray.shownSpan(0, 50, 50.5, 0), { start: 50, length: 0 }, 'an empty section shows on the drawer\'s edge once within a pixel of it')
assertEqual(tray.shownSpan(0, 50, 52, 0), null, 'an empty section further out shows nothing')

// Pixel classification for non-"-symbolic" tray icons: flat monochrome glyphs
// are tinted to stay legible on light themes and light transparent bars, while
// colored logos, icons with colored badges, two-tone stickers, and empty
// buffers are left untouched.
function makePixels(width, height, fill) {
  const buf = new Uint8ClampedArray(width * height * 4)
  for (let y = 0; y < height; y++) {
    for (let x = 0; x < width; x++) {
      const [r, g, b, a] = fill(x, y)
      const off = (y * width + x) * 4
      buf[off] = r
      buf[off + 1] = g
      buf[off + 2] = b
      buf[off + 3] = a
    }
  }
  return buf
}

// Solid white glyph on transparent canvas (typical Electron/Chromium IconPixmap or white SVG)
const whiteIcon = makePixels(24, 24, (x, y) =>
  x >= 4 && x < 20 && y >= 4 && y < 20 ? [255, 255, 255, 255] : [0, 0, 0, 0]
)
assertEqual(tray.isMonochromePixels(whiteIcon), true, 'solid white glyph is detected as monochrome')

// Solid black / dark-gray glyph
const blackIcon = makePixels(24, 24, (x, y) =>
  x >= 6 && x < 18 && y >= 6 && y < 18 ? [24, 24, 24, 255] : [0, 0, 0, 0]
)
assertEqual(tray.isMonochromePixels(blackIcon), true, 'solid dark glyph is detected as monochrome')

// Antialiased white glyph with soft alpha edges
const antialiasedWhite = makePixels(24, 24, (x, y) => {
  if (x >= 6 && x < 18 && y >= 6 && y < 18) return [255, 255, 255, 255]
  if (x >= 5 && x < 19 && y >= 5 && y < 19) return [250, 250, 250, 140]
  if (x >= 4 && x < 20 && y >= 4 && y < 20) return [245, 245, 245, 80]
  return [0, 0, 0, 0]
})
assertEqual(tray.isMonochromePixels(antialiasedWhite), true, 'antialiased white glyph with soft alpha edges is detected as monochrome')

// Uniformly translucent gray glyph (no pixels with alpha >= 220; falls back to alpha >= 128)
const translucentGray = makePixels(24, 24, (x, y) =>
  x >= 5 && x < 19 && y >= 5 && y < 19 ? [200, 200, 200, 160] : [0, 0, 0, 0]
)
assertEqual(tray.isMonochromePixels(translucentGray), true, 'translucent flat gray glyph falls back to alpha >= 128 and is detected as monochrome')

// Subtle neutral gray shading within 0.25 luminance spread
const subtleGray = makePixels(24, 24, (x, y) => {
  if (x >= 6 && x < 18 && y >= 6 && y < 12) return [255, 255, 255, 255]
  if (x >= 6 && x < 18 && y >= 12 && y < 18) return [210, 210, 210, 255]
  return [0, 0, 0, 0]
})
assertEqual(tray.isMonochromePixels(subtleGray), true, 'neutral glyph with mild shading is detected as monochrome')

// Very faint alpha (< 64) stray color does not disqualify a solid white glyph
const faintNoise = makePixels(24, 24, (x, y) => {
  if (x >= 6 && x < 18 && y >= 6 && y < 18) return [255, 255, 255, 255]
  if (x === 0 && y === 0) return [255, 0, 0, 32]
  return [0, 0, 0, 0]
})
assertEqual(tray.isMonochromePixels(faintNoise), true, 'sub-threshold alpha fringe does not disqualify a monochrome glyph')

// White glyph with a tiny ~2% red notification dot (10 of 576 pixels)
const whiteWithRedDot = makePixels(24, 24, (x, y) => {
  if (x >= 18 && x < 21 && y >= 3 && y < 6) return [235, 48, 48, 255]
  if (x >= 4 && x < 20 && y >= 4 && y < 20) return [255, 255, 255, 255]
  return [0, 0, 0, 0]
})
assertEqual(tray.isMonochromePixels(whiteWithRedDot), false, 'white glyph with a small red notification dot is kept untinted')

// White glyph with a semi-transparent colored badge pixel (alpha >= 64)
const whiteWithOrangeBadge = makePixels(24, 24, (x, y) => {
  if (x === 19 && y === 4) return [255, 140, 0, 96]
  if (x >= 4 && x < 20 && y >= 4 && y < 20) return [255, 255, 255, 255]
  return [0, 0, 0, 0]
})
assertEqual(tray.isMonochromePixels(whiteWithOrangeBadge), false, 'white glyph with a translucent colored badge is kept untinted')

// Full-color logo
const colorLogo = makePixels(24, 24, (x, y) => {
  if (x < 12 && y < 12) return [234, 67, 53, 255]
  if (x >= 12 && y < 12) return [52, 168, 83, 255]
  if (x < 12 && y >= 12) return [251, 188, 5, 255]
  return [66, 133, 244, 255]
})
assertEqual(tray.isMonochromePixels(colorLogo), false, 'full-color logo is kept untinted')

// Two-tone black-and-white sticker (white square containing a black symbol)
const twoToneSticker = makePixels(24, 24, (x, y) => {
  if (x >= 8 && x < 16 && y >= 8 && y < 16) return [12, 12, 12, 255]
  if (x >= 2 && x < 22 && y >= 2 && y < 22) return [255, 255, 255, 255]
  return [0, 0, 0, 0]
})
assertEqual(tray.isMonochromePixels(twoToneSticker), false, 'two-tone black-and-white sticker is kept untinted')

// Fully transparent, faint-only, and invalid buffers
const emptyBuffer = makePixels(24, 24, () => [0, 0, 0, 0])
const faintOnly = makePixels(24, 24, () => [255, 255, 255, 80])
assertEqual(tray.isMonochromePixels(emptyBuffer), false, 'fully transparent buffer returns false')
assertEqual(tray.isMonochromePixels(faintOnly), false, 'buffer without opaque pixels returns false')
assertEqual(tray.isMonochromePixels(null), false, 'null buffer returns false')
assertEqual(tray.isMonochromePixels([]), false, 'empty array returns false')
assertEqual(tray.iconIsSymbolic('image://icon/network-wired-symbolic'), true, 'symbolic icon suffix is detected')
assertEqual(tray.iconIsSymbolic('image://icon/network-wired-symbolic?path=/tmp'), true, 'symbolic icon suffix ignores query string')
assertEqual(tray.iconIsSymbolic('image://icon/chromium'), false, 'non-symbolic icon is not flagged as symbolic')
JS

# /usr/bin/qmltestrunner is the Qt 5 binary, which exits 0 having run nothing.
qml_test_runner=""
for candidate in /usr/lib/qt6/bin/qmltestrunner /usr/lib/qt6/qmltestrunner; do
  if [[ -x $candidate ]]; then
    qml_test_runner=$candidate
    break
  fi
done

if [[ -z $qml_test_runner ]]; then
  skip "qt6 qmltestrunner not found; skipping TrayIcon Canvas probe tests"
  exit 0
fi

for scale in 1 1.5 2; do
  output=$(QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software QT_SCALE_FACTOR="$scale" "$qml_test_runner" -input "$SHELL_TEST_DIR/tray-icon/qml" -o -,txt 2>&1) ||
    fail "TrayIcon Canvas probe classifies icons, tints monochrome glyphs, and unloads at ${scale}x" "$output"
  pass "TrayIcon Canvas probe classifies icons, tints monochrome glyphs, and unloads at ${scale}x"
done
