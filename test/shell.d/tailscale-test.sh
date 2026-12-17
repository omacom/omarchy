#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const tailscale = requireFromRoot('shell/plugins/panels/tailscale/Model.js')

assertDeepEqual(
  tailscale.filterIPv4(['100.64.0.1', 'fd7a:115c:a1e0::1', '192.168.1.2']),
  ['100.64.0.1'],
  'tailscale keeps only Tailscale IPv4 addresses'
)
assertDeepEqual(
  tailscale.filterIPv6(['100.64.0.1', 'fd7a:115c:a1e0::1', 'fe80::1']),
  ['fd7a:115c:a1e0::1'],
  'tailscale keeps only Tailscale IPv6 addresses'
)

assertEqual(tailscale.cleanDnsName('work.tailnet.ts.net.'), 'work.tailnet.ts.net', 'tailscale strips trailing DNS dot')
assertEqual(tailscale.displayHostName('localhost', 'work.tailnet.ts.net.'), 'work', 'tailscale falls back from localhost to short DNS name')

const status = tailscale.parseStatus(JSON.stringify({
  BackendState: 'Running',
  AuthURL: '',
  TailscaleIPs: ['100.74.97.73', 'fd7a:115c:a1e0::ff32:6149'],
  Self: {
    HostName: 'dhh-fd',
    DNSName: 'dhh-fd.tail32f559.ts.net.',
    TailscaleIPs: ['100.74.97.73'],
    UserID: 1001,
    CapMap: { 'https://tailscale.com/cap/file-sharing': null }
  },
  Peer: {
    onlineB: {
      HostName: 'zed',
      DNSName: 'zed.tail32f559.ts.net.',
      TailscaleIPs: ['100.1.1.2'],
      Online: true,
      OS: 'linux',
      ExitNodeOption: true,
      ExitNode: true,
      UserID: 1002,
      TaildropTarget: 5
    },
    offline: {
      HostName: 'offline',
      DNSName: 'offline.tail32f559.ts.net.',
      TailscaleIPs: ['100.1.1.3'],
      Online: false,
      OS: 'linux'
    },
    offlineExit: {
      HostName: 'mbu-ser9',
      DNSName: 'mbu-ser9.tail32f559.ts.net.',
      TailscaleIPs: ['100.125.28.77', 'fd7a:115c:a1e0::1037:1c4d'],
      Online: false,
      OS: 'linux',
      ExitNodeOption: true,
      ExitNode: false
    },
    onlineA: {
      HostName: 'alpha',
      DNSName: 'alpha.tail32f559.ts.net.',
      TailscaleIPs: ['100.1.1.1', 'fd7a:115c:a1e0::1901:334b'],
      Online: true,
      OS: 'macos',
      UserID: 1001,
      TaildropTarget: 1
    },
    mullvadExit: {
      HostName: 'al-tia-wg-003',
      DNSName: 'al-tia-wg-003.mullvad.ts.net.',
      TailscaleIPs: ['100.95.87.11'],
      Online: true,
      OS: 'linux',
      ExitNodeOption: true,
      ExitNode: false
    }
  }
}))

assert(status.ok && status.running, 'tailscale parses running status')
assertEqual(status.selfIp, '100.74.97.73', 'tailscale parses self IP')
assertDeepEqual(status.peers.map(peer => peer.HostName), ['alpha', 'zed'], 'tailscale filters offline and Mullvad peers and sorts online peers')
assertDeepEqual(status.peers[0].TailscaleIPv6, ['fd7a:115c:a1e0::1901:334b'], 'tailscale preserves peer IPv6 addresses for copy menu')
assert(status.peers[1].ExitNodeOption && status.peers[1].ExitNode, 'tailscale preserves exit node flags')
assertDeepEqual(status.exitNodes.map(peer => peer.HostName), ['zed'], 'tailscale lists only online tailnet exit nodes')
assert(tailscale.isMullvadPeer({ HostName: 'al-tia-wg-003', DNSName: 'al-tia-wg-003.mullvad.ts.net.' }), 'tailscale detects Mullvad status peers')

