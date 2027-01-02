#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const polkit = requireFromRoot('shell/plugins/polkit/PolkitModel.js')
const fs = require('fs')
const vm = require('vm')

assert(polkit.promptLooksFingerprint('Swipe your finger'), 'polkit detects fingerprint prompts')
assert(polkit.promptLooksFingerprint('fprintd verification'), 'polkit detects fprint prompts')
assert(!polkit.promptLooksFingerprint('Password:'), 'polkit ignores password prompts')

assertEqual(
  polkit.authorizationLabel("Authentication is needed to run `/usr/bin/true' as the super user"),
  'Authorize running command',
  'polkit uses a heading for standard pkexec prompts while the command goes on line two'
)
assertEqual(
  polkit.authorizationLabel("Authentication is needed to run `/usr/bin/true' as the super user", undefined, 'Claude'),
  'Authorize Claude to run command',
  'polkit names the agent in the heading for pkexec prompts'
)
assertEqual(
  polkit.authorizationLabel("Authentication is needed to run `/usr/bin/true' as the super user", undefined, ''),
  'Authorize running command',
  'polkit falls back when no agent name is given'
)
assertEqual(
  polkit.authorizationLabel('Authentication is required to format Crucial X10 Pro (/dev/sda)'),
  'Authorize formatting of Crucial X10 Pro (/dev/sda)',
  'polkit says which drive udisks is formatting'
)
assertEqual(
  polkit.authorizationLabel('Authentication is required to change system settings'),
  'Authentication is required to change system settings',
  'polkit preserves custom authorization messages'
)
assertEqual(
  polkit.authorizationLabel('Set up fingerprint authentication', key => key === 'fingerprint.authorize' ? 'Opsæt fingeraftryksgodkendelse' : key),
  'Opsæt fingeraftryksgodkendelse',
  'polkit translates the fingerprint setup policy message through the shell catalog'
)
assertEqual(
  polkit.authorizationLabel('Change how your disk is locked', key => key === 'disklock.authorize' ? 'Skift disklås' : key),
  'Skift disklås',
  'polkit translates the disk lock policy message through the shell catalog'
)
assertEqual(
  polkit.promptProgram('Set up fingerprint authentication'),
  '',
  'fingerprint setup policy message hides the command line'
)
const multilineSh = "Authentication is needed to run `/usr/bin/sh -c\nfor f in /sys/device ... [ -w \"$f\" ] && echo 1 > \"$f\"\ndone\n' as the super user"
assertEqual(
  polkit.authorizationLabel(multilineSh),
  'Authorize running command',
  'polkit keeps a single-line heading for multi-line pkexec commands'
)
assertEqual(
  polkit.authorizationLabel(multilineSh, undefined, 'Antigravity'),
  'Authorize Antigravity to run command',
  'polkit names the agent in the heading for multi-line pkexec commands'
)
assertEqual(
  polkit.authorizationLabel("Authentication is required\nto update\tfirmware\n"),
  'Authentication is required to update firmware',
  'polkit collapses embedded newlines in custom authorization messages'
)
assertEqual(
  polkit.promptProgram(multilineSh),
  "/usr/bin/sh -c\nfor f in /sys/device ... [ -w \"$f\" ] && echo 1 > \"$f\"\ndone\n",
  'promptProgram preserves raw newlines so requester matching stays exact'
)

