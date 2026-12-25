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
# The first call goes with the plugin list, and the second one is out of date by the time it answers.
echo >>"$HOME/status-calls"
if (( $(wc -l <"$HOME/status-calls") <= 2 )); then
  echo '{"peers":[{"name":"old-peer","state":"reachable"}]}'
else
  echo '{"peers":[{"name":"new-peer","state":"reachable"}]}'
fi
BASH
cat >"$QML_FIXTURE_TMP/bin/omarchy-circle-remove" <<'BASH'
#!/bin/bash
# It worked, but the key is still let in by another line.
printf '%s\n' "$*" >"$HOME/removed"
echo "Warning: the same SSH key is still authorized" >&2
BASH
chmod +x "$QML_FIXTURE_TMP/bin/omarchy-circle-status" "$QML_FIXTURE_TMP/bin/omarchy-circle-remove"
OMARCHY_TEST_CIRCLE_PATH="$QML_FIXTURE_TMP" \
  run_qml_fixture circle-service-status "Circle keeps service status and peer snapshots current" Commons plugins
[[ $(<"$QML_FIXTURE_TMP/home/removed") == "--host-key ssh-ed25519 OLD" ]] || fail "the panel removes a machine by its host key"
pass "the panel removes a machine by its host key and says when its key is still let in"
