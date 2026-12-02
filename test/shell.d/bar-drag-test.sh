#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "bar fixture tests"

# The bar syncs the compositor's blur to its background as it starts.
qml_fixture_scratch
printf '#!/bin/bash\nexit 0\n' >"$QML_FIXTURE_TMP/bin/omarchy-bar"
chmod +x "$QML_FIXTURE_TMP/bin/omarchy-bar"

run_qml_fixture bar-cutout "a bar waiting on its cutout maps once the mode arrives" Ui Commons

# Mapping the bar from inside the cutoutPending change re-entered the bindings
# that read the screen's mode, a binding loop whenever the mode ended the wait
# (#20721).
if grep -q 'Binding loop detected' "$QML_FIXTURE_LOG"; then
  grep 'Binding loop' "$QML_FIXTURE_LOG" | sed 's/^/  /' | head -5 >&2
  fail "the cutout wait ends without a binding loop"
fi
pass "the cutout wait ends without a binding loop"

run_qml_fixture bar-drag "dragged widgets land where dropped, as the instances dragged" Ui Commons
run_qml_fixture bar-position "moving the bar across edges while rendering reanchors without Wayland errors" Ui Commons