// A command that knows what its pkexec is for labels the prompt for that
// program once, within its minute; any other prompt keeps its own.
const pacman = "Authentication is needed to run `/usr/bin/pacman' as the super user"
const expected = { program: '/usr/bin/pacman', label: 'Authorize installing ChatGPT Desktop', until: 1000 }
assertEqual(polkit.expectedLabel(pacman, expected, 500), 'Authorize installing ChatGPT Desktop', 'a prompt for the program a command expected says what it asked')
assertEqual(polkit.expectedLabel("Authentication is needed to run `/usr/bin/true' as the super user", expected, 500), '', 'a prompt for another program keeps its own label')
assertEqual(polkit.expectedLabel('Authentication is required to change system settings', expected, 500), '', 'a prompt that names no program keeps its own label')
assertEqual(polkit.expectedLabel(pacman, expected, 1001), '', 'a label not used within its minute is dropped')
assertEqual(polkit.expectedLabel(pacman, null, 500), '', 'with nothing expected a prompt keeps its own label')
const longLine = '/usr/bin/pacman -S --noconfirm valkey redis-cli sidekiq-dashboard postgresql-libs'
const cutPrompt = "Authentication is needed to run `" + longLine.slice(0, 38) + ' ... ' + longLine.slice(-37) + "' as the super user"
assertEqual(polkit.expectedLabel(cutPrompt, { program: longLine, label: 'Claude needs to install Valkey', until: 1000 }, 500), 'Claude needs to install Valkey', 'a long command line expected whole matches the prompt that cuts it')
assertEqual(polkit.expectedLabel("Authentication is needed to run `/usr/bin/pacman -S valkey' as the super user", { program: 'pacman -S valkey', label: 'Install Valkey', until: 1000 }, 500), 'Install Valkey', 'a bare program name matches the resolved path in the prompt')
assertEqual(polkit.expectedLabel("Authentication is needed to run `/usr/bin/unpacman -S valkey' as the super user", { program: 'pacman -S valkey', label: 'Install Valkey', until: 1000 }, 500), '', 'a bare program name does not match a different program suffix')
assertEqual(polkit.expectedLabel("Authentication is needed to run `/usr/bin/echo /usr/bin/pacman -S valkey' as the super user", { program: 'pacman -S valkey', label: 'Install Valkey', until: 1000 }, 500), '', 'a bare program name does not match when appearing inside arguments')
const longExe = '/usr/share/omarchy/bin/omarchy-setup-security-fingerprint-enroll enroll right-index-finger'
const cutExePrompt = "Authentication is needed to run `" + longExe.slice(0, 38) + ' ... ' + longExe.slice(-37) + "' as the super user"
assertEqual(
  polkit.expectedLabel(cutExePrompt, { program: 'omarchy-setup-security-fingerprint-enroll enroll right-index-finger', label: 'Set up fingerprint authentication', until: 1000 }, 500),
  'Set up fingerprint authentication',
  'a bare program name matches even when pkexec cuts inside the executable name'
)
const badPrefixExe = '/usr/share/omarchy/bin/unomarchy-setup-security-fingerprint-enroll enroll right-index-finger'
const cutBadPrefixPrompt = "Authentication is needed to run `" + badPrefixExe.slice(0, 38) + ' ... ' + badPrefixExe.slice(-37) + "' as the super user"
assertEqual(
  polkit.expectedLabel(cutBadPrefixPrompt, { program: 'omarchy-setup-security-fingerprint-enroll enroll right-index-finger', label: 'Set up fingerprint authentication', until: 1000 }, 500),
  '',
  'a bare program name cut inside the executable still rejects a different program prefix'
)
assertEqual(polkit.promptProgram(pacman), '/usr/bin/pacman', 'a pkexec prompt names the program it runs, which a label never hides')
assertEqual(polkit.promptProgram("Authentication is needed to run `/usr/bin/sh -c echo it's' as the super user"), "/usr/bin/sh -c echo it's", 'a command line holding a quote is read up to the quote that closes it')
assertEqual(JSON.stringify(polkit.parseRequester('claude\tClaude\t0\n')), JSON.stringify({ mark: 'claude', name: 'Claude', light: false }), 'parseRequester reads mark, display name, and light flag')
assertEqual(JSON.stringify(polkit.parseRequester('codex\tCodex\t1\n')), JSON.stringify({ mark: 'codex', name: 'Codex', light: true }), 'parseRequester preserves the light-variant flag')
assertEqual(polkit.parseRequester('../../x\tBad\t0'), null, 'a mark is a file name in the agents plugin, never a path')
assertEqual(polkit.parseRequester(''), null, 'empty requester output yields null')

const aliceId = { id: 1000, string: 'alice', displayName: 'Alice', isGroup: false }
const bobId = { id: 1001, string: 'bob', displayName: 'Bob', isGroup: false }
const wheelGroup = { id: 998, string: 'bob', displayName: 'bob', isGroup: true }
assertEqual(polkit.preferredIdentity([aliceId, bobId], 'bob'), bobId, 'polkit selects the signed-in administrator over an earlier wheel member')
assertEqual(polkit.preferredIdentity([aliceId, bobId], 'alice'), aliceId, 'polkit selects the first admin when they are signed in')
assertEqual(polkit.preferredIdentity([aliceId, bobId], 'colt'), null, 'polkit returns null when the signed-in user is not among offered identities')
assertEqual(polkit.preferredIdentity([wheelGroup, aliceId], 'bob'), null, 'polkit ignores group identities when matching the signed-in user')