assert(status.fileSharing, 'tailscale reads Taildrop capability from the status capability map')
assertEqual(status.selfUserId, '1001', 'tailscale records the owning user of this machine')
assertDeepEqual(status.peers.map(peer => peer.UserID), ['1001', '1002'], 'tailscale records the owning user of each peer')
assert(
  tailscale.hasFileSharing({ Capabilities: ['https://tailscale.com/cap/file-sharing'] }),
  'tailscale reads Taildrop capability from the legacy capability list'
)
assert(!tailscale.hasFileSharing({ CapMap: { funnel: null } }), 'tailscale reports no Taildrop without the capability')
assertDeepEqual(status.peers.map(peer => peer.TaildropTarget), [1, 5], 'tailscale records how Tailscale grades each Taildrop target')
assert(tailscale.isTaildropTarget({ TaildropTarget: 1, UserID: '1001' }, '2002'), 'tailscale trusts an available Taildrop target')
assert(!tailscale.isTaildropTarget({ TaildropTarget: 7, UserID: '1001' }, '1001'), 'tailscale skips peers Tailscale rules out')
assert(tailscale.isTaildropTarget({ UserID: '1001' }, '1001'), 'tailscale falls back to same-owner peers without a grade')
assert(!tailscale.isTaildropTarget({ UserID: '1002' }, '1001'), 'tailscale skips other owners without a grade')

const mullvadNodes = tailscale.parseExitNodeList(`
 IP                  HOSTNAME                         COUNTRY            CITY                   STATUS
 100.65.216.13       au-adl-wg-301.mullvad.ts.net     Australia          Any                    -
 100.65.216.13       au-adl-wg-301.mullvad.ts.net     Australia          Adelaide               -
 100.70.240.117      au-bne-wg-301.mullvad.ts.net     Australia          Brisbane               -
 100.66.11.119       dk-cph-wg-001.mullvad.ts.net     Denmark            Copenhagen             -
 100.101.10.10       us-chi-wg-001.mullvad.ts.net     United States      Chicago                -
 100.102.10.10       us-nyc-wg-001.mullvad.ts.net     United States      New York               -
 100.1.2.3           office.tailnet.ts.net             Denmark            Office                 -

# To use an exit node, use tailscale set --exit-node=
`)

assertDeepEqual(
  mullvadNodes.map(node => node.DisplayName),
  ['Adelaide, Australia', 'Brisbane, Australia', 'Copenhagen, Denmark', 'Chicago, United States', 'New York, United States'],
  'tailscale parses Mullvad exit nodes and skips duplicate country rows'
)
assertEqual(mullvadNodes[2].DNSName, 'dk-cph-wg-001.mullvad.ts.net', 'tailscale preserves Mullvad hostname as exit node target')
assertDeepEqual(mullvadNodes[2].TailscaleIPs, ['100.66.11.119'], 'tailscale preserves Mullvad exit node IP')
assert(mullvadNodes.every(node => node.Mullvad === true && node.ExitNodeOption === true), 'tailscale marks Mullvad rows as exit nodes')

const mullvadRegions = tailscale.mullvadRegionOptions(mullvadNodes)
assertDeepEqual(
  mullvadRegions.map(node => node.DisplayName),
  ['Adelaide, Australia', 'Brisbane, Australia', 'Copenhagen, Denmark', 'Chicago, United States', 'New York, United States'],
  'tailscale groups Mullvad exit nodes by unique city region'
)
assertDeepEqual(
  mullvadRegions.filter(node => node.Country === 'United States').map(node => node.City),
  ['Chicago', 'New York'],
  'tailscale keeps multiple Mullvad cities within a country'
)
assertEqual(mullvadRegions[0].DNSName, 'au-adl-wg-301.mullvad.ts.net', 'tailscale uses a concrete city endpoint for grouped regions')
assertEqual(mullvadRegions[2].DNSName, 'dk-cph-wg-001.mullvad.ts.net', 'tailscale preserves first available city endpoint')

const stopped = tailscale.parseStatus(JSON.stringify({
  BackendState: 'Stopped',
  Peer: {
    online: {
      HostName: 'alpha',
      DNSName: 'alpha.tail32f559.ts.net.',
      TailscaleIPs: ['100.1.1.1'],
      Online: true,
      OS: 'macos'
    }
  }
}))

assert(stopped.ok && !stopped.running, 'tailscale parses stopped status')

assert(!status.exitNodeOffline, 'tailscale reports no offline exit node without ExitNodeStatus')

function exitNodeStatus(exitStatus, peers, backendState) {
  return tailscale.parseStatus(JSON.stringify({
    BackendState: backendState || 'Running',
    Self: { HostName: 'laptop', DNSName: 'laptop.tail32f559.ts.net.', TailscaleIPs: ['100.74.97.73'] },
    ExitNodeStatus: exitStatus,
    Peer: peers || {}
  }))
}

const homePeer = online => ({
  ID: 'nHome',
  HostName: 'home',
  DNSName: 'home.tail32f559.ts.net.',
  TailscaleIPs: ['100.100.137.86'],
  Online: online,
  OS: 'linux',
  ExitNodeOption: true
})
const otherOfflineExit = {
  ID: 'nOther',
  HostName: 'other',
  DNSName: 'other.tail32f559.ts.net.',
  TailscaleIPs: ['100.1.1.9'],
  Online: false,
  OS: 'linux',
  ExitNodeOption: true
}

