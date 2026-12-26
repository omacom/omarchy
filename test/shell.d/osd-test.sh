#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

osd_bin="$ROOT/bin/omarchy-osd"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/bin"

cat >"$work/bin/omarchy-shell" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"$SHELL_CALL"
SH
chmod +x "$work/bin/omarchy-shell"

run_osd() {
  rm -f "$work/shell.call" "$work/stderr"
  set +e
  PATH="$work/bin:$PATH" SHELL_CALL="$work/shell.call" "$osd_bin" "$@" 2>"$work/stderr"
  osd_rc=$?
  set -e
}

# Valid values: negative clamps to 0, decimals truncate, leading zeros strip,
# and boosted (>100) / huge values pass through without arithmetic overflow.
expect_progress() {
  local raw="$1" expected="$2" payload actual has_progress_text
  run_osd -p "$raw" -d 3000
  ((osd_rc == 0)) || fail "omarchy-osd -p '$raw' exited $osd_rc" "$(cat "$work/stderr")"
  payload=$(sed -n 's/^-q osd show //p' "$work/shell.call")
  actual=$(jq -r '.value' <<<"$payload")
  [[ $actual == "$expected" ]] || fail "omarchy-osd -p '$raw' value" "expected: $expected"$'\n'"actual:   $actual"
  has_progress_text=$(jq -r 'has("progressText")' <<<"$payload")
  [[ $has_progress_text == "false" ]] || fail "omarchy-osd -p '$raw' omits dead progressText" "payload: $payload"
  pass "omarchy-osd -p '$raw' sends value '$expected' without progressText"
}

expect_progress "0" "0"
expect_progress "50" "50"
expect_progress "08" "8"
expect_progress "09" "9"
expect_progress "50.7" "50"
expect_progress "-1" "0"
expect_progress "-0.5" "0"
expect_progress "125" "125"
expect_progress "150" "150"
expect_progress "9223372036854775808" "9223372036854775808"

# Invalid progress values are rejected with no IPC call.
expect_invalid() {
  local raw="$1" err
  run_osd -p "$raw" -d 3000
  ((osd_rc == 1)) || fail "omarchy-osd -p '$raw' exits 1" "actual exit: $osd_rc"
  [[ ! -e "$work/shell.call" ]] || fail "omarchy-osd -p '$raw' skips omarchy-shell"
  err=$(cat "$work/stderr")
  [[ $err == "Invalid progress value: $raw" ]] || fail "omarchy-osd -p '$raw' stderr" "expected: Invalid progress value: $raw"$'\n'"actual:   $err"
  pass "omarchy-osd -p '$raw' rejected"
}

expect_invalid "abc"
expect_invalid ""
expect_invalid " 50"
expect_invalid "+50"
expect_invalid "1e2"

run_node_test <<'JS'
const OsdModel = requireFromRoot('shell/plugins/osd/OsdModel.js')

const neg = OsdModel.stateForShow('', '', '-1', '100', '3000')
assertEqual(neg.hasProgress, true, 'negative hasProgress')
assertEqual(neg.value, 0, 'negative bar value clamps to 0')
assertEqual(neg.message, '0%', 'negative label clamps to 0%')

const boosted = OsdModel.stateForShow('volume-high', '', '125', '100', '3000')
assertEqual(boosted.hasProgress, true, 'boosted hasProgress')
assertEqual(boosted.value, 100, 'boosted bar value clamps to maxValue')
assertEqual(boosted.message, '125%', 'boosted label keeps >100%')

const localized = OsdModel.stateForShow('brightness', '', '42', '100', '1500', v => `[${v}]`)
assertEqual(localized.value, 42, 'localized bar value')
assertEqual(localized.message, '[42]%', 'localized label uses fmt')

const scaled = OsdModel.stateForShow('brightness', '', '1', '2', '1200')
assertEqual(scaled.value, 1, 'scaled bar value')
assertEqual(scaled.message, '50%', 'scaled label derives percent from maxValue')

const msg = OsdModel.stateForShow('volume-high', 'Muted', '50', '100', '1200')
assertEqual(msg.hasProgress, false, 'explicit message disables progress')
assertEqual(msg.message, 'Muted', 'explicit message preserved')
JS

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const colorSource = fs.readFileSync(path.join(root, 'shell/Commons/Color.qml'), 'utf8')
const utilSource = fs.readFileSync(path.join(root, 'shell/Commons/Util.qml'), 'utf8')
const osdSource = fs.readFileSync(path.join(root, 'shell/plugins/osd/Osd.qml'), 'utf8')
const geometry = fs.readFileSync(path.join(root, 'shell/Commons/BorderGeometry.js'), 'utf8').replace(/^\.pragma library\n/, '')
const Qt = {
  rgba: (r, g, b, a) => ({ r, g, b, a }),
  color: value => {
    if (!/^#[0-9a-f]{6}$/i.test(value)) fail(`Qt color stub supports ${value}`)
    return { r: parseInt(value.slice(1, 3), 16) / 255, g: parseInt(value.slice(3, 5), 16) / 255, b: parseInt(value.slice(5, 7), 16) / 255, a: 1 }
  }
}
const utilContext = vm.createContext({ Qt })
const context = vm.createContext({
  Qt,
  Util: utilContext,
  Geometry: {},
  root: { foreground: '#111111', background: '#ffffff', shellValues: {} }
})
vm.runInNewContext(geometry, context.Geometry)
function extractFunctions(source, names, target) {
  for (const name of names) {
    const fn = source.match(new RegExp(`  function ${name}\\([^]*?\\n  }`))
    if (!fn) fail(`QML provides ${name}`)
    vm.runInContext(fn[0], target)
  }
}
extractFunctions(utilSource, ['clamp', 'clampAlpha', 'alpha'], utilContext)
extractFunctions(colorSource, ['pick', 'pickAlpha', 'firstColorToken', 'flatColor', 'composed', 'parseShell'], context)
// Read both bindings so the test exercises the color actually used by the card.
const popupBinding = colorSource.match(/readonly property QtObject popups: QtObject \{\s*property color background: ([^\n]+)/)
const cardBinding = osdSource.match(/id: card\n[^]*?\n      color: ([^\n]+)/)
if (!popupBinding || !cardBinding) fail('popup and OSD card color bindings exist')
context.root.composed = context.composed
for (const [background, alpha, expected, description] of [
  ['transparent', 0, Qt.rgba(0, 0, 0, 0), 'transparent popup stays transparent'],
  ['#336699', 0.5, Qt.rgba(0.2, 0.4, 0.6, 0.5), 'translucent popup preserves RGB and alpha'],
  ['#ffffff', 1, Qt.rgba(1, 1, 1, 1), 'opaque popup stays opaque']
]) {
  context.root.shellValues = context.parseShell(`[popups]\nbackground = "${background}"\nbackground-alpha = ${alpha}\ntext = "#111111"`)
  context.shellValues = context.root.shellValues
  context.Commons = { Color: { popups: {
    background: vm.runInContext(popupBinding[1], context),
    text: context.pick('popups.text', context.root.foreground)
  } } }
  assertEqual(context.Commons.Color.popups.text, '#111111', 'light theme uses dark popup text')
  assertDeepEqual(vm.runInContext(cardBinding[1], context), expected, `OSD ${description}`)
}
JS
