#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const reach = requireFromRoot('shell/plugins/panels/circle/ReachModel.js')

const status = JSON.stringify({
  running: true,
  me: 'desk',
  screens: ['laptop', 'desk'],
  connected: ['laptop'],
  circle: {
    up: true,
    name: 'desk',
    peers: [
      { name: 'mini', online: false, nearby: false },
      { name: 'laptop', online: true, nearby: true },
      { name: 'spark', online: true, nearby: true },
      { name: 'far', online: true, nearby: false },
      { name: '' },
    ],
  },
})
const s = reach.parseStatus(status)
assertEqual(s.ok, true, 'reach parses its status file')
assertEqual(s.me, 'desk', 'reach reads this machine')
assertDeepEqual(s.screens, ['laptop', 'desk'], 'reach reads the row')
assertDeepEqual(s.connected, ['laptop'], 'reach reads who is connected')
const peers = s.peers
assertDeepEqual(peers.map((p) => p.name), ['mini', 'laptop', 'spark', 'far'], 'reach reads the Circle machines')
for (const raw of ['', 'nope', 'null', '[]', JSON.stringify({ screens: ['a'] })]) {
  assertEqual(reach.parseStatus(raw).ok, false, `reach rejects status ${JSON.stringify(raw)}`)
}

const tile = (name, rest) => ({ name, self: false, loose: false, online: true, connected: true, ...rest })
assertDeepEqual(
  reach.tiles(['laptop', 'desk', 'gone'], 'desk', peers, ['laptop']),
  [
    tile('laptop'),
    tile('desk', { self: true }),
    tile('gone', { online: null, connected: false }),
    tile('spark', { loose: true, connected: false }),
  ],
  'reach shows the row, then only the machines close by that are left out'
)
assertDeepEqual(reach.tiles(['a', 'b'], 'desk', []).map((t) => t.name), ['desk'], 'reach ignores a row without this machine')

assertDeepEqual(reach.slot(3, 2, 4), { column: 3, line: 0, columns: 4 }, 'reach keeps four machines on one line')
assertDeepEqual(reach.slot(6, 2, 7), { column: 0, line: 2, columns: 4 }, 'reach wraps the left out machines below the row')

assertDeepEqual(reach.moveTo([], 'desk', 'laptop', 1), ['desk', 'laptop'], 'reach starts a row')
assertDeepEqual(reach.nudge(['a', 'desk', 'b'], 'desk', 'desk', 1), ['a', 'b', 'desk'], 'reach nudges right')
assertDeepEqual(reach.nudge(['a', 'desk', 'b'], 'desk', 'desk', -1), ['desk', 'a', 'b'], 'reach nudges left')
assertDeepEqual(reach.nudge(['a', 'desk'], 'desk', 'a', -1), ['a', 'desk'], 'reach keeps a nudge at the edge in place')

assertDeepEqual(reach.moveTo(['a', 'desk', 'b'], 'desk', 'b', 0), ['b', 'a', 'desk'], 'reach drops a tile at an index')
assertDeepEqual(reach.moveTo(['a', 'desk'], 'desk', 'a', 9), ['desk', 'a'], 'reach clamps a drop index')

assertDeepEqual(reach.remove(['a', 'desk', 'b'], 'desk', 'b'), ['a', 'desk'], 'reach takes a machine out')
assertDeepEqual(reach.remove(['box.work', 'desk', 'box.home'], 'desk', 'box.work'), ['desk', 'box.home'], 'reach tells names with a dot apart')
assertDeepEqual(reach.remove(['a', 'desk'], 'desk', 'a'), [], 'reach clears a row of one')
assertDeepEqual(reach.remove(['a', 'desk'], 'desk', 'desk'), ['a', 'desk'], 'reach keeps this machine in its own row')


// Three tiles, 20 apart, centered on 10, 30 and 50.
assertEqual(reach.dropIndex(0, 40, 3, 0, 20), 1, 'reach drops between the tiles it passed')
assertEqual(reach.dropIndex(0, 60, 3, 0, 20), 2, 'reach drops past the last tile')
assertEqual(reach.dropIndex(2, 0, 3, 0, 20), 0, 'reach drops before the first tile')
assertEqual(reach.dropIndex(1, 31, 3, 0, 20), 1, 'reach keeps a tile that barely moved')

// Installed and running come from systemd, not from the state file, which is
// gone after a reboot with Reach turned off.
assertDeepEqual(reach.parseUnitState('LoadState=loaded\nActiveState=active\n'), { installed: true, running: true }, 'reach is installed and running')
assertDeepEqual(reach.parseUnitState('ActiveState=inactive\nLoadState=loaded\n'), { installed: true, running: false }, 'reach is installed but off, in either order')
assertDeepEqual(reach.parseUnitState('LoadState=not-found\nActiveState=inactive\n'), { installed: false, running: false }, 'reach is not installed')
assertDeepEqual(reach.parseUnitState(''), { installed: false, running: false }, 'reach reads nothing as not installed')
JS

require_quickshell "Reach service state"
qml_fixture_scratch
cat > "$QML_FIXTURE_TMP/bin/systemctl" <<'SYSTEMCTL'
#!/bin/bash
if [[ $2 == "show" ]]; then
  echo LoadState=loaded
  echo ActiveState=active
fi
SYSTEMCTL
cat > "$QML_FIXTURE_TMP/bin/reach" <<'REACH'
#!/bin/bash
echo "$*" > "$HOME/arrangement"
echo '{"ok":true}' > "$OMARCHY_QML_TEST_RESULT"
REACH
chmod +x "$QML_FIXTURE_TMP/bin/"{systemctl,reach}
run_qml_fixture reach "Reach adds a machine only once it's on" Ui Commons plugins
[[ $(<"$QML_FIXTURE_TMP/home/arrangement") == "arrange desk laptop spark" ]] || fail "Reach adds a machine at the end of the row"
pass "Reach adds a machine at the end of the row"
