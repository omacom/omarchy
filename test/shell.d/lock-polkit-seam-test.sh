#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

# 1. Verify QML syntax of every file touched by the first-party lock/polkit seam.
if command -v qmllint >/dev/null 2>&1; then
  for qml_file in \
    "$ROOT/shell/services/PluginRegistry.qml" \
    "$ROOT/shell/plugins/lock/FirstPartyViewSlot.qml" \
    "$ROOT/shell/plugins/lock/Service.qml" \
    "$ROOT/shell/plugins/polkit/PolkitAgent.qml"
  do
    out=$(qmllint --bare -U --import disable --unresolved-type disable --unqualified disable --missing-property disable --access-singleton-via-object disable --unused-imports disable --multiline-strings disable "$qml_file" 2>&1 || true)
    if grep -qE '^Error:' <<<"$out"; then
      fail "qmllint syntax check for ${qml_file#$ROOT/}" "$out"
    fi
  done
  pass "qmllint parses lock/polkit seam QML files without syntax errors"
else
  skip "qmllint not installed; skipping QML syntax parse check"
fi

# 2. Verify omarchy-plugin-validate rejects third-party lock-view & polkit-view plugins.
for restricted_kind in lock-view polkit-view; do
  dir="$TMPDIR/thirdparty-$restricted_kind"
  mkdir -p "$dir"
  entry_key="lockView"
  [[ $restricted_kind == "polkit-view" ]] && entry_key="polkitView"
  cat >"$dir/View.qml" <<'EOF'
import QtQuick
Item {}
EOF
  cat >"$dir/manifest.json" <<EOF
{
  "schemaVersion": 1,
  "id": "acme.evil-$restricted_kind",
  "name": "Evil View",
  "version": "1.0.0",
  "description": "Should be rejected",
  "kinds": ["$restricted_kind"],
  "entryPoints": { "$entry_key": "View.qml" }
}
EOF
  out=$("$ROOT/bin/omarchy-plugin-validate" "$dir" 2>&1 || true)
  if "$ROOT/bin/omarchy-plugin-validate" "$dir" >/dev/null 2>&1; then
    fail "omarchy-plugin-validate must reject third-party $restricted_kind plugin" "$out"
  fi
  grep -q "first-party" <<<"$out" || fail "rejection mentions first-party restriction" "$out"
  pass "omarchy-plugin-validate refuses third-party $restricted_kind plugin"
done

# 3. Verify LockPolicy.js and real Service.qml / PolkitAgent.qml state-machine
#    handlers by extracting and executing the production code directly.
run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const LockPolicy = require(path.join(root, 'shell/plugins/lock/LockPolicy.js'))

// Desktop default (empty/missing lock-policy.json) stays completely inactive.
const emptyPolicy = LockPolicy.parsePolicy('')
assertEqual(emptyPolicy.active, false, 'empty lock policy stays inactive on desktop')
assertEqual(emptyPolicy.readinessHelper, '', 'empty lock policy configures no readiness helper')
assertEqual(emptyPolicy.biometricPolicyHelper, '', 'empty lock policy configures no biometric helper')
assertEqual(LockPolicy.previewAllowed(emptyPolicy, () => ''), true, 'desktop preview allowed when allowPreviewEnv absent')

// Malformed JSON fails safe to default inactive policy.
assertEqual(LockPolicy.parsePolicy('{not-json').active, false, 'malformed lock policy fails safe to inactive desktop defaults')

// Untrusted helper paths (traversal, dot segments, empty segments, relative,
// shell metacharacters, /tmp, /home) are rejected.
for (const badPath of [
  '/tmp/evil-helper',
  '/home/user/bin/helper',
  'relative/helper',
  '/usr/lib/../tmp/escape',
  '/usr/lib/./helper',
  '/usr/lib//helper',
  '/usr/bin/',
  '/usr/bin/helper;id',
  '/usr/bin/helper $(whoami)',
  '/etc/omarchy/helper'
]) {
  assertEqual(LockPolicy.isTrustedHelperPath(badPath), false, 'rejects untrusted helper path: ' + badPath)
}

assertEqual(LockPolicy.isTrustedHelperPath('/usr/lib/omarchy-auth/auth-policy'), true, 'accepts /usr/lib helper path')
assertEqual(LockPolicy.isTrustedHelperPath('/usr/bin/omarchy-auth-state'), true, 'accepts /usr/bin helper path')