const offlineExit = exitNodeStatus(
  { ID: 'nHome', Online: false, TailscaleIPs: ['100.100.137.86/32'] },
  { home: homePeer(false), other: otherOfflineExit }
)
assert(offlineExit.exitNodeOffline, 'tailscale flags the selected exit node while it is offline')
assertEqual(offlineExit.exitNodeName, 'home', 'tailscale names the offline exit node from its peer row')
assertDeepEqual(offlineExit.exitNodes.map(peer => peer.HostName), ['home'], 'tailscale keeps only the selected offline exit node listed')
assert(offlineExit.exitNodes[0].ExitNode && !offlineExit.exitNodes[0].Online, 'tailscale marks the listed offline exit node as selected and offline')
assertDeepEqual(offlineExit.peers, [], 'tailscale still hides offline machines from the machine list')

const missingExit = exitNodeStatus({ ID: 'nGone', Online: false, TailscaleIPs: ['100.100.137.86/32', 'fd7a:115c:a1e0::1/128'] })
assert(missingExit.exitNodeOffline, 'tailscale flags an offline exit node with no peer row')
assertEqual(missingExit.exitNodeName, '100.100.137.86', 'tailscale names a missing exit node by its address')
assertEqual(missingExit.exitNodeId, 'nGone', 'tailscale reports which exit node is selected')
assertDeepEqual(missingExit.exitNodes, [], 'tailscale lists nothing for a missing exit node')

const onlineExit = exitNodeStatus({ ID: 'nHome', Online: true, TailscaleIPs: ['100.100.137.86/32'] }, { home: homePeer(true) })
assert(!onlineExit.exitNodeOffline, 'tailscale does not warn while the exit node is online')
assert(onlineExit.exitNodes[0].ExitNode, 'tailscale marks the online exit node as selected')

const stoppedExit = exitNodeStatus({ ID: 'nHome', Online: false }, { home: homePeer(false) }, 'Stopped')
assert(!stoppedExit.exitNodeOffline, 'tailscale does not warn about the exit node while stopped')

const accounts = tailscale.parseAccounts(JSON.stringify([
  {
    id: 'db1b',
    nickname: 'Home',
    tailnet: 'dhh.github',
    account: 'dhh@github',
    selected: true
  },
  {
    id: '1785',
    nickname: 'Work',
    tailnet: '37signals.com',
    account: 'david@37signals.com',
    selected: false
  }
]))

assertEqual(accounts.accounts.length, 2, 'tailscale parses multiple connections')
assertEqual(accounts.selectedAccountId, 'db1b', 'tailscale records selected connection id')
assertEqual(accounts.selectedAccountLabel, 'Home', 'tailscale labels connections by nickname')
assertDeepEqual(
  accounts.accounts.map(account => account.nickname),
  ['Home', 'Work'],
  'tailscale preserves connection nicknames'
)
assertEqual(
  tailscale.accountLabel({ nickname: '', tailnet: 'tailnet.example', account: 'user@example', id: 'abcd' }),
  'tailnet.example',
  'tailscale labels connections by tailnet when nickname is missing'
)
assertEqual(
  tailscale.accountLabel({ nickname: 'dhh@github', tailnet: 'Omacom', account: 'dhh@github', id: 'dd30' }),
  'Omacom',
  'tailscale labels connections by tailnet when nickname mirrors the account'
)

assertDeepEqual(
  tailscale.loginPlan(true, 'https://login.tailscale.com/a/existing'),
  { authUrl: 'https://login.tailscale.com/a/existing', command: [] },
  'tailscale reuses the daemon authorization URL without replacing node identity'
)
assertDeepEqual(
  tailscale.loginPlan(true, ''),
  { authUrl: '', command: ['tailscale', 'up'] },
  'tailscale requests a login URL when the daemon has not supplied one'
)
assertDeepEqual(
  tailscale.loginPlan(false, 'https://login.tailscale.com/a/stale'),
  { authUrl: '', command: ['tailscale', 'up'] },
  'tailscale ignores stale authorization URLs outside the login state'
)

assertDeepEqual(
  tailscale.addAccountPlan('alice_1'),
  { command: ['pkexec', 'tailscale', 'login', '--operator=alice_1', '--accept-routes', '--timeout=5m'] },
  'tailscale builds a privileged add-account login command with operator authorization'
)
assertEqual(tailscale.addAccountPlan('--evil=1'), null, 'tailscale add-account plan rejects malformed usernames')
assertEqual(tailscale.addAccountPlan(''), null, 'tailscale add-account plan rejects empty usernames')

