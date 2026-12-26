#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
HOME="$scratch" python3 - "$ROOT/shell/plugins/panels/dropbox/status.py" <<'PY'
import json, os, subprocess, sys
from pathlib import Path

home = Path.home()
info = home / ".dropbox/info.json"
info.parent.mkdir()
business = home / "Team"
business.mkdir()
os.environ["PATH"] = str(home)  # Never contact a running Dropbox daemon.

def status(data):
  info.write_bytes(data if isinstance(data, bytes) else json.dumps(data).encode())
  return json.loads(subprocess.check_output([sys.executable, sys.argv[1]]))

for invalid in [[], None, b'\xff']:
  assert not status(invalid)["authenticated"]
assert not status({"personal": {"path": str(info)}})["authenticated"]
accounts = {"personal": {"path": str(home / "Missing")}, "business": {"path": str(business)}}
assert status(accounts)["accountPath"] == str(business)
(home / "Missing").mkdir()
assert status(accounts)["accountPath"] == str(home / "Missing")
PY
pass "Dropbox uses the first linked account directory and tolerates unreadable account data"

run_node_test "Dropbox account change during a status poll" <<'JS'
const service = require('fs').readFileSync(path.join(root, 'shell/plugins/panels/dropbox/Service.qml'), 'utf8')
const apply = service.match(/function applyStatus\(raw\) \{[\s\S]*?\n  \}/)[0]
const state = {
  Model: requireFromRoot('shell/plugins/panels/dropbox/Model.js'),
  _desired: -1, _fullRefreshPending: false, syncing: true, syncDetails: { remaining: 2 },
  accountPath: '/Personal', files: ['private'], usedBytes: 100, syncFileTotal: 10,
}
const poll = require('vm').runInNewContext('(' + apply + ')', state)
const status = { ok: true, authenticated: true, statusOnly: true }
poll(JSON.stringify({ ...status, accountPath: '/Personal' }))
assert(state.files.length === 1 && state.usedBytes === 100 && !state._fullRefreshPending, 'quick polls keep the same account’s cache')
poll(JSON.stringify({ ...status, accountPath: '/Team' }))
assert(!state.files.length && state.usedBytes === 0 && state.syncFileTotal === 2, 'switching accounts clears personal data and progress')
assert(state._fullRefreshPending, 'the new folder gets a full refresh')
JS
