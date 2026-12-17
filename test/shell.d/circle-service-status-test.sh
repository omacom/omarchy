#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

require_quickshell "Circle service status test"
qml_fixture_scratch
plugin_dir="$QML_FIXTURE_TMP/home/.config/omarchy/circle/plugins"
mkdir -p "$plugin_dir"
cat >"$plugin_dir/failing.json" <<'JSON'
{"circle":1,"id":"failing","name":"Failing service","icon":"!","service":{"enableCommand":["false"],"statusCommand":["false"]}}
JSON
ln -s "$ROOT/bin/omarchy-circle-plugins" "$QML_FIXTURE_TMP/bin/omarchy-circle-plugins"
cat >"$QML_FIXTURE_TMP/bin/omarchy-circle-status" <<'BASH'
#!/bin/bash
if [[ ! -f $HOME/status-started ]]; then
  touch "$HOME/status-started"
  echo '{"peers":[{"name":"old-peer","state":"reachable"}]}'
else
  echo '{"peers":[{"name":"new-peer","state":"reachable"}]}'
fi
BASH
chmod +x "$QML_FIXTURE_TMP/bin/omarchy-circle-status"
OMARCHY_TEST_CIRCLE_PATH="$QML_FIXTURE_TMP" \
  run_qml_fixture circle-service-status "Circle keeps service status and peer snapshots current" Commons plugins