assert(
  polkit.fingerprintConfiguredFromPamConfig(`
# comment
auth sufficient pam_fprintd.so
auth include system-auth
`),
  'polkit detects fingerprint in a PAM config'
)
assert(
  polkit.fingerprintConfiguredFromPamConfig(`
auth [success=1 default=ignore] pam_exec.so quiet /usr/bin/omarchy-hw-laptop-closed
auth sufficient pam_fprintd.so
auth required pam_unix.so
`),
  'polkit detects fingerprint even behind a clamshell gate'
)
assert(
  !polkit.fingerprintConfiguredFromPamConfig(`
account include system-auth
auth include system-auth
auth required pam_unix.so
`),
  'polkit reports no fingerprint when pam_fprintd is absent'
)

// Exercise the production private store with observable lock-state producers.
// A clone id must work too; this boundary cannot depend on the built-in id.
const store = vm.createContext({})
vm.runInContext(fs.readFileSync(path.join(root, 'shell/services/AuthServiceStore.js'), 'utf8'), store)
function lockSource(blocked) {
  const listeners = new Set()
  const signal = { connect(fn) { listeners.add(fn) }, disconnect(fn) { listeners.delete(fn) } }
  return {
    lockRequested: false,
    strandedLock: false,
    strandedLockResolved: !blocked,
    currentlyLocked() { return this.lockRequested },
    lockRequestedChanged: signal,
    lockedChanged: signal,
    strandedLockChanged: signal,
    strandedLockResolvedChanged: signal,
    setBlocked(value) {
      this.strandedLockResolved = true
      this.lockRequested = value
      for (const fn of listeners) fn()
    },
    destroy() {}
  }
}
const agent = { authenticationBlocked: true, destroy() {} }
const lock = lockSource(true)
store.put('custom.polkit', agent)
assert(agent.authenticationBlocked, 'Polkit fails closed before a lock service is available')
store.put('custom.lock', lock)
assert(agent.authenticationBlocked, 'Polkit stays blocked while startup lock discovery is unresolved')
lock.setBlocked(false)
assert(!agent.authenticationBlocked, 'Polkit opens after lock discovery confirms an unlocked session')
lock.setBlocked(true)
assert(agent.authenticationBlocked, 'locking immediately blocks an existing Polkit agent')
const queuedAgent = { authenticationBlocked: true, destroy() {} }
store.put('other.polkit', queuedAgent)
assert(queuedAgent.authenticationBlocked, 'an agent loaded during locking starts blocked')
lock.setBlocked(false)
assert(!agent.authenticationBlocked && !queuedAgent.authenticationBlocked, 'unlock reopens all retained agents')
const otherLock = lockSource(true)
store.put('other.lock', otherLock)
assert(agent.authenticationBlocked, 'any retained locked service keeps authorization blocked')
store.destroy('other.lock')
assert(!agent.authenticationBlocked, 'removing a second lock preserves the remaining unlocked state')
store.destroy('custom.lock')
assert(agent.authenticationBlocked && queuedAgent.authenticationBlocked, 'losing the lock service fails closed')
lock.setBlocked(false)
assert(agent.authenticationBlocked, 'a removed lock cannot reopen authorization through a stale signal')
const replacement = lockSource(true)
store.put('custom.lock', replacement)
store.put('custom.lock', lockSource(false))
replacement.setBlocked(true)
assert(!agent.authenticationBlocked, 'replacing a lock disconnects the old state producer')