assertDeepEqual(
  tailscale.renamePlan('dd11', 'dd11', 'Home'),
  { command: ['bash', '-c', 'tailscale set --nickname=Home'] },
  'tailscale renames the selected connection in place'
)
assertDeepEqual(
  tailscale.renamePlan('dd30', 'dd11', 'Home'),
  { command: ['bash', '-c', "r=0; s=0; tailscale switch dd30 || r=$?; if (( r == 0 )); then tailscale set --nickname=Home || r=$?; fi; tailscale switch dd11 || s=$?; (( r == 0 )) && r=$s; exit $r"] },
  'tailscale renames another connection by switching there and back'
)
assertEqual(
  tailscale.renamePlan('dd30', 'dd11', "Dave's tailnet").command[2],
  "r=0; s=0; tailscale switch dd30 || r=$?; if (( r == 0 )); then tailscale set --nickname='Dave'\\''s tailnet' || r=$?; fi; tailscale switch dd11 || s=$?; (( r == 0 )) && r=$s; exit $r",
  'tailscale quotes nicknames that need shell escaping'
)
assertEqual(tailscale.renamePlan('dd11', 'dd11', '  '), null, 'tailscale refuses empty rename nicknames')
assertEqual(tailscale.renamePlan('', 'dd11', 'Home'), null, 'tailscale refuses renames without a profile id')
assertEqual(tailscale.renamePlan('dd30', '', 'Home'), null, 'tailscale refuses off-profile renames with no selected profile to return to')

// Run the generated scripts against a stubbed tailscale binary to prove the
// status contract: the first failure wins, restoration always runs.
const spawnSync = require('child_process').spawnSync
const stubFs = require('fs'), stubOs = require('os'), stubPath = require('path')
const stubDir = stubFs.mkdtempSync(stubPath.join(stubOs.tmpdir(), 'ts-stub-'))
stubFs.writeFileSync(stubPath.join(stubDir, 'tailscale'), [
  '#!/bin/bash',
  'echo "$1 $2" >> "$TS_LOG"',
  'case "$1 $2" in',
  '  "set --nickname=Fail") exit 23;;',
  '  "switch lost") exit 9;;',
  '  "switch backfail") exit 9;;',
  '  *) exit 0;;',
  'esac',
  ''
].join('\n'))
stubFs.chmodSync(stubPath.join(stubDir, 'tailscale'), 0o755)
const stubEnv = Object.assign({}, process.env, {
  PATH: stubDir + stubPath.delimiter + process.env.PATH,
  TS_LOG: stubPath.join(stubDir, 'calls.log')
})
function runPlan(plan) {
  stubFs.rmSync(stubEnv.TS_LOG, { force: true })
  const status = spawnSync(plan.command[0], plan.command.slice(1), { env: stubEnv, encoding: 'utf8' }).status
  return { status, calls: stubFs.readFileSync(stubEnv.TS_LOG, 'utf8') }
}
assertEqual(runPlan(tailscale.renamePlan('dd30', 'dd11', 'Good')).status, 0, 'tailscale rename script succeeds end to end')
assertEqual(runPlan(tailscale.renamePlan('dd30', 'dd11', 'Fail')).status, 23, 'rename failure survives a successful switch-back')
const lostRun = runPlan(tailscale.renamePlan('lost', 'dd11', 'Good'))
assertEqual(lostRun.status, 9, 'initial switch failure survives')
assert(lostRun.calls.includes('switch dd11'), 'switch-back still runs after a failed first switch')
const backfailRun = runPlan(tailscale.renamePlan('dd30', 'backfail', 'Good'))
assertEqual(backfailRun.status, 9, 'switch-back failure is reported when nothing else failed')
assert(backfailRun.calls.includes('switch backfail'), 'restoration attempt is the failed switch-back itself')
assertEqual(runPlan(tailscale.renamePlan('dd11', 'dd11', 'Fail')).status, 23, 'in-place rename failure is reported')

