#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const shellDefaults = JSON.parse(fs.readFileSync(path.join(root, 'config/omarchy/shell.json'), 'utf8'))

assertEqual(shellDefaults.idle.lockBlank, 5, 'the shipped default keeps the 5-second blank')
JS

require_quickshell "lock blank timeout test"

# The fixture arms the real blank countdown; keep it off this machine's panel
# and keyboard backlight if it ever fires.
qml_fixture_scratch
for stub in omarchy-brightness-display omarchy-brightness-keyboard; do
  printf '#!/bin/bash\nexit 0\n' >"$QML_FIXTURE_TMP/bin/$stub"
  chmod +x "$QML_FIXTURE_TMP/bin/$stub"
done

run_qml_fixture lock-blank-timeout "idle.lockBlank sets how long the unlock screen stays lit" Ui Commons