// Auth completion, drive unlock completion, and Escape must drop the
// exclusive-focus overlay immediately instead of holding it behind a timer.
const gateSource = fs.readFileSync(path.join(root, 'shell/plugins/polkit/AuthenticationGate.qml'), 'utf8')
const agentSource = fs.readFileSync(path.join(root, 'shell/plugins/polkit/PolkitAgent.qml'), 'utf8')
const dialogExpr = agentSource.match(/readonly property bool dialogVisible:\s*([^\n]+)/)[1]
const labelProgramExpr = agentSource.match(/readonly property string labelProgram:\s*([^\n]+)/)[1]
const extractFn = (name, source = agentSource) => {
  const m = source.match(new RegExp(`^( *)function ${name}\\([^)]*\\)\\s*\\{([\\s\\S]*?)\\n\\1\\}`, 'm'))
  if (!m) throw new Error('missing function ' + name)
  return m[0]
}
const activeHandler = agentSource.match(/onIsActiveChanged:\s*\{([\s\S]*?)\n    \}/)[1]
const rejectedHandler = agentSource.match(/onRejected:\s*\{([\s\S]*?)\n    \}/)[1]
const failedBody = agentSource.match(/function onAuthenticationFailed\(\)\s*\{([\s\S]*?)\n    \}/)[0]
const succeededBody = agentSource.match(/function onAuthenticationSucceeded\(\)\s*\{([\s\S]*?)\n    \}/)[0]
const cancelledBody = agentSource.match(/function onAuthenticationRequestCancelled\(\)\s*\{([\s\S]*?)\n    \}/)[0]

const makeScope = () => {
  let cancelled = 0
  let failures = 0
  const scope = {
    me: 'alice',
    polkitAgent: { isActive: true, flow: { message: '', identities: [], selectedIdentity: null, cancelAuthenticationRequest: () => { cancelled += 1 } } },
    authenticationBlocked: false,
    get blocked() { return this.authenticationBlocked },
    get flow() { return this.polkitAgent.flow },
    activeFlow: null,
    dismissed: false,
    switchingIdentity: false,
    requesterTimeout: { stop: () => {}, restart: () => {} },
    driveDevice: '',
    driveLabel: '',
    driveQueue: [],
    askpassRunId: '',
    askpassReqId: '',
    pendingAskpass: null,
    parkedAskpass: null,
    dismissedAskpass: null,
    askpassVerify: { running: false, runId: '', reqId: '', isRetry: false, command: [] },
    askpassDeliver: { running: false, secret: '', runId: '', reqId: '', cancelled: false, stdinEnabled: false, command: [] },
    execCalls: [],
    Util: { execArgv: argv => { scope.execCalls.push(argv) } },
    Quickshell: { env: () => '/usr/share/omarchy' },
    submitted: true,
    cancelRevealed: false,
    pointerGate: { reset: () => {} },
    currentMessage: 'auth',
    currentLabel: 'label',
    currentAgent: { mark: 'claude', name: 'Claude', light: false },
    requesterPending: false,
    requestSerial: 0,
    expected: null,
    PolkitModel: polkit,
    findRequester: () => {},
    currentPrompt: 'Password:',
    currentSupplementary: '',
    responseRequired: true,
    responseVisible: false,
    failed: false,
    errorFlash: false,
    passwordInput: { text: 'secret' },
    I18n: { t: key => key === 'polkit.unlockDrive' ? 'Unlock %1' : key },
    refreshLidState: () => {},
    triggerFailureFeedback: () => { failures += 1 },
    refocus: () => {},
    Qt: { callLater: () => {} },
    get cancelledCount() { return cancelled },
    get failureCount() { return failures },
  }
  scope.root = scope
  vm.createContext(scope)
  vm.runInContext([
    extractFn('authorizationLabel'),
    extractFn('hideCancel'),
    extractFn('clearRequester'),
    extractFn('resetSnapshot'),
    extractFn('syncFromFlow'),
    extractFn('nextDrive'),
    extractFn('resumeNextPrompt'),
    extractFn('sendAskpassFail'),
    extractFn('validAskpassToken'),
    extractFn('beginAskpass'),
    extractFn('startAskpassVerify'),
    extractFn('activateVerifiedAskpass'),
    extractFn('cancelBlockedAskpass'),
    extractFn('finishAskpass'),
    extractFn('beginDrive'),
    extractFn('driveChecked'),
    extractFn('dismissPolkit'),
    extractFn('pending', gateSource),
    extractFn('rejectBlockedRequest', gateSource),
    `function rejected() { ${rejectedHandler} }`,
    extractFn('beginFlow'),
    extractFn('cancelRequest'),
    failedBody,
    succeededBody,
    cancelledBody,
    `function onAgentActiveChanged(isActive) { ${activeHandler} }`,
  ].join('\n'), scope)
  scope.isDialogVisible = () => vm.runInContext(`(${dialogExpr})`, scope)
  scope.getLabelProgram = () => vm.runInContext(`(${labelProgramExpr})`, scope)
  return scope
}

