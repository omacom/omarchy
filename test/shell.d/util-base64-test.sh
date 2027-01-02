#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command node

# Guard against deprecated Qt.atob / Qt.btoa calls anywhere under shell/.
rc=0
deprecated=$(grep -rnE '\bQt\.(atob|btoa)\b' "$ROOT/shell") || rc=$?
if (( rc == 0 )); then
  fail "shell QML avoids deprecated Qt.atob and Qt.btoa" "$deprecated"
elif (( rc != 1 )); then
  fail "shell QML scan for deprecated Qt.atob and Qt.btoa completed" "grep exited $rc"
fi
pass "shell QML avoids deprecated Qt.atob and Qt.btoa"

node - "$ROOT" <<'JS'
const assert = require('node:assert/strict')
const fs = require('node:fs')
const path = require('node:path')
const vm = require('node:vm')

const root = process.argv[2]
const utilQml = fs.readFileSync(path.join(root, 'shell/Commons/Util.qml'), 'utf8')
const fnMatch = utilQml.match(/function decodeBase64\(value\) \{[\s\S]*?\n  \}/)
assert.ok(fnMatch, 'Util.qml defines decodeBase64(value)')

// Evaluate without a Qt global to prove decodeBase64 does not call Qt.atob.
const ctx = {}
vm.runInNewContext(fnMatch[0], ctx)
const decode = ctx.decodeBase64

// Empty and nullish inputs.
assert.equal(decode(''), '')
assert.equal(decode(null), '')
assert.equal(decode(undefined), '')
assert.equal(decode('   \t\r\n  '), '')

// RFC 4648 test vectors (0, 1, 2 padding bytes).
assert.equal(decode('Zg=='), 'f')
assert.equal(decode('Zm8='), 'fo')
assert.equal(decode('Zm9v'), 'foo')
assert.equal(decode('Zm9vYg=='), 'foob')
assert.equal(decode('Zm9vYmE='), 'fooba')
assert.equal(decode('Zm9vYmFy'), 'foobar')

// Unpadded base64 and wrapped whitespace.
assert.equal(decode('Zg'), 'f')
assert.equal(decode('Zm8'), 'fo')
assert.equal(decode(' Zm9v\n\tYmFy \r\n'), 'foobar')

// Realistic theme TOML and multi-byte UTF-8 (accented, CJK, 4-byte emoji).
const toml = 'background = "#1a1b26"\nforeground = "#c0caf5"\n'
assert.equal(decode(Buffer.from(toml, 'utf8').toString('base64')), toml)

const utf8 = 'Café / 日本語 / 🌅 wallpaper.webp\tlabel\n'
assert.equal(decode(Buffer.from(utf8, 'utf8').toString('base64')), utf8)

// Invalid UTF-8 bytes become U+FFFD like QString::fromUtf8.
assert.equal(decode('/w=='), '\uFFFD')

// Invalid base64 inputs return "" instead of throwing or returning garbage.
for (const bad of ['A', 'A===', 'AA=', 'Zm9v=', 'A=AA', 'Zm=v', '====', '==', 'not!base64', 'Zm9v$bar']) {
  assert.equal(decode(bad), '', `invalid base64 returns empty string: ${JSON.stringify(bad)}`)
}

// shell.qml applyTheme fallback decodes payloads via Commons.Util.decodeBase64 without Qt.atob.
const shellQml = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8')
const applyMatch = shellQml.match(/function applyTheme\(colorsB64: string, shellB64: string\): string \{[\s\S]*?\n    \}/)
assert.ok(applyMatch, 'shell.qml defines applyTheme')
const applyJs = applyMatch[0].replace(
  'function applyTheme(colorsB64: string, shellB64: string): string',
  'function applyTheme(colorsB64, shellB64)'
)
let loadedColors = null, loadedShell = null, refreshed = false
const shellCtx = {
  shell: { bootIntro: null, firstPartyServiceFor: () => null },
  Commons: {
    Util: { decodeBase64: decode },
    Color: {
      loadColors: v => { loadedColors = v },
      loadShell: v => { loadedShell = v },
    },
  },
  Style: { scheduleRefresh: () => { refreshed = true } },
}
vm.runInNewContext(applyJs, shellCtx)
assert.equal(
  shellCtx.applyTheme(Buffer.from('accent = "#7aa2f7"', 'utf8').toString('base64'), Buffer.from('scale = 1', 'utf8').toString('base64')),
  'ok'
)
assert.equal(loadedColors, 'accent = "#7aa2f7"')
assert.equal(loadedShell, 'scale = 1')
assert.equal(refreshed, true)
JS
pass "Util.decodeBase64 and shell.qml applyTheme decode RFC 4648 UTF-8 without Qt.atob"

node - "$ROOT" <<'JS'
const assert = require('node:assert/strict')
const fs = require('node:fs')
const vm = require('node:vm')

const utilQml = fs.readFileSync(`${process.argv[2]}/shell/Commons/Util.qml`, 'utf8')
const ctx = { Qt: { color: (hex) => {
  const [a, r, g, b] = hex.slice(1).padStart(8, 'f').match(/../g).map((channel) => parseInt(channel, 16) / 255)
  return { a, r, g, b }
} } }
for (const name of ['clamp', 'luminance', 'standout', 'desktopWidgets', 'placed', 'widgetList', 'isPlainObject'])
  vm.runInNewContext(utilQml.match(new RegExp(`function ${name}\\([\\s\\S]*?\\n  \\}`))[0], ctx)

// Dark in the middle left, light elsewhere, and the outer columns cut off on a square screen.
const shades = { columns: 4, rows: 2, light: [1, 0, 1, 0, 1, 0, 1, 0] }
const square = { width: 100, height: 100 }
const pick = (x, colors = ['#000000', '#ffffff']) => ctx.standout(colors, shades, { x, y: 10, width: 30, height: 20 }, square)
assert.equal(pick(5), '#ffffff')
assert.equal(pick(60), '#000000')
assert.equal(pick(5, ['#000000']), '#000000')
assert.equal(pick(5, ['#00ffffff', '#ffff00']), '#ffff00')
assert.equal(ctx.standout(['#000000', '#ffffff'], null, { x: 5, y: 10, width: 30, height: 20 }, square), '#000000')

// Offsets run in the other direction at the bottom. Keep the date below
// the clock there as well as at the top and in the middle.
ctx.Style = { effectiveSpacingScale: 1 }
ctx.Qt.point = (x, y) => ({ x, y })
const area = { width: 1280, height: 720 }
const desktop = { widgets: [{ id: 'picture', image: 'art/mark.svg' }] }
for (const widgetPosition of ['top-right', 'center', 'bottom-left']) {
  const [clock, date] = ctx.desktopWidgets({ ...desktop, widgetSet: 'clock-date', widgetPosition }, {})
  const time = ctx.placed(clock, 280, 112, area)
  const day = ctx.placed(date, 160, 30, area)
  assert.ok(time.y >= 0 && time.y + 112 <= day.y && day.y + 30 <= area.height, widgetPosition)
}
assert.equal(ctx.desktopWidgets({ ...desktop, widgetSet: 'off' }, {}).length, 0)
assert.equal(ctx.desktopWidgets(desktop, {})[0].image, 'art/mark.svg')
JS
pass "widgets follow the chosen placement and take the color that stands out from the wallpaper"
