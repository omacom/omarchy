#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const read = name => fs.readFileSync(path.join(root, name), 'utf8')
const indicator = read('shell/plugins/bar/indicators/PasswordlessSudo.qml')
const press = new Function('root', 'disableProc', indicator.match(/onPressed: function\(\) \{([\s\S]*?)\n  \}/)[1])
const launched = []
const button = { granted: true, bar: { run: command => launched.push(command) } }
const revoke = { running: false }
press(button, revoke)
assert(revoke.running && launched.length === 0, 'clicking active sudo starts background revocation without a terminal')
button.granted = false
press(button, revoke)
assert(launched.length === 0, 'repeat clicks during revocation cannot open the enable flow')
revoke.running = false
press(button, revoke)
assert(!revoke.running && launched.length === 0, 'inactive click does not open interactive setup or revoke')
JS

# Run the public grant flows against the fixture's stand-ins and check the
# refreshes they push, without touching the host shell.
source "$SHELL_TEST_DIR/fixtures/passwordless-sudo-test.sh"
assert_refresh_follows() {
  local action=$1
  shift
  : >"$test_tmp/commands"
  env "$@" /usr/bin/bash -p "$test_tmp/omarchy-sudo-passwordless" >"$test_tmp/public.log" 2>&1 || true
  grep -A1 -- " $action [0-9]*$" "$test_tmp/commands" | grep -qxF -- "omarchy-shell -q omarchy.indicators refresh" ||
    fail "$action must refresh the indicator ($*)"
}
assert_refresh_follows __enable TEST_STATUS=3 TEST_CONFIRM_STATUS=0
assert_refresh_follows __enable TEST_STATUS=3 TEST_CONFIRM_STATUS=0 TEST_ENABLE_FAIL=1
assert_refresh_follows __disable TEST_STATUS=0
pass "enabling, failing to enable, and disabling all refresh the indicator"