{
  const s = makeScope()
  assert(s.isDialogVisible(), 'polkit dialog is visible while active')
  s.cancelRequest()
  assert(!s.isDialogVisible(), 'cancelling polkit hides the overlay immediately even while polkitd is still active')
  assertEqual(s.cancelledCount, 1, 'cancelling polkit forwards cancellation to the flow')
  s.beginFlow()
  assert(s.isDialogVisible(), 'a subsequent polkit request shows the dialog again')
}
{
  // Quickshell's setSelectedIdentity cancels the initial PAM session, which
  // synchronously emits authenticationFailed; beginFlow must suppress that
  // false error flash while still flashing on real failures afterward.
  const s = makeScope()
  s.me = 'bob'
  let chosen = aliceId
  s.polkitAgent.flow = {
    message: '',
    identities: [aliceId, bobId],
    get selectedIdentity() { return chosen },
    set selectedIdentity(v) {
      if (chosen !== v) {
        chosen = v
        s.onAuthenticationFailed()
      }
    },
    cancelAuthenticationRequest: () => {},
  }
  s.beginFlow()
  assertEqual(s.polkitAgent.flow.selectedIdentity, bobId, 'beginFlow switches selectedIdentity from an earlier wheel admin to the signed-in admin')
  assertEqual(s.failureCount, 0, 'switching identity suppresses synchronous authenticationFailed flash')
  s.onAuthenticationFailed()
  assertEqual(s.failureCount, 1, 'real authentication failures still trigger feedback after identity switch')
}
{
  const s = makeScope()
  s.authenticationBlocked = true
  s.beginFlow()
  assertEqual(s.cancelledCount, 1, 'a blocked flow is cancelled before taking the card')
  assertEqual(s.passwordInput.text, '', 'rejection clears credentials')
  s.authenticationBlocked = false
  assert(!s.isDialogVisible(), 'unlock cannot reveal a rejected request still tearing down')
}
{
  const s = makeScope()
  s.beginDrive('/dev/sdb1', 'Backup')
  s.authenticationBlocked = true
  s.beginFlow()
  assertEqual(s.cancelledCount, 1, 'a drive prompt cannot admit a blocked Polkit request')
  assertEqual(s.currentLabel, 'Unlock Backup', 'a rejected Polkit request leaves the independent drive prompt intact')
}
{
  // Quickshell sets isActive before emitting authenticationRequestStarted;
  // syncing on isActive must not consume expected before beginFlow takes it.
  const s = makeScope()
  s.currentLabel = ''
  s.polkitAgent.flow.message = pacman
  s.expected = { program: '/usr/bin/pacman', label: 'Install Valkey', until: Date.now() + 60000 }
  s.onAgentActiveChanged(true)
  s.beginFlow()
  assertEqual(s.currentLabel, 'Install Valkey', 'beginFlow preserves an expected label even after isActive fires first')
  assertEqual(s.expected, null, 'consuming an expected label clears it for subsequent requests')
}
{
  const s = makeScope()
  s.onAuthenticationSucceeded()
  assert(!s.isDialogVisible(), 'successful polkit auth hides the overlay immediately')
}
{
  const s = makeScope()
  s.onAuthenticationRequestCancelled()
  assert(!s.isDialogVisible(), 'remote polkit cancellation hides the overlay immediately')
}
{
  // Completing polkit with a queued drive advances to the drive prompt right
  // away and keeps it intact when polkitd finishes tearing down its flow.
  const s = makeScope()
  s.driveQueue = [{ device: '/dev/sdb1', label: 'Backup' }]
  s.cancelRequest()
  assert(s.isDialogVisible(), 'queued drive takes over immediately after polkit is cancelled')
  assertEqual(s.driveDevice, '/dev/sdb1', 'queued drive becomes active right away')
  s.onAuthenticationRequestCancelled()
  s.polkitAgent.isActive = false
  s.onAgentActiveChanged(false)
  assertEqual(s.driveDevice, '/dev/sdb1', 'delayed polkit teardown does not clear the active drive prompt')
  assertEqual(s.currentLabel, 'Unlock Backup', 'delayed polkit teardown preserves the drive label')
  s.driveChecked('/dev/sdb1', 0, '')
  assert(!s.isDialogVisible(), 'successful drive unlock hides the overlay immediately')
}
{
  // Update askpass verifies before opening the card, shakes on retry, parks
  // across unrelated Polkit prompts, cancels immediately on session lock,
  // hides on finish/cancel, and rejects malformed tokens.
  const s = makeScope()
  s.polkitAgent.isActive = false
  let failFlashes = 0
  s.triggerFailureFeedback = () => { failFlashes++ }
  assertEqual(s.beginAskpass('../bad', 'req1', false), 'invalid', 'askpass rejects path-traversal run IDs')
  assertEqual(s.beginAskpass('run-1', 'req-1', false), 'ok', 'askpass accepts valid tokens and queues verification')
  assertEqual(s.beginAskpass('run-1', 'req-1', false), 'ok', 're-sending a pending askpass request is idempotent')
  assert(!s.isDialogVisible(), 'askpass does not show the dialog before peer verification succeeds')
  s.pendingAskpass = null
  s.askpassVerify.running = false
  s.activateVerifiedAskpass({ runId: 'run-1', reqId: 'req-1', isRetry: false })
  assert(s.isDialogVisible(), 'verified askpass makes the polkit overlay visible')
  assertEqual(s.currentLabel, 'update.authPrompt', 'askpass sets the update authorization heading')
  s.passwordInput.text = 'partial-pass'
  assertEqual(s.beginAskpass('run-1', 'req-1', false), 'ok', 're-sending an active askpass request returns ok')
  assertEqual(s.passwordInput.text, 'partial-pass', 'idempotent askpass recheck preserves typed password')
  assertEqual(s.pendingAskpass, null, 'idempotent askpass recheck does not restart verification')
  assertEqual(s.askpassVerify.running, false, 'idempotent askpass recheck does not start verify process')
  s.activateVerifiedAskpass({ runId: 'run-1', reqId: 'req-2', isRetry: true })
  assertEqual(failFlashes, 1, 'askpass retry triggers shake/error feedback')

  // Unrelated Polkit flow parks active askpass instead of cancelling it, then resumes it.
  s.execCalls.length = 0
  s.polkitAgent.isActive = true
  s.beginFlow()
  assertEqual(s.askpassReqId, '', 'polkit flow takes the card from askpass')
  assertEqual(s.parkedAskpass && s.parkedAskpass.reqId, 'req-2', 'polkit flow parks active askpass instead of cancelling it')
  assertEqual(s.beginAskpass('run-1', 'req-2', true), 'ok', 're-sending a parked askpass request is idempotent')
  assertEqual(s.pendingAskpass, null, 'idempotent recheck leaves a parked askpass parked')
  assertEqual(s.execCalls.length, 0, 'unrelated polkit flow does not cancel askpass')
  s.onAuthenticationSucceeded()
  assertEqual(s.askpassReqId, 'req-2', 'askpass resumes automatically once unrelated polkit flow finishes')
  assert(s.isDialogVisible(), 'resumed askpass makes the overlay visible again')

  // Session lock cancels active, parked, and queued-delivery askpass immediately and unlock never reopens it.
  s.passwordInput.text = 'typed-secret'
  s.askpassDeliver.secret = 'queued-secret'
  s.askpassDeliver.runId = 'run-1'
  s.askpassDeliver.reqId = 'req-2'
  s.askpassDeliver.running = true
  s.authenticationBlocked = true
  s.cancelBlockedAskpass()
  assertEqual(s.askpassReqId, '', 'locking clears active askpass')
  assertEqual(s.passwordInput.text, '', 'locking clears any typed password')
  assertEqual(s.askpassDeliver.secret, '', 'locking clears queued askpass delivery secret')
  assertEqual(s.askpassDeliver.running, false, 'locking cancels pending askpass delivery process')
  assert(s.execCalls.some(a => a.includes('--fail') && a.includes('blocked')), 'locking signals askpass helper with blocked failure')
  s.authenticationBlocked = false
  assert(!s.isDialogVisible(), 'unlocking never reopens a lock-cancelled askpass prompt')

  s.activateVerifiedAskpass({ runId: 'run-1', reqId: 'req-3', isRetry: false })
  s.finishAskpass('run-1')
  assert(!s.isDialogVisible(), 'finishAskpass dismisses the overlay immediately')
  s.activateVerifiedAskpass({ runId: 'run-1', reqId: 'req-4', isRetry: false })
  s.cancelRequest()
  assert(!s.isDialogVisible(), 'cancelling askpass dismisses the overlay immediately')
  assertEqual(s.beginAskpass('run-1', 'req-4', false), 'cancelled', 'recheck right after cancel returns cancelled instead of reopening the card')
  assertEqual(s.pendingAskpass, null, 'recheck after cancel does not start verification')
  const restarted = makeScope()
  restarted.polkitAgent.isActive = false
  assertEqual(restarted.beginAskpass('run-1', 'req-4', false), 'ok', 'a restarted shell re-accepts an in-flight askpass request')
  assertEqual(restarted.pendingAskpass && restarted.pendingAskpass.reqId, 'req-4', 'a restarted shell queues verification for the re-sent askpass request')
}
{
  // Multi-line labels and commands collapse to a single line in the pill,
  // and whitespace-only messages fall back to the default prompt.
  const s = makeScope()
  s.currentLabel = 'Apply\nGPU   workaround'
  s.currentMessage = multilineSh
  assertEqual(s.authorizationLabel(multilineSh), 'Apply GPU workaround', 'agent authorizationLabel flattens multi-line custom labels')
  assertEqual(
    s.getLabelProgram(),
    '/usr/bin/sh -c for f in /sys/device ... [ -w "$f" ] && echo 1 > "$f" done',
    'agent labelProgram flattens multi-line commands for display'
  )
  s.currentLabel = ''
  assertEqual(
    s.getLabelProgram(),
    '/usr/bin/sh -c for f in /sys/device ... [ -w "$f" ] && echo 1 > "$f" done',
    'unlabelled pkexec prompt still shows its command on the second line'
  )
  s.currentMessage = 'Authentication is required to format Crucial X10 Pro (/dev/sda)'
  assertEqual(s.getLabelProgram(), '', 'non-pkexec prompts leave the second line empty')
  s.currentLabel = '   \n  '
  assertEqual(s.authorizationLabel('  \n\t '), 'polkit.authenticationNeeded', 'whitespace-only label and message fall back to default authentication prompt')
}
{
  // Revealing the Cancel pill on one prompt never leaks into the next prompt
  // (whether advancing to a queued drive or preempting a drive with polkit).
  const s = makeScope()
  s.cancelRevealed = true
  s.driveQueue = [{ device: '/dev/sdb1', label: 'Backup' }]
  s.cancelRequest()
  assertEqual(s.cancelRevealed, false, 'cancelling polkit resets cancelRevealed before advancing to a queued drive')
  s.cancelRevealed = true
  s.beginFlow()
  assertEqual(s.cancelRevealed, false, 'preempting an active drive prompt with polkit resets cancelRevealed')
}
JS