// Valid custom lock-policy.json parses cleanly.
const customPolicy = LockPolicy.parsePolicy(JSON.stringify({
  readinessHelper: '/usr/bin/omarchy-auth-state',
  readinessMinLength: 4,
  readinessMaxLength: 12,
  biometricPolicyHelper: '/usr/lib/omarchy-auth/auth-policy',
  biometricPolicyUseSudo: true,
  allowPreviewEnv: 'OMARCHY_LOCK_PREVIEW',
  lockViewPlugin: 'omarchy.compact.lock-view',
  polkitViewPlugin: 'omarchy.compact.polkit-view'
}))
assertEqual(customPolicy.active, true, 'valid custom policy activates')
assertEqual(customPolicy.readinessHelper, '/usr/bin/omarchy-auth-state', 'parses readiness helper')
assertEqual(customPolicy.biometricPolicyHelper, '/usr/lib/omarchy-auth/auth-policy', 'parses biometric helper')
assertEqual(customPolicy.biometricPolicyUseSudo, true, 'parses biometric sudo flag')
assertEqual(customPolicy.lockViewPlugin, 'omarchy.compact.lock-view', 'parses preferred lock view plugin')
assertEqual(customPolicy.polkitViewPlugin, 'omarchy.compact.polkit-view', 'parses preferred polkit view plugin')

assertDeepEqual(
  LockPolicy.helperArgv(customPolicy.biometricPolicyHelper, true, 'primary-success'),
  ['sudo', '-n', '/usr/lib/omarchy-auth/auth-policy', 'primary-success'],
  'builds direct argv with sudo -n for privileged policy helper'
)
assertDeepEqual(
  LockPolicy.helperArgv('/tmp/untrusted', true, 'status'),
  [],
  'helperArgv refuses untrusted paths'
)

assertEqual(LockPolicy.previewAllowed(customPolicy, () => ''), false, 'preview blocked when allowPreviewEnv not set')
assertEqual(LockPolicy.previewAllowed(customPolicy, name => name === 'OMARCHY_LOCK_PREVIEW' ? '1' : ''), true, 'preview allowed when allowPreviewEnv is 1')

// Readiness output parsing.
assertEqual(LockPolicy.parseReadinessOutput('{"ready":true}', 0, 4, 12), true, 'accepts explicit ready:true')
assertEqual(LockPolicy.parseReadinessOutput('{"ready":false}', 0, 4, 12), false, 'respects explicit ready:false')
assertEqual(LockPolicy.parseReadinessOutput('{"pinLength":6}', 0, 4, 12), true, 'accepts valid pinLength')
assertEqual(LockPolicy.parseReadinessOutput('{"pinLength":2}', 0, 4, 12), false, 'rejects too-short pinLength')
assertEqual(LockPolicy.parseReadinessOutput('{"pinLength":6}', 1, 4, 12), false, 'fails closed on non-zero exit code')

// Biometric output parsing.
assertDeepEqual(
  LockPolicy.parseBiometricPolicyOutput('{"allowed":true,"reason":"ok","remainingSeconds":3600}', 0),
  { allowed: true, reason: 'ok', remainingSeconds: 3600 },
  'parses allowed biometric policy response'
)
assertDeepEqual(
  LockPolicy.parseBiometricPolicyOutput('{"allowed":true}', 1),
  { allowed: false, reason: 'unavailable', remainingSeconds: 0 },
  'biometric policy fails closed on non-zero exit code'
)

// Exercise real Service.qml handlers directly via vm.runInNewContext.
const serviceQml = fs.readFileSync(path.join(root, 'shell/plugins/lock/Service.qml'), 'utf8')

function extractFn(src, name) {
  const m = src.match(new RegExp(`function ${name}\\([^)]*\\) \\{[\\s\\S]*?\\n  \\}`))
  assert(!!m, `Service.qml defines ${name}()`)
  return m[0]
}

function extractBlock(src, header) {
  const m = src.match(new RegExp(`${header}[\\s\\S]*?\\n  \\}`))
  assert(!!m, `Service.qml defines ${header}`)
  return m[0]
}