// A status poll that was already running when an account switch ended makes
// the refresh after the switch a no-op, and its own result is dropped as
// stale. Drive the service's real functions to prove another poll follows.
{
  const service = require('fs').readFileSync(path.join(root, 'shell/plugins/panels/tailscale/Service.qml'), 'utf8')
  const scoped = (args, body) => new Function('root', ...args, 'with (root) {' + body + '}')
  const refreshBody = scoped(['forceAccounts', 'fullPeers'], service.match(/function refreshStatusAndAccounts\(forceAccounts, fullPeers\) \{([\s\S]*?)\n  \}/)[1])
  const clearBody = scoped([], service.match(/function clearExitNodeStatus\(\) \{([\s\S]*?)\n  \}/)[1])
  const exitedBody = scoped(['exitCode'], service.match(/id: statusProcess[\s\S]*?onExited: function\(exitCode\) \{([\s\S]*?)\n    \}/)[1])

  function switchDuringPoll(peersWanted, switchStillRunning) {
    const idle = () => ({ running: true, command: [] })
    const state = {
      installed: true, refreshing: false, peersWanted, accounts: [{}], lastError: '', parsed: 0,
      _statusOutput: '', _statusError: '', _statusFullPeers: false, _pendingFullPeers: false,
      _accountEpoch: 0, _statusEpoch: 0, _lastAccountsRefreshMs: Date.now(),
      _mullvadExitNodesOutput: '', _mullvadExitNodesError: '', _accountsOutput: '', _accountsError: '',
      exitNodeOffline: true, exitNodeName: 'home', exitNodeId: 'nHome',
      statusProcess: { running: false, command: [] }, switchProcess: { running: false },
      mullvadExitNodesProcess: idle(), accountsProcess: idle(),
      statusStdout: { text: '{}' }, statusStderr: { text: '' },
      pollWatchdog: { running: true, start() {} },
      parseStatus() { state.parsed++ }, resetUnavailable() {},
      refreshStatusAndAccounts: (forceAccounts, fullPeers) => refreshBody(state, forceAccounts, fullPeers)
    }
    state.root = state

    state.refreshStatusAndAccounts(false, false)   // the periodic poll, account A
    const before = state.statusProcess.command
    state.switchProcess.running = true
    clearBody(state)                               // switch starts
    if (!switchStillRunning) {
      state.switchProcess.running = false
      clearBody(state)                             // switch ends
      state.refreshStatusAndAccounts()             // delayed refresh, skipped: poll still running
    }
    state.statusProcess.command = []
    state.statusProcess.running = false
    exitedBody(state, 0)                           // account A's answer arrives
    return { state, before }
  }

  const light = switchDuringPoll(false, false)
  assertEqual(light.state.parsed, 0, 'tailscale drops a light status read before an account switch')
  assert(light.state.statusProcess.running, 'tailscale polls again after dropping a light status from before a switch')
  assertDeepEqual(light.state.statusProcess.command, light.before, 'tailscale keeps the replacement poll light')
  assert(light.before.includes('--peers=false'), 'tailscale polls light while the panel is closed')

  const full = switchDuringPoll(true, false)
  assertEqual(full.state.parsed, 0, 'tailscale drops a full status read before an account switch')
  assert(full.state.statusProcess.running, 'tailscale polls again after dropping a full status from before a switch')
  assertDeepEqual(full.state.statusProcess.command, ['tailscale', 'status', '--json'], 'tailscale keeps the replacement poll full')

  const midSwitch = switchDuringPoll(false, true)
  assert(!midSwitch.state.statusProcess.running && midSwitch.state.parsed === 0, 'tailscale waits for the switch to end before polling again')

  // Renaming another account sits on that account while it runs, so the
  // notice must not clear an exit node then.
  const clearExitBody = scoped([], service.match(/function clearExitNode\(\) \{([\s\S]*?)\n  \}/)[1])
  function clearWhile(busy) {
    const state = {
      installed: true, running: true, exitNodeOffline: true, _exitNodeOutput: '', _exitNodeError: '',
      loginStarting: busy === 'login',
      switchProcess: { running: busy === 'switch' }, renameProcess: { running: busy === 'rename' }, exitNodeProcess: { running: false, command: [] }
    }
    clearExitBody(state)
    return state.exitNodeProcess
  }
  assertDeepEqual(clearWhile('').command, ['tailscale', 'set', '--exit-node='], 'tailscale stops using the offline exit node from its notice')
  assert(!clearWhile('rename').running, 'tailscale leaves the exit node alone while another account is being renamed')
  assert(!clearWhile('switch').running, 'tailscale leaves the exit node alone while switching accounts')
  assert(!clearWhile('login').running, 'tailscale leaves the exit node alone while a login is starting')

}

assertDeepEqual(tailscale.parseStatus('{'), { ok: false, unavailable: true, message: 'Status error', error: 'Failed to parse tailscale status' }, 'tailscale reports invalid status JSON')
assertDeepEqual(tailscale.parseAccounts('{'), { accounts: [], selectedAccountId: '', selectedAccountLabel: '' }, 'tailscale handles invalid account JSON')

const fs = require('fs')
const vm = require('vm')