# requester.py finds the agent a pkexec prompt comes from in OMARCHY_PROC_ROOT:
# this user's pkexec running the prompt's command line, then up its parents.
uid=$(id -u)
proc_dir=$(mktemp -d)
trap 'rm -rf "$proc_dir"' EXIT

fake_process() { # pid ppid comm uid [arguments...]
  local pid=$1 ppid=$2 comm=$3 owner=$4
  shift 4
  mkdir -p "$proc_dir/$pid"
  printf '%s\n' "$comm" >"$proc_dir/$pid/comm"
  printf '%s (%s) S %s 0 0\n' "$pid" "$comm" "$ppid" >"$proc_dir/$pid/stat"
  printf 'Name:\t%s\nUid:\t%s\t0\t0\t0\n' "$comm" "$owner" >"$proc_dir/$pid/status"
  printf '%s\0' "$comm" "$@" >"$proc_dir/$pid/cmdline"
  : >"$proc_dir/$pid/environ"
}

requester() {
  OMARCHY_PROC_ROOT="$proc_dir" python3 "$ROOT/shell/plugins/polkit/requester.py" "$1"
}

long=(/usr/bin/pacman -S --noconfirm valkey redis-cli sidekiq-dashboard postgresql-libs)
fake_process 100 1 claude "$uid"
fake_process 101 100 bash "$uid"
fake_process 102 101 pkexec "$uid" --disable-internal-agent "${long[@]}"
shown="${long[*]}"
shown="${shown:0:38} ... ${shown: -37}"
[[ $(requester "$shown") == $'claude\tClaude\t0' ]] || fail "polkit names the agent a pkexec runs under, its command line cut as the prompt cuts it"
pass "polkit names the agent a pkexec runs under, its command line cut as the prompt cuts it"