const recoverFn = extractFn(serviceQml, 'recoverStrandedLock')
const beginUnlockFn = extractFn(serviceQml, 'beginUnlockTransition')
const abortFpFn = extractFn(serviceQml, 'abortFingerprintForPolicy')
const recordFailFn = extractFn(serviceQml, 'recordBiometricFailure')
const flushFailFn = extractFn(serviceQml, 'flushBiometricFailures')
const handleFpFinishedFn = extractFn(serviceQml, 'handleFingerprintFinished')
const fpFailureBlock = extractBlock(serviceQml, 'Process \\{\\s*id: fingerprintFailureRecord')
const fpFailureExited = fpFailureBlock.match(/onExited: function\(exitCode\) \{([\s\S]*?)\n    \}/)[1]
const expiryBlock = extractBlock(serviceQml, 'Timer \\{\\s*id: fingerprintPolicyExpiryTimer')
const expiryTriggered = expiryBlock.match(/onTriggered: \{([\s\S]*?)\n    \}/)[1]
const primaryBlock = extractBlock(serviceQml, 'Process \\{\\s*id: policyPrimaryRecord')
const primaryRead = primaryBlock.match(/onRead: function\(line\) \{([\s\S]*?)\n      \}/)[1]
const primaryExited = primaryBlock.match(/onExited: function\(exitCode\) \{([\s\S]*?)\n    \}/)[1]
const passwordPamBlock = extractBlock(serviceQml, 'PamContext \\{\\s*id: passwordPam')
const passwordPamCompleted = passwordPamBlock.match(/onCompleted: function\(result\) \{([\s\S]*?)\n    \}/)[1]
const unlockTimerBlock = extractBlock(serviceQml, 'Timer \\{\\s*id: unlockTransitionTimer')
const unlockTimerTriggered = unlockTimerBlock.match(/onTriggered: \{([\s\S]*?)\n    \}/)[1]
const ipcPreviewMatch = serviceQml.match(/function preview\(\): string \{([\s\S]*?)\n    \}/)
assert(!!ipcPreviewMatch, 'Service.qml defines ShellIpc.preview()')
const ipcPreviewBody = ipcPreviewMatch[1]

function makeServiceCtx(overrides) {
  const ctx = Object.assign({
    LockPolicy,
    PamResult: { Success: 0, Failed: 1, Error: 2 },
    I18n: { t: k => k },
    Quickshell: { env: () => '' },
    console: { warn: () => {} },
    lockPolicy: customPolicy,
    hasReadinessPolicy: true,
    hasBiometricPolicy: true,
    readinessConfigured: false,
    passwordPamConfigured: true,
    strandedLock: false,
    lockRequested: true,
    previewVisible: false,
    fingerprintConfigured: true,
    fingerprintAuthenticating: false,
    fingerprintPolicyAllowed: true,
    fingerprintPolicyReason: 'allowed',
    fingerprintUnreachedStreak: 0,
    pendingBiometricFailures: 0,
    authenticatingPassword: false,
    pendingPassword: '',
    failureMessage: '',
    activeLockView: null,
    logs: [],
    unlocked: 0,
    refreshedReadiness: 0,
    refreshedPolicy: 0,
    settled: 0,
    woke: 0,
    beginLockResult: true,
    beginLockCalls: 0,
    fingerprintRetryTimer: { running: false, stopped: 0, stop() { this.running = false; this.stopped++ } },
    fingerprintReachTimer: { stopped: 0, stop() { this.stopped++ } },
    unlockTransitionTimer: { running: false, restarted: 0, stop() { this.running = false }, restart() { this.running = true; this.restarted++ } },
    fingerprintPam: { active: false, aborts: 0, abort() { this.active = false; this.aborts++ } },
    fingerprintFailureRecord: { running: false, command: [], launches: 0 },
    policyPrimaryRecord: { running: false, command: [], credential: '', stdinEnabled: false, written: [], write(s) { this.written.push(s) } },
    currentlyLocked() { return ctx.lockRequested },
    logEvent(e) { ctx.logs.push(e) },
    clearFingerprintScan() {},
    refreshBackground() {},
    refreshFingerprintStatus() {},
    refreshReadinessStatus() { ctx.refreshedReadiness++ },
    refreshFingerprintPolicy() { ctx.refreshedPolicy++ },
    settleFingerprintAttempt() { ctx.settled++; if (ctx.fingerprintPolicyAllowed) ctx.fingerprintRetryTimer.running = true },
    runWake() { ctx.woke++ },
    beginLock() { ctx.beginLockCalls++; return ctx.beginLockResult },
    finishUnlock() { ctx.unlocked++; ctx.lockRequested = false; ctx.unlockTransitionTimer.stop() },
    handlePasswordFailure() { ctx.authenticatingPassword = false; ctx.pendingPassword = '' }
  }, overrides || {})
  ctx.root = ctx
  // Track launches whenever fingerprintFailureRecord.running transitions true.
  let fpRun = false
  Object.defineProperty(ctx.fingerprintFailureRecord, 'running', {
    get: () => fpRun,
    set: v => { if (v && !fpRun) ctx.fingerprintFailureRecord.launches++; fpRun = !!v }
  })
  vm.runInNewContext(`
    ${recoverFn}
    ${beginUnlockFn}
    ${abortFpFn}
    ${recordFailFn}
    ${flushFailFn}
    ${handleFpFinishedFn}
    function fireFpFailureExited(exitCode) {${fpFailureExited}}
    function fireExpiry() {${expiryTriggered}}
    function firePrimaryRead(line) {${primaryRead}}
    function firePrimaryExited(exitCode) {${primaryExited}}
    function firePasswordCompleted(result) {${passwordPamCompleted}}
    function fireUnlockTimeout() {${unlockTimerTriggered}}
    function callPreview() {${ipcPreviewBody}}
  `, ctx)
  return ctx
}