// Verify Mullvad region search accepts typing "j" and "k" while Down/Up still move selection.
const panelQml = fs.readFileSync(path.join(root, 'shell/plugins/panels/tailscale/Panel.qml'), 'utf8')
const mullvadKeyBody = panelQml.match(/id: mullvadSearch[\s\S]*?Keys\.onPressed: function\(event\) \{([\s\S]*?)\n                \}/)[1]
const keyCtx = {
  moves: [],
  activated: 0,
  mullvadPickerOpen: true,
  Qt: { Key_Down: 1, Key_Up: 2, Key_Return: 3, Key_Enter: 4, Key_Escape: 5 },
  keyCatcher: { forceActiveFocus() {} },
  moveMullvadRegionCursor(d) { this.moves.push(d) },
  activateMullvadRegionCursor() { this.activated += 1 }
}
keyCtx.root = keyCtx
vm.runInNewContext(`function press(event) {${mullvadKeyBody}}`, keyCtx)

for (const ch of ['j', 'k']) {
  const ev = { key: 0, text: ch, accepted: false }
  keyCtx.press(ev)
  assert(!ev.accepted, `mullvad search lets "${ch}" reach the text field`)
}
assertDeepEqual(keyCtx.moves, [], 'typing j/k in mullvad search does not move region cursor')
const downEv = { key: 1, text: '', accepted: false }
keyCtx.press(downEv)
assert(downEv.accepted && keyCtx.moves[0] === 1, 'mullvad search still navigates regions with Down arrow')

