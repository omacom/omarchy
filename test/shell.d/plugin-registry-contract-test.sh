#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "plugin registry contract test"

run_qml_fixture plugin-registry "plugin registry contract checks pass" services Commons

(
  omarchy-shell() {
    timeout 5s quickshell ipc --pid "$QML_FIXTURE_PID" call -- "$@"
  }
  export -f omarchy-shell
  export QML_FIXTURE_PID

  status=0
  output=$("$ROOT/bin/omarchy-plugin-disable" does.not.exist 2>&1) || status=$?
  (( status == 1 )) && [[ $output == *"plugin 'does.not.exist' is not known"* ]] ||
    fail "plugin disable reports unknown IDs" "exit=$status: $output"
  pass "plugin disable reports unknown IDs"
)