// 3a. Stranded lock recovery stays pending while readiness is unconfigured.
const stranded = makeServiceCtx({ lockRequested: false, strandedLock: true, readinessConfigured: false })
stranded.recoverStrandedLock()
assertEqual(stranded.strandedLock, true, 'recoverStrandedLock keeps strandedLock pending while readiness is unconfigured')
assertEqual(stranded.refreshedReadiness, 1, 'recoverStrandedLock triggers readiness refresh')
assertEqual(stranded.beginLockCalls, 0, 'recoverStrandedLock does not discard recovery via failed beginLock')
stranded.readinessConfigured = true
stranded.recoverStrandedLock()
assertEqual(stranded.beginLockCalls, 1, 'recoverStrandedLock recovers once readiness succeeds')
assertEqual(stranded.strandedLock, false, 'strandedLock clears after recovery lock starts')

// 3b. Biometric failure pauses retries immediately and serializes concurrent failures.
const bio = makeServiceCtx({ fingerprintPolicyAllowed: true })
bio.handleFingerprintFinished(1)
assertEqual(bio.fingerprintPolicyAllowed, false, 'fingerprint failure immediately revokes fingerprintPolicyAllowed')
assertEqual(bio.fingerprintRetryTimer.running, false, 'fingerprint retry timer does not arm before policy re-check')
assertEqual(bio.fingerprintFailureRecord.launches, 1, 'first biometric failure starts failure record helper')
// Second failure arriving while helper is still running is queued, not dropped.
bio.handleFingerprintFinished(1)
assertEqual(bio.pendingBiometricFailures, 1, 'second biometric failure queues while first write is in flight')
bio.fingerprintFailureRecord.running = false
bio.fireFpFailureExited(0)
assertEqual(bio.fingerprintFailureRecord.launches, 2, 'queued biometric failure flushes when first finishes')
assertEqual(bio.refreshedPolicy, 0, 'policy refresh waits until queued failure finishes')
bio.fingerprintFailureRecord.running = false
bio.fireFpFailureExited(0)
assertEqual(bio.refreshedPolicy, 1, 'policy refreshes once all biometric failures are recorded')

// 3c. Policy expiry aborts active PAM scan and clears fingerprintAuthenticating so retries can restart.
const exp = makeServiceCtx({ fingerprintAuthenticating: true, fingerprintPam: { active: true, aborts: 0, abort() { this.active = false; this.aborts++ } } })
exp.fireExpiry()
assertEqual(exp.fingerprintPam.aborts, 1, 'policy expiry aborts active PAM scan')
assertEqual(exp.fingerprintAuthenticating, false, 'policy expiry clears fingerprintAuthenticating so future scans can start')
assertEqual(exp.refreshedPolicy, 1, 'policy expiry triggers policy refresh')

