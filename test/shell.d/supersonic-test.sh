#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
require_command python3
require_command jq

catalog_home=$(mktemp -d)
trap 'rm -rf -- "$catalog_home"' EXIT
HOME="$catalog_home" OMARCHY_PATH="$ROOT" bash "$ROOT/bin/omarchy-plugin-catalog" | jq -e \
  --arg widget "$ROOT/shell/plugins/supersonic/BarWidget.qml" --slurpfile defaults "$ROOT/config/omarchy/shell.json" '
  [.[] | select(.id == "omarchy.supersonic")] as $rows
  | ($rows | length) == 1
    and $rows[0].firstParty == true
    and $rows[0].barWidgetPath == $widget
    and ($rows[0].kinds | index("service") != null)
    and $rows[0].barWidget.allowMultiple == false
    and $rows[0].barWidget.category == "Media"
    and all($defaults[0].bar.layout[][]; .id != $rows[0].id)
' >/dev/null || fail "native plugin catalog admits Supersonic without placing it on the bar"
pass "native plugin catalog admits Supersonic without placing it on the bar"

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
