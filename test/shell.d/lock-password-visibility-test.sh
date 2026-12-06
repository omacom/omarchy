#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "lock password visibility test"

# The fixture blanks and wakes through the real lock service, which would turn
# the displays off and on.
qml_fixture_scratch
for stub in omarchy-brightness-keyboard omarchy-brightness-display omarchy-system-wake; do
  printf '#!/bin/bash\nexit 0\n' >"$QML_FIXTURE_TMP/bin/$stub"
  chmod +x "$QML_FIXTURE_TMP/bin/$stub"
done

run_qml_fixture lock-password-visibility "lock password visibility keeps the password out of reach" Ui Commons

# Offscreen, so the shortcuts it drives copy into the test's own clipboard and
# never the desktop's.
QT_QPA_PLATFORM=offscreen run_qml_fixture lock-password-clipboard \
  "lock password visibility keeps a revealed password off the clipboard" Ui Commons