// 3d. policyPrimaryRecord enables stdin on launch and closes stdinEnabled=false after writing credential.
const prim = makeServiceCtx({ authenticatingPassword: true, pendingPassword: 'pin-secret' })
prim.firePasswordCompleted(0)
assertEqual(prim.policyPrimaryRecord.running, true, 'password success launches primary-success policy helper')
assertEqual(prim.policyPrimaryRecord.stdinEnabled, true, 'primary-success helper enables stdin before launch')
assertEqual(prim.policyPrimaryRecord.credential, 'pin-secret', 'primary-success helper stages credential')
prim.firePrimaryRead('{"ready":true}')
assertDeepEqual(prim.policyPrimaryRecord.written, ['pin-secret\n'], 'credential is written only after ready handshake')
assertEqual(prim.policyPrimaryRecord.credential, '', 'credential scrubbed from helper after write')
assertEqual(prim.pendingPassword, '', 'pendingPassword scrubbed after write')
assertEqual(prim.policyPrimaryRecord.stdinEnabled, false, 'stdin closed after writing credential so EOF-reading helpers exit')
prim.firePrimaryExited(0)
assertEqual(prim.unlocked, 1, 'primary-success exit 0 unlocks session')

// 3e. beginUnlockTransition unlocks immediately without hook, defers with hook, and falls back on 500ms timeout or throw.
const noHook = makeServiceCtx({ activeLockView: {} })
noHook.beginUnlockTransition()
assertEqual(noHook.unlocked, 1, 'beginUnlockTransition unlocks immediately when view has no hook')
let hookCalled = 0
const withHook = makeServiceCtx({ activeLockView: { beginUnlockTransition() { hookCalled++ } } })
withHook.beginUnlockTransition()
assertEqual(hookCalled, 1, 'beginUnlockTransition invokes custom view hook')
assertEqual(withHook.unlocked, 0, 'unlock waits for custom view transition or failsafe timer')
assertEqual(withHook.unlockTransitionTimer.running, true, '500ms failsafe timer starts for custom unlock transition')
withHook.fireUnlockTimeout()
assertEqual(withHook.unlocked, 1, '500ms failsafe timer finishes unlock if custom view stalls')
const throwingHook = makeServiceCtx({ activeLockView: { beginUnlockTransition() { throw new Error('boom') } } })
throwingHook.beginUnlockTransition()
assertEqual(throwingHook.unlocked, 1, 'throwing custom unlock transition falls back immediately to finishUnlock')

// 3f. ShellIpc.preview() enforces LockPolicy.previewAllowed.
const prevBlocked = makeServiceCtx({ Quickshell: { env: () => '' } })
assertEqual(prevBlocked.callPreview(), 'preview-disabled', 'preview blocked when allowPreviewEnv is unset')
assertEqual(prevBlocked.previewVisible, false, 'previewVisible remains false when blocked')
const prevAllowed = makeServiceCtx({ Quickshell: { env: n => n === 'OMARCHY_LOCK_PREVIEW' ? '1' : '' } })
assertEqual(prevAllowed.callPreview(), 'ok', 'preview allowed when allowPreviewEnv is 1')
assertEqual(prevAllowed.previewVisible, true, 'previewVisible opens when allowed')
JS

# 4. Run real offscreen QtQuick tests via qmltestrunner instantiating the REAL
#    PluginRegistry.qml and REAL FirstPartyViewSlot.qml production components.
qmltest=$(command -v qmltestrunner || command -v qmltestrunner6 || true)
if [[ -z $qmltest && -x /usr/lib/qt6/bin/qmltestrunner ]]; then
  qmltest=/usr/lib/qt6/bin/qmltestrunner
fi

if [[ -z $qmltest ]]; then
  skip "qmltestrunner not installed; skipping offscreen QtQuick lock/polkit seam tests"
  exit 0
fi

work="$TMPDIR/qmltest"
mkdir -p "$work/imports/qs" "$work/imports/Quickshell/Io" "$work/imports/Quickshell/Hyprland" "$work/imports/Quickshell/Services/Pipewire" "$work/views"
ln -s "$ROOT/shell/Commons" "$work/imports/qs/Commons"
ln -s "$ROOT/shell/services" "$work/services"
ln -s "$ROOT/shell/plugins/lock" "$work/lock"

cat >"$work/imports/Quickshell/qmldir" <<'EOF'
module Quickshell
singleton Quickshell 1.0 Quickshell.qml
singleton DesktopEntries 1.0 DesktopEntries.qml
Singleton 1.0 Singleton.qml
EOF