rm -rf "${proc_dir:?}"/*
fake_process 100 1 foot "$uid"
fake_process 101 100 bash "$uid"
fake_process 102 101 pkexec "$uid" /usr/bin/true
[[ -z $(requester /usr/bin/true) ]] || fail "polkit names no agent for a pkexec from a terminal"
pass "polkit names no agent for a pkexec from a terminal"

rm -rf "${proc_dir:?}"/*
fake_process 100 1 claude "$uid"
fake_process 101 100 pkexec "$uid" /usr/bin/pacman -Syu
[[ -z $(requester "/usr/bin/rm -rf /srv") ]] || fail "polkit names no agent when no pkexec runs the prompt's command line"
pass "polkit names no agent when no pkexec runs the prompt's command line"

rm -rf "${proc_dir:?}"/*
fake_process 100 1 node "$uid"
fake_process 101 100 bash "$uid"
printf 'PATH=/usr/bin\0CLAUDECODE=1\0' >"$proc_dir/101/environ"
fake_process 102 101 pkexec "$uid" true
[[ $(requester /usr/local/bin/true) == $'claude\tClaude\t0' ]] || fail "polkit knows Claude Code by its environment, and a program given by name by the end of the line"
pass "polkit knows Claude Code by its environment, and a program given by name by the end of the line"
[[ -z $(requester "/usr/bin/echo /usr/local/bin/true") ]] || fail "polkit does not match a bare program name when it appears in arguments"
pass "polkit does not match a bare program name when it appears in arguments"

rm -rf "${proc_dir:?}"/*
fake_process 100 1 node "$uid" /usr/bin/copilot --stdio
fake_process 101 100 pkexec "$uid" -- /usr/bin/true
[[ $(requester /usr/bin/true) == $'copilot\tCopilot\t1' ]] || fail "polkit recognizes interpreter-wrapped agents and pkexec -- separator"
pass "polkit recognizes interpreter-wrapped agents and pkexec -- separator"

rm -rf "${proc_dir:?}"/*
fake_process 100 1 bash "$uid"
printf 'ANTIGRAVITY_AGENT=1\0' >"$proc_dir/100/environ"
fake_process 101 100 pkexec "$uid" /usr/bin/true
[[ $(requester /usr/bin/true) == $'agy\tAntigravity\t1' ]] || fail "polkit recognizes Antigravity from its environment"
pass "polkit recognizes Antigravity from its environment"

rm -rf "${proc_dir:?}"/*
fake_process 100 1 claude "$uid"
fake_process 101 100 pkexec "$uid" /usr/bin/true
fake_process 200 1 codex "$uid"
fake_process 201 200 pkexec "$uid" /usr/bin/pacman -Syu
fake_process 300 1 grok 4242
fake_process 301 300 pkexec 4242 /usr/bin/pacman -Syu
[[ $(requester "/usr/bin/pacman -Syu") == $'codex\tCodex\t1' ]] || fail "polkit picks the pkexec that runs the prompt's command line, of this user"
pass "polkit picks the pkexec that runs the prompt's command line, of this user"

rm -rf "${proc_dir:?}"/*
fake_process 100 1 claude "$uid"
fake_process 101 100 pkexec "$uid" /usr/bin/true
fake_process 200 1 foot "$uid"
fake_process 201 200 pkexec "$uid" /usr/bin/true
[[ -z $(requester /usr/bin/true) ]] || fail "polkit names no agent when two waiting pkexecs disagree"
pass "polkit names no agent when two waiting pkexecs disagree"

rm -rf "${proc_dir:?}"/*
multiline_script=$'for f in /sys/devices/system/cpu/cpu*/cpufreq/boost; do\n  [ -w "$f" ] && echo 1 > "$f"\ndone'
fake_process 100 1 agy "$uid"
fake_process 101 100 pkexec "$uid" /usr/bin/sh -c "$multiline_script"
multiline_raw="/usr/bin/sh -c $multiline_script"
multiline_shown="${multiline_raw:0:38} ... ${multiline_raw: -37}"
[[ $(requester "$multiline_shown") == $'agy\tAntigravity\t1' ]] || fail "polkit still recognizes the agent behind a multi-line pkexec command"
pass "polkit still recognizes the agent behind a multi-line pkexec command"

require_quickshell "Polkit cancellation lifecycle"
(
  run_qml_fixture polkit-authentication-gate "Polkit gate cancels active and newly arriving locked requests"
)
