#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "wallclock idle pause test"

qml_fixture_scratch
for helper in \
  fprintd-list \
  gdbus \
  omarchy-bar \
  omarchy-brightness-display \
  omarchy-brightness-keyboard \
  omarchy-hyprland-session-lock-stranded \
  omarchy-network-suggest-timezone \
  omarchy-system-wake; do
  printf '#!/bin/bash\nexit 0\n' >"$QML_FIXTURE_TMP/bin/$helper"
  chmod +x "$QML_FIXTURE_TMP/bin/$helper"
done

run_qml_fixture wallclock-idle \
  "WallClock pauses while hidden, locked, or blanked and resyncs on wake" \
  Ui Commons

if grep -qE 'Binding loop detected|TypeError:|Cannot assign|ReferenceError:' "$QML_FIXTURE_LOG"; then
  grep -nE 'Binding loop detected|TypeError:|Cannot assign|ReferenceError:' "$QML_FIXTURE_LOG" >&2
  fail "wallclock idle fixture runs without QML errors or binding loops"
fi
pass "wallclock idle fixture runs without QML errors or binding loops"