cat >"$work/imports/Quickshell/Singleton.qml" <<'EOF'
import QtQuick
QtObject {
  default property list<QtObject> data
}
EOF

cat >"$work/imports/Quickshell/Quickshell.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  property var screens: []
  function env(name) { return "" }
  function iconPath(name, fallback) { return "" }
  function execDetached(argv) {}
}
EOF

cat >"$work/imports/Quickshell/DesktopEntries.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  property var applications: ({ values: [] })
  function heuristicLookup(name) { return null }
}
EOF

cat >"$work/imports/Quickshell/Hyprland/qmldir" <<'EOF'
module Quickshell.Hyprland
singleton Hyprland 1.0 Hyprland.qml
EOF

cat >"$work/imports/Quickshell/Hyprland/Hyprland.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject { signal rawEvent(var event) }
EOF

cat >"$work/imports/Quickshell/Services/Pipewire/qmldir" <<'EOF'
module Quickshell.Services.Pipewire
singleton Pipewire 1.0 Pipewire.qml
EOF

cat >"$work/imports/Quickshell/Services/Pipewire/Pipewire.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  property var defaultAudioSource: null
  property var defaultAudioSink: null
  property var nodes: ({ values: [] })
}
EOF

cat >"$work/imports/Quickshell/Io/qmldir" <<'EOF'
module Quickshell.Io
FileView 1.0 FileView.qml
IpcHandler 1.0 IpcHandler.qml
Process 1.0 Process.qml
StdioCollector 1.0 StdioCollector.qml
SplitParser 1.0 SplitParser.qml
EOF

cat >"$work/imports/Quickshell/Io/IpcHandler.qml" <<'EOF'
import QtQuick
QtObject {
  property bool enabled: true
  property string target: ""
}
EOF

cat >"$work/imports/Quickshell/Io/FileView.qml" <<'EOF'
import QtQuick
QtObject {
  property string path: ""
  property bool watchChanges: false
  property bool atomicWrites: false
  property bool preload: false
  property bool blockLoading: false
  property bool blockAllReads: false
  property bool printErrors: false
  signal loaded()
  signal loadFailed(string error)
  signal fileChanged()
  function text() { return "" }
  function setText(v) {}
  function reload() {}
}
EOF

cat >"$work/imports/Quickshell/Io/Process.qml" <<'EOF'
import QtQuick
QtObject {
  property var command: []
  property var environment: ({})
  property bool running: false
  property bool stdinEnabled: false
  property var stdout: null
  property var stderr: null
  signal started()
  signal exited(int exitCode, int exitStatus)
  function write(data) {}
  function signal(sig) {}
}
EOF

cat >"$work/imports/Quickshell/Io/StdioCollector.qml" <<'EOF'
import QtQuick
QtObject {
  property bool waitForEnd: false
  property string text: ""
  signal streamFinished()
}
EOF

cat >"$work/imports/Quickshell/Io/SplitParser.qml" <<'EOF'
import QtQuick
QtObject {
  signal read(string data)
}
EOF

cat >"$work/views/ValidView.qml" <<'EOF'
import QtQuick
Item {
  objectName: "custom-valid-view"
  property string label: "custom"
}
EOF

