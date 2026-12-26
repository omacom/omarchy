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
# This test exercises that pattern: an Escape typed right after a panel opens
# (before its focusTarget exists) closes the panel instead of being dropped.
output=$(QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software "$qml_test_runner" -input "$SHELL_TEST_DIR/keyboard-panel-escape-test/qml" -o -,txt 2>&1) ||
  fail "keyboard panel Escape closes on opening" "$output"
pass "keyboard panel Escape closes on opening"
