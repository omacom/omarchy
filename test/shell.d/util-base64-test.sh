#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Guard against deprecated Qt.atob / Qt.btoa calls anywhere under shell/.
rc=0
deprecated=$(grep -rnE '\bQt\.(atob|btoa)\b' "$ROOT/shell") || rc=$?
if (( rc == 0 )); then
  fail "shell QML avoids deprecated Qt.atob and Qt.btoa" "$deprecated"
elif (( rc != 1 )); then
  fail "shell QML scan for deprecated Qt.atob and Qt.btoa completed" "grep exited $rc"
fi
pass "shell QML avoids deprecated Qt.atob and Qt.btoa"

require_command node

node - "$ROOT" <<'JS'
const assert = require('node:assert/strict')
const fs = require('node:fs')
const path = require('node:path')
const vm = require('node:vm')

// shell.qml applyTheme fallback decodes payloads via Commons.Util.decodeBase64 without Qt.atob.
const shellQml = fs.readFileSync(path.join(process.argv[2], 'shell/shell.qml'), 'utf8')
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
    Util: { decodeBase64: v => Buffer.from(v, 'base64').toString('utf8') },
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
pass "shell.qml applyTheme decodes payloads via Commons.Util.decodeBase64 without Qt.atob"

# /usr/bin/qmltestrunner is the Qt 5 binary, which exits 0 having run nothing.
qml_test_runner=""
for candidate in /usr/lib/qt6/bin/qmltestrunner /usr/lib/qt6/qmltestrunner; do
  if [[ -x $candidate ]]; then
    qml_test_runner=$candidate
    break
  fi
done

if [[ -z $qml_test_runner ]]; then
  skip "Qt6 qmltestrunner not found; skipping Util QML tests"
  exit 0
fi

fixture=$(mktemp -d)
trap 'rm -rf "$fixture"' EXIT
mkdir -p "$fixture/qs/Commons" "$fixture/Quickshell" "$fixture/home"

ln -s "$ROOT/shell/Commons/Util.qml" "$fixture/qs/Commons/Util.qml"
cat >"$fixture/qs/Commons/qmldir" <<'QMLDIR'
module qs.Commons
singleton Util 1.0 Util.qml
QMLDIR

cat >"$fixture/Quickshell/qmldir" <<'QMLDIR'
module Quickshell
singleton Quickshell 1.0 Quickshell.qml
QMLDIR

cat >"$fixture/Quickshell/Quickshell.qml" <<'QML'
pragma Singleton
import QtQuick

QtObject {
  function env(name) { return "" }
  function execDetached(cmd) {}
}
QML

cp "$SHELL_TEST_DIR/util-base64/tst_util_base64.qml" "$fixture/"

output=$(HOME="$fixture/home" XDG_CONFIG_HOME="$fixture/home/.config" XDG_STATE_HOME="$fixture/home/.local/state" \
  QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORMTHEME="" QT_QUICK_BACKEND=software QT_QUICK_CONTROLS_STYLE=Basic \
  "$qml_test_runner" -import "$fixture" -input "$fixture" -o -,txt 2>&1) ||
  fail "Util.decodeBase64 and Util.standout pass under Qt6 qmltestrunner" "$output"
! grep -qE "ReferenceError|TypeError|Binding loop" <<<"$output" ||
  fail "Util QML tests run without QML runtime errors" "$output"
printf '%s\n' "$output" | sed -n '/^Totals:/p'
pass "Util.decodeBase64 and Util.standout pass under Qt6 qmltestrunner"