cat >"$work/views/BrokenView.qml" <<'EOF'
import QtQuick
Item {
  this is intentional broken QML syntax {{{
}
EOF

cat >"$work/tst_lock_polkit_seam.qml" <<EOF
import QtQuick
import QtTest
import "services"
import "lock"

Item {
  width: 300
  height: 300

  PluginRegistry {
    id: registry
    firstPartyDir: "/usr/share/omarchy/shell/plugins"
    pluginsDir: "/tmp/user-plugins"
    shellConfigProvider: function() {
      return {
        version: 1,
        plugins: [
          { id: "omarchy.mobile.lock-view" },
          { id: "omarchy.mobile.polkit-view" },
          { id: "acme.thirdparty-lock" }
        ]
      }
    }
  }

  Component {
    id: builtinViewComponent
    Item {
      objectName: "builtin-fallback-view"
      property string label: "builtin"
    }
  }

  // Real production FirstPartyViewSlot shared by lock/Service.qml and polkit/PolkitAgent.qml.
  FirstPartyViewSlot {
    id: slot
    anchors.fill: parent
    label: "lock-test"
    builtinComponent: builtinViewComponent
  }

  TestCase {
    name: "LockPolkitSeam"

    function init() {
      slot.customSource = ""
      registry.installedPlugins = ({})
    }

    function test_first_party_view_url_rejects_third_party() {
      registry.installedPlugins = ({
        "acme.thirdparty-lock": {
          id: "acme.thirdparty-lock",
          __isFirstParty: false,
          __sourceDir: "/tmp/user-plugins/acme.thirdparty-lock",
          kinds: ["lock-view"],
          entryPoints: { lockView: "View.qml" }
        }
      })
      compare(registry.firstPartyViewUrl("lock-view", ""), "")
      compare(registry.firstPartyViewUrl("lock-view", "acme.thirdparty-lock"), "")
      compare(registry.firstPartyViewUrl("unknown-kind", ""), "")
    }

    function test_first_party_view_url_resolves_trusted_lock_and_polkit_views() {
      registry.installedPlugins = ({
        "omarchy.mobile.lock-view": {
          id: "omarchy.mobile.lock-view",
          __isFirstParty: true,
          __sourceDir: "/usr/share/omarchy/shell/plugins/mobile/lock-view",
          kinds: ["lock-view"],
          entryPoints: { lockView: "LockView.qml" }
        },
        "omarchy.mobile.polkit-view": {
          id: "omarchy.mobile.polkit-view",
          __isFirstParty: true,
          __sourceDir: "/usr/share/omarchy/shell/plugins/mobile/polkit-view",
          kinds: ["polkit-view"],
          entryPoints: { polkitView: "PolkitView.qml" }
        },
        "acme.thirdparty-lock": {
          id: "acme.thirdparty-lock",
          __isFirstParty: false,
          __sourceDir: "/tmp/user-plugins/acme.thirdparty-lock",
          kinds: ["lock-view"],
          entryPoints: { lockView: "Evil.qml" }
        }
      })

      compare(registry.firstPartyViewUrl("lock-view", ""), "file:///usr/share/omarchy/shell/plugins/mobile/lock-view/LockView.qml")
      compare(registry.firstPartyViewUrl("lock-view", "omarchy.mobile.lock-view"), "file:///usr/share/omarchy/shell/plugins/mobile/lock-view/LockView.qml")
      compare(registry.firstPartyViewUrl("lock-view", "omarchy.nonexistent"), "")
      compare(registry.firstPartyViewUrl("polkit-view", ""), "file:///usr/share/omarchy/shell/plugins/mobile/polkit-view/PolkitView.qml")
      compare(registry.firstPartyViewUrl("lock-view", "acme.thirdparty-lock"), "")
    }

    function test_real_first_party_view_slot_falls_back_synchronously_on_broken_custom_qml() {
      // No custom view -> built-in active immediately.
      compare(slot.customReady, false)
      verify(slot.activeView !== null)
      compare(slot.activeView.objectName, "builtin-fallback-view")

      // Point at syntactically broken QML -> custom fails, built-in stays active on same frame.
      slot.customSource = "file://$work/views/BrokenView.qml"
      compare(slot.customReady, false)
      verify(slot.activeView !== null)
      compare(slot.activeView.objectName, "builtin-fallback-view")

      // Point at valid custom QML -> custom view activates synchronously, built-in unloads.
      slot.customSource = "file://$work/views/ValidView.qml"
      compare(slot.customReady, true)
      verify(slot.activeView !== null)
      compare(slot.activeView.objectName, "custom-valid-view")
      compare(slot.builtinItem, null)

      // Clear custom view -> synchronously falls back to built-in view.
      slot.customSource = ""
      compare(slot.customReady, false)
      verify(slot.activeView !== null)
      compare(slot.activeView.objectName, "builtin-fallback-view")
    }
  }
}
EOF

log="$TMPDIR/qmltest.log"
status=0
QT_QPA_PLATFORM=offscreen "$qmltest" -import "$work/imports" -input "$work/tst_lock_polkit_seam.qml" >"$log" 2>&1 || status=$?
totals=$(grep -E '^Totals:' "$log" || true)
if [[ $status -ne 0 || -z $totals || $totals != *" 0 failed"* ]]; then
  fail "offscreen QtQuick lock/polkit seam tests pass" "$(cat "$log")"
fi
pass "offscreen QtQuick lock/polkit seam tests pass (${totals#Totals: })"