// Verify clicking a peer row moves the cursor and opens the copy menu, and
// the shared copy popup is modal so outside clicks dismiss without reopening it.
const peerClickBody = panelQml.match(/component PeerRow:[\s\S]*?MouseArea \{[\s\S]*?onClicked: \{([\s\S]*?)\n      \}/)[1]
const peerCtx = {
  cursor: null,
  opened: 0,
  root: { setPeerCursor(i) { peerCtx.cursor = i } },
  peerRow: { rowIndex: 2, openCopyMenu() { peerCtx.opened += 1 } }
}
vm.runInNewContext(`function click() {${peerClickBody}}`, peerCtx)
peerCtx.click()
assertEqual(peerCtx.cursor, 2, 'clicking a peer row moves the peer cursor to that row')
assertEqual(peerCtx.opened, 1, 'clicking a peer row opens the copy menu')
const copyPopupBlock = panelQml.match(/id: sharedCopyPopup[\s\S]*?closePolicy:/)[0]
assert(/\bmodal:\s*true\b/.test(copyPopupBlock), 'sharedCopyPopup is modal so outside clicks do not pass through to peer rows')

// Verify the offline exit node notice sits right under the header in keyboard
// order and that Enter on it stops using the node.
{
  const navFn = panelQml.match(/function navSections\(\) \{[\s\S]*?\n  \}/)[0]
  const activateFn = panelQml.match(/function activateCursor\(\) \{[\s\S]*?\n  \}/)[0]
  function makeNavCtx(offline) {
    const ctx = {
      cleared: 0,
      showExitNodeNotice: offline, showConnections: true, showAccounts: true, showExitNodes: true, showPeers: false,
      focusSection: 'exitNodeNotice',
      tailscale: { installed: true, accountsAccessDenied: false, clearExitNode() { ctx.cleared += 1 }, toggleTailscale() {} },
      ensureCursor() { if (ctx.navSections().indexOf(ctx.focusSection) === -1) ctx.focusSection = 'header' }
    }
    vm.runInNewContext(`${navFn}\n${activateFn}`, ctx)
    return ctx
  }
  const offlineNav = makeNavCtx(true)
  assertDeepEqual(offlineNav.navSections().slice(0, 3), ['header', 'exitNodeNotice', 'addAccount'], 'tailscale puts the offline exit node notice right under the header')
  offlineNav.activateCursor()
  assertEqual(offlineNav.cleared, 1, 'tailscale Enter on the offline exit node notice stops using the node')
  const onlineNav = makeNavCtx(false)
  assert(onlineNav.navSections().indexOf('exitNodeNotice') === -1, 'tailscale skips the exit node notice while the node is online')
  onlineNav.activateCursor()
  assertEqual(onlineNav.cleared, 0, 'tailscale does not clear the exit node from a hidden notice')
}

// Verify closed background polls skip Mullvad exit-node and account list subprocesses,
// and authorizeTailscaleOperator rejects malformed usernames.
const serviceQml = fs.readFileSync(path.join(root, 'shell/plugins/panels/tailscale/Service.qml'), 'utf8')
const refreshFn = serviceQml.match(/function refreshStatusAndAccounts\(forceAccounts, fullPeers\) \{[\s\S]*?\n  \}/)[0]
const authFn = serviceQml.match(/function authorizeTailscaleOperator\(\) \{[\s\S]*?\n  \}/)[0]

function makeServiceCtx(overrides) {
  const ctx = Object.assign({
    installed: true,
    peersWanted: false,
    accounts: [],
    _statusOutput: '', _statusError: '', refreshing: false,
    _statusFullPeers: false, _pendingFullPeers: false, _accountEpoch: 0, _statusEpoch: 0,
    _mullvadExitNodesOutput: '', _mullvadExitNodesError: '',
    _accountsOutput: '', _accountsError: '', _lastAccountsRefreshMs: 0,
    _operatorOutput: '', _operatorError: '', actionStatus: '',
    userName: 'dhh',
    I18n: { t: k => k },
    statusProcess: { running: false, command: [] },
    mullvadExitNodesProcess: { running: false, command: [] },
    accountsProcess: { running: false, command: [] },
    operatorProcess: { running: false, command: [] },
    pollWatchdog: { running: false, start() { this.running = true } }
  }, overrides)
  vm.runInNewContext(`${refreshFn}\n${authFn}`, ctx)
  return ctx
}

const idleCtx = makeServiceCtx({ peersWanted: false })
idleCtx.refreshStatusAndAccounts(false, false)
assert(idleCtx.statusProcess.running && idleCtx.statusProcess.command.includes('--peers=false'), 'idle tailscale poll runs light status')
assert(!idleCtx.mullvadExitNodesProcess.running, 'idle tailscale poll skips exit-node list while panel is closed')
assert(!idleCtx.accountsProcess.running, 'idle tailscale poll skips account list while panel is closed')

const openCtx = makeServiceCtx({ peersWanted: true })
openCtx.refreshStatusAndAccounts(false, false)
assert(openCtx.statusProcess.running && !openCtx.statusProcess.command.includes('--peers=false'), 'open tailscale panel polls full peers')
assert(openCtx.mullvadExitNodesProcess.running, 'open tailscale panel fetches Mullvad exit nodes')
assert(openCtx.accountsProcess.running, 'open tailscale panel fetches account list')

const badUserCtx = makeServiceCtx({ userName: '--evil=1' })
badUserCtx.authorizeTailscaleOperator()
assert(!badUserCtx.operatorProcess.running, 'tailscale operator auth rejects malformed username')
const goodUserCtx = makeServiceCtx({ userName: 'alice_1' })
goodUserCtx.authorizeTailscaleOperator()
assertDeepEqual(goodUserCtx.operatorProcess.command, ['pkexec', 'tailscale', 'set', '--operator=alice_1'], 'tailscale operator auth accepts valid username')

// Verify addAccount launches pkexec login, handles dismissed polkit prompts
// silently, avoids reopening URLs on exit 0, and never falls back to stale URLs.
const addFn = serviceQml.match(/function addAccount\(\) \{[\s\S]*?\n  \}/)[0]
const openUrlFn = serviceQml.match(/function openAuthUrlFrom\(text, allowFallback\) \{[\s\S]*?\n  \}/)[0]
const loginExitedBody = serviceQml.match(/id: loginProcess[\s\S]*?onExited: function\(exitCode\) \{([\s\S]*?)\n    \}/)[1]
function makeLoginCtx(overrides) {
  const openedUrls = []
  const ctx = Object.assign({
    installed: true,
    accountActionBusy: false,
    accounts: [],
    accountsAccessDenied: false,
    running: false,
    needsLogin: false,
    authUrl: '',
    userName: 'dhh',
    _desired: -1,
    _loginOutput: '',
    _loginError: '',
    _addingAccount: false,
    _addAccountPrivate: false,
    _loginInProgress: false,
    _loginUrlOpened: false,
    _preLoginAuthUrl: '',
    _lastAccountsRefreshMs: 999999,
    actionStatus: '',
    lastError: '',
    openedUrls,
    refreshed: 0,
    exitNoticeCleared: 0,
    clearExitNodeStatus() { ctx.exitNoticeCleared += 1 },
    Model: tailscale,
    I18n: { t: k => k },
    Util: { execArgv: argv => openedUrls.push(argv) },
    elideStatus: s => String(s || '').trim(),
    loginProcess: { running: false, command: [] },
    loginTimeoutTimer: { stop() {} },
    actionStatusTimer: { restart() {} },
    delayedRefresh: { restart() { ctx.refreshed += 1 } }
  }, overrides)
  ctx.root = ctx
  vm.runInNewContext(`${addFn}\n${openUrlFn}\nfunction onLoginExited(exitCode) {${loginExitedBody}}`, ctx)
  return ctx
}

const addCtx = makeLoginCtx({ accounts: [{ id: 'eb10', selected: true }] })
addCtx.addAccount()
assert(addCtx.loginProcess.running && addCtx._addingAccount && addCtx._loginInProgress, 'addAccount starts privileged login process')
assert(addCtx._addAccountPrivate, 'adding another account uses a private browser window so existing Tailscale cookies are not reused')
assertDeepEqual(
  addCtx.loginProcess.command,
  ['pkexec', 'tailscale', 'login', '--operator=dhh', '--accept-routes', '--timeout=5m'],
  'addAccount runs pkexec tailscale login with operator flag'
)
addCtx.openAuthUrlFrom('https://login.tailscale.com/a/new-acct', false)
assertDeepEqual(
  addCtx.openedUrls,
  [['omarchy-launch-browser', '--private', 'https://login.tailscale.com/a/new-acct']],
  'adding another account opens the login URL in a private browser window'
)

const firstAddCtx = makeLoginCtx()
firstAddCtx.addAccount()
assert(!firstAddCtx._addAccountPrivate, 'adding the first account uses the normal browser window')
firstAddCtx.openAuthUrlFrom('https://login.tailscale.com/a/first-acct', false)
assertDeepEqual(
  firstAddCtx.openedUrls,
  [['omarchy-launch-browser', 'https://login.tailscale.com/a/first-acct']],
  'adding the first account opens the login URL in the normal browser window'
)

const cancelCtx = makeLoginCtx({ _addingAccount: true, _loginInProgress: true, actionStatus: 'tailscale.addingAccount' })
cancelCtx.onLoginExited(126)
assertEqual(cancelCtx.lastError, '', 'dismissed polkit dialog on addAccount does not set an error')
assertEqual(cancelCtx.actionStatus, '', 'dismissed polkit dialog clears actionStatus')
assertEqual(cancelCtx.openedUrls.length, 0, 'dismissed polkit dialog does not open a browser')

const failCtx = makeLoginCtx({ _addingAccount: true, _loginInProgress: true, authUrl: 'https://login.tailscale.com/a/stale' })
failCtx.onLoginExited(127)
assertEqual(failCtx.openedUrls.length, 0, 'failed addAccount does not fall back to a stale authUrl')
assertEqual(failCtx.lastError, 'tailscale.addAccountFailed', 'failed addAccount reports an error')

const okCtx = makeLoginCtx({
  _addingAccount: true,
  _loginUrlOpened: false,
  _loginError: 'To authenticate, visit:\n\thttps://login.tailscale.com/a/already-done\n'
})
okCtx.onLoginExited(0)
assertEqual(okCtx.openedUrls.length, 0, 'completed addAccount does not reopen the login URL on exit 0')
assertEqual(okCtx._lastAccountsRefreshMs, 0, 'completed addAccount invalidates the accounts cache')
assertEqual(okCtx.refreshed, 1, 'completed addAccount schedules a refresh')
assertEqual(okCtx.exitNoticeCleared, 1, 'completed addAccount drops the previous account\'s offline exit node notice')
const plainLoginCtx = makeLoginCtx({ _loginInProgress: true })
plainLoginCtx.onLoginExited(0)
assertEqual(plainLoginCtx.exitNoticeCleared, 0, 'a plain login keeps the offline exit node notice')

const reopenCtx = makeLoginCtx({
  loginProcess: { running: true, command: [] },
  _loginUrlOpened: true,
  needsLogin: true,
  authUrl: 'https://login.tailscale.com/a/pending'
})
reopenCtx.addAccount()
assertDeepEqual(reopenCtx.openedUrls, [['omarchy-launch-browser', 'https://login.tailscale.com/a/pending']], 'clicking addAccount while a login URL is pending reopens the browser')
JS

send_dir=$(mktemp -d)
cleanup_send_dir() { rm -rf "$send_dir"; }
trap cleanup_send_dir EXIT

mkdir -p "$send_dir/bin"
echo "#!/bin/bash" >"$send_dir/bin/omarchy-notification-send"

cat >"$send_dir/bin/omarchy-file-select" <<SH
#!/bin/bash
: >"$send_dir/chooser.called"
SH

chmod +x "$send_dir/bin/omarchy-notification-send" "$send_dir/bin/omarchy-file-select"

send_status=0
OMARCHY_PATH="$ROOT" HOME="$send_dir" PATH="$send_dir/bin:$ROOT/bin" \
  "$ROOT/bin/omarchy-tailscale-send" dhh-fd.tailnet.ts.net || send_status=$?

(( send_status == 1 )) || fail "tailscale send exits 1 when tailscale CLI is missing" "exit=$send_status"
[[ ! -e $send_dir/chooser.called ]] || fail "tailscale send skips the file chooser when tailscale CLI is missing"
pass "tailscale send refuses cleanly when the tailscale CLI is missing"
