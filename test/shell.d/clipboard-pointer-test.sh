#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "clipboard pointer test"

# Clipboard starts its watchers when it loads. Keep it off the real clipboard,
# and its pkill off the watchers of a running shell.
qml_fixture_scratch
for command in pkill wl-paste wl-copy; do
  printf '#!/bin/bash\nexit 0\n' >"$QML_FIXTURE_TMP/bin/$command"
  chmod +x "$QML_FIXTURE_TMP/bin/$command"
done
mkdir -p "$QML_FIXTURE_TMP/home/.local/state/omarchy"
printf '[%s]\n' '{"type":"text","text":"one"},{"type":"text","text":"two"},{"type":"text","text":"three"},{"type":"text","text":"four"}' \
  >"$QML_FIXTURE_TMP/home/.local/state/omarchy/clipboard-history.json"

run_qml_fixture clipboard-pointer "clipboard keeps its selection while the pointer crosses rows to the preview below" Ui Commons
