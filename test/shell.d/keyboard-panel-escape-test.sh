#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# /usr/bin/qmltestrunner is the Qt 5 binary, which exits 0 having run nothing.
qml_test_runner=""
for candidate in /usr/lib/qt6/bin/qmltestrunner /usr/lib/qt6/qmltestrunner; do
  if [[ -x $candidate ]]; then
    qml_test_runner=$candidate
    break
  fi
done

if [[ -z $qml_test_runner ]]; then
  skip "qt6 qmltestrunner not found; skipping keyboard panel Escape tests"
  exit 0
fi

# openingKeys is the plain Item in shell/Ui/KeyboardPanel.qml that holds Qt
# focus while a panel's lazy content is still loading and closes on Escape.
# Two checks:
# 1. A qmltestrunner regression test that the Escape-closes-when-focused
#    pattern works (generic Qt behavior, no dependency on KeyboardPanel internals).
# 2. A source check that the real KeyboardPanel.qml actually contains openingKeys
#    with Escape handling, and that onOpenChanged forces openingKeys focus when
#    there is no focusTarget. This fails if the fix (#24511) is reverted.
output=$(QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software "$qml_test_runner" -input "$SHELL_TEST_DIR/keyboard-panel-escape-test/qml" -o -,txt 2>&1) ||
  fail "keyboard panel Escape pattern test" "$output"
pass "keyboard panel Escape pattern test"

kp="$ROOT/shell/Ui/KeyboardPanel.qml"
assert_test() {
  local desc="$1"; shift
  if grep -qE "$@" "$kp"; then
    pass "$desc"
  else
    fail "$desc" "$kp does not contain expected pattern"
  fi
}

assert_test "KeyboardPanel has openingKeys Item" "id: openingKeys"
assert_test "openingKeys closes on Escape" "Qt.Key_Escape"
assert_test "onOpenChanged forces openingKeys focus without focusTarget" "openingKeys.forceActiveFocus"

pass "KeyboardPanel source contains openingKeys fix (#24511)"
