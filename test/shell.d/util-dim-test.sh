#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command node

# Guard against Qt.darker on foreground/text colors under shell/ (which
# increases contrast instead of dimming on light themes).
rc=0
matches=$(grep -rnE 'Qt\.darker\([^)]*(foreground|Foreground|notifications\.text)' "$ROOT/shell") || rc=$?
if (( rc == 0 )); then
  fail "shell QML avoids Qt.darker on foreground text colors" "$matches"
elif (( rc != 1 )); then
  fail "shell QML scan for foreground Qt.darker completed" "grep exited $rc"
fi
pass "shell QML avoids Qt.darker on foreground text colors"

node - "$ROOT" <<'JS'
const assert = require('node:assert/strict')
const fs = require('node:fs')
const path = require('node:path')
const vm = require('node:vm')

const root = process.argv[2]
const utilQml = fs.readFileSync(path.join(root, 'shell/Commons/Util.qml'), 'utf8')

function extractFn(name) {
  const re = new RegExp(`function ${name}\\([^)]*\\) \\{[\\s\\S]*?\\n  \\}`)
  const m = utilQml.match(re)
  assert.ok(m, `Util.qml defines ${name}()`)
  return m[0]
}

function parseHex(hex) {
  const h = hex.replace(/^#/, '')
  return {
    r: parseInt(h.slice(0, 2), 16) / 255,
    g: parseInt(h.slice(2, 4), 16) / 255,
    b: parseInt(h.slice(4, 6), 16) / 255,
    a: 1,
  }
}

const ctx = {
  Qt: {
    rgba: (r, g, b, a) => ({ r, g, b, a }),
    color: parseHex,
  },
}
vm.runInNewContext(
  [extractFn('clamp'), extractFn('clampAlpha'), extractFn('luminance'), extractFn('dim')].join('\n'),
  ctx,
)

function compositeOver(fg, bg) {
  const a = fg.a
  return {
    r: fg.r * a + bg.r * (1 - a),
    g: fg.g * a + bg.g * (1 - a),
    b: fg.b * a + bg.b * (1 - a),
    a: 1,
  }
}

function contrast(c1, c2) {
  const l1 = ctx.luminance(c1)
  const l2 = ctx.luminance(c2)
  const hi = Math.max(l1, l2)
  const lo = Math.min(l1, l2)
  return (hi + 0.05) / (lo + 0.05)
}

// Factor > 1 maps to 1/factor opacity; factor in (0, 1] is used directly.
const d15 = ctx.dim(parseHex('#575279'), 1.5)
assert.ok(Math.abs(d15.a - 1 / 1.5) < 1e-6)
assert.equal(d15.r, parseHex('#575279').r)

const dAlpha = ctx.dim('#575279', 0.6)
assert.ok(Math.abs(dAlpha.a - 0.6) < 1e-6)

// Scales existing alpha and handles nullish/invalid inputs cleanly.
const semi = ctx.dim({ r: 0.5, g: 0.5, b: 0.5, a: 0.5 }, 2.0)
assert.ok(Math.abs(semi.a - 0.25) < 1e-6)
const fallback = ctx.dim(null, 1.4)
assert.ok(Math.abs(fallback.a - 1 / 1.4) < 1e-6)

// On both light and dark themes, Util.dim(fg, 1.4) strictly lowers contrast
// against the panel background compared to full fg.
const themes = [
  { name: 'rose-pine (light)', bg: '#faf4ed', fg: '#575279' },
  { name: 'catppuccin-latte (light)', bg: '#eff1f5', fg: '#4c4f69' },
  { name: 'white (light)', bg: '#ffffff', fg: '#000000' },
  { name: 'tokyo-night (dark)', bg: '#1a1b26', fg: '#c0caf5' },
  { name: 'nord (dark)', bg: '#2e3440', fg: '#d8dee9' },
]

for (const t of themes) {
  const bg = parseHex(t.bg)
  const fg = parseHex(t.fg)
  const baseContrast = contrast(fg, bg)
  const dimmed = compositeOver(ctx.dim(fg, 1.4), bg)
  const dimContrast = contrast(dimmed, bg)
  assert.ok(
    dimContrast < baseContrast,
    `${t.name}: expected dimmed contrast (${dimContrast.toFixed(2)}) < base (${baseContrast.toFixed(2)})`,
  )
}
JS
pass "Util.dim reduces contrast on both light and dark themes"
