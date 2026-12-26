#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
require_command python3
require_command jq

[[ -f "$ROOT/shell/plugins/supersonic/manifest.json" ]] || fail "optional native Supersonic widget is present"

run_node_test <<'JS'
const fs = require('fs')
const manifest = JSON.parse(fs.readFileSync(path.join(root, 'shell/plugins/supersonic/manifest.json'), 'utf8'))
assertEqual(manifest.id, 'omarchy.supersonic', 'Supersonic has a native optional widget identity')
assertDeepEqual(manifest.kinds, ['service', 'bar-widget'], 'Supersonic has its own shared service')
assertDeepEqual(manifest.entryPoints, {service: 'Service.qml', barWidget: 'BarWidget.qml'}, 'Supersonic loads both entry points')
assertEqual(manifest.barWidget.allowMultiple, false, 'Supersonic can only be added to the layout once')
assertEqual(manifest.barWidget.category, 'Media', 'Supersonic appears in the media widget catalog')
assertEqual(manifest.barWidget.description, 'Supersonic metadata, exact-track timing and playback controls', 'Supersonic catalog describes retained controls, not removed library search')
const defaults = JSON.parse(fs.readFileSync(path.join(root, 'config/omarchy/shell.json'), 'utf8'))
assert(!Object.values(defaults.bar.layout).flat().some(row => row.id === manifest.id), 'Supersonic remains opt-in without changing stock layouts')
const widget = fs.readFileSync(path.join(root, 'shell/plugins/supersonic/BarWidget.qml'), 'utf8')
assert(!widget.includes('Qt.RightButton'), 'Supersonic must not install a right-click library handler')
assert(!widget.includes('PopupCard') && !widget.includes('librarySearch') && !widget.includes('popupOpen'), 'Unused library popup and its entry points are removed')
assert(!widget.includes('Keys.onReturnPressed'), 'Enter must not reopen the removed library')
JS

catalog_home=$(mktemp -d)
trap 'rm -rf -- "$catalog_home"' EXIT
HOME="$catalog_home" OMARCHY_PATH="$ROOT" bash "$ROOT/bin/omarchy-plugin-catalog" | jq -e --arg widget "$ROOT/shell/plugins/supersonic/BarWidget.qml" '
  [.[] | select(.id == "omarchy.supersonic")] as $rows
  | ($rows | length) == 1
    and $rows[0].firstParty == true
    and $rows[0].barWidgetPath == $widget
' >/dev/null || fail "native plugin catalog admits exactly one Supersonic widget"
pass "native plugin catalog admits exactly one Supersonic widget"

PYTHONDONTWRITEBYTECODE=1 python3 "$ROOT/test/shell.d/fixtures/supersonic-ipc.py"
pass "bounded Supersonic IPC regressions pass using private UNIX fixtures"

if command -v qs >/dev/null; then
  PYTHONDONTWRITEBYTECODE=1 python3 "$ROOT/test/shell.d/fixtures/supersonic-qml.py"
  PYTHONDONTWRITEBYTECODE=1 python3 "$ROOT/test/shell.d/fixtures/supersonic-timing-generation.py"
  PYTHONDONTWRITEBYTECODE=1 python3 "$ROOT/test/shell.d/fixtures/supersonic-icons.py"
  pass "real headless QML displays quoted titles, bracketed timing and observed state glyphs without the removed library popup"
else
  skip "quickshell unavailable; native Supersonic QML fixture not run"
fi
