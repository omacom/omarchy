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
run_qml_fixture circle-service-status "Circle service status stays accurate after removal and failed start" Commons plugins
