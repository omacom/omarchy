#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

qml_test_runner=""
for candidate in /usr/lib/qt6/bin/qmltestrunner /usr/lib/qt6/qmltestrunner; do
  if [[ -x $candidate ]]; then
    qml_test_runner=$candidate
    break
  fi
done

if [[ -z $qml_test_runner ]]; then
  skip "Qt6 qmltestrunner not found; skipping Util.luaQuote tests"
  exit 0
fi

fixture=$(mktemp -d)
trap 'rm -rf "$fixture"' EXIT
mkdir -p "$fixture/Quickshell" "$fixture/qs/Commons" "$fixture/home"

cat >"$fixture/Quickshell/qmldir" <<'EOF'
module Quickshell
singleton Quickshell 1.0 Quickshell.qml
EOF
cat >"$fixture/Quickshell/Quickshell.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  function env(name) { return "" }
}
EOF

cat >"$fixture/qs/Commons/qmldir" <<'EOF'
module qs.Commons
singleton Util 1.0 Util.qml
EOF

cp "$ROOT/shell/Commons/Util.qml" "$fixture/qs/Commons/"

cat >"$fixture/tst_util_lua_quote.qml" <<'EOF'
import QtQuick
import QtTest
import qs.Commons as Commons

TestCase {
  name: "UtilLuaQuote"

  function test_plain_value_passes_through_quoted() {
    compare(Commons.Util.luaQuote("eDP-1"), "\"eDP-1\"")
  }

  function test_quote_and_backslash_are_escaped() {
    compare(Commons.Util.luaQuote('a"b\\c'), '"a\\"b\\\\c"')
  }

  function test_line_breaks_and_tabs_become_escapes() {
    compare(Commons.Util.luaQuote("a\nb\rc\td"), '"a\\nb\\rc\\td"')
  }

  function test_empty_and_missing_values_quote_empty() {
    compare(Commons.Util.luaQuote(""), "\"\"")
    compare(Commons.Util.luaQuote(), "\"\"")
  }

  function test_hostile_monitor_name_cannot_break_out_of_the_lua_string() {
    compare(
      Commons.Util.luaQuote('eDP-1", disabled = true })os.execute("x")--'),
      '"eDP-1\\", disabled = true })os.execute(\\"x\\")--"'
    )
  }
}
EOF

output=$(HOME="$fixture/home" QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORMTHEME= QT_QUICK_BACKEND=software \
  "$qml_test_runner" -import "$fixture" -input "$fixture/tst_util_lua_quote.qml" -o -,txt 2>&1) ||
  fail "Util.luaQuote escapes values for Lua strings" "$output"
printf '%s\n' "$output" | sed -n '/^Totals:/p'
pass "Util.luaQuote escapes values for Lua strings"
