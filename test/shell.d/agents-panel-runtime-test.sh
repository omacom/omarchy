#!/bin/bash
# omarchy:exclusive

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The runner groups whole files. Keep agents-panel-test.sh runnable without a compositor.
require_quickshell "router-only Agents popup"
qml_fixture_scratch
ln -s /usr/bin/true "$QML_FIXTURE_TMP/bin/omarchy-agent-usage-update"
ln -s /usr/bin/true "$QML_FIXTURE_TMP/bin/omarchy-agent-account-add"
state="$QML_FIXTURE_TMP/home/.local/state/omarchy"
mkdir -p "$state/agents/usage" "$state/local-router/agents"
snapshot="$state/local-router/agents/local.json"
printf '%s\n' '{"id":"local","readOnly":true,"usageStatusText":"first"}' >"$snapshot"
printf '%s\n' '{"id":"local","readOnly":true,"usageStatusText":"second"}' >"$snapshot.next"
OMARCHY_TEST_ROUTER_DIR="$state/local-router" run_qml_fixture agents-router \
  "closing the router-only Agents popup detaches its watch without loading setup" Ui Commons plugins
