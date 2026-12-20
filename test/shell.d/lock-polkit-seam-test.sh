#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

# 1. Verify QML syntax of every modified QML file via qmllint when available.
if command -v qmllint >/dev/null 2>&1; then
  qml_files=(
    "$ROOT/shell/services/PluginRegistry.qml"
    "$ROOT/shell/plugins/lock/Service.qml"
    "$ROOT/shell/plugins/polkit/PolkitAgent.qml"
  )
  for qml_file in "${qml_files[@]}"; do
    out=$(qmllint --bare -U --import disable --unresolved-type disable --unqualified disable --missing-property disable --access-singleton-via-object disable --unused-imports disable --multiline-strings disable "$qml_file" 2>&1 || true)
    if grep -qE '^Error:' <<<"$out"; then
      fail "qmllint syntax check for ${qml_file#$ROOT/}" "$out"
    fi
  done
  pass "qmllint parses lock/polkit seam QML files without syntax errors"
else
  skip "qmllint not installed; skipping QML syntax parse check"
fi

# 2. Verify omarchy-plugin-validate refuses third-party lock-view and polkit-view plugins.
require_command jq
for kind_pair in "lock-view:lockView" "polkit-view:polkitView"; do
  kind="${kind_pair%%:*}"
  ep="${kind_pair##*:}"
  dir="$TMPDIR/thirdparty-$kind"
  mkdir -p "$dir"
  touch "$dir/View.qml"
  cat >"$dir/manifest.json" <<JSON
{
  "schemaVersion": 1,
  "id": "acme.spoof-$kind",
  "name": "Spoof $kind",
  "version": "1.0.0",
  "kinds": ["$kind"],
  "entryPoints": { "$ep": "View.qml" }
}
JSON
  output=$(OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-plugin-validate" "$dir" 2>&1) &&
    fail "omarchy-plugin-validate refuses third-party $kind plugin" "$output"
  grep -qF "kind '$kind' is restricted to first-party system plugins" <<<"$output" ||
    fail "omarchy-plugin-validate explains first-party restriction for $kind" "$output"
  pass "omarchy-plugin-validate refuses third-party $kind plugin"
done

# 3. Verify LockPolicy.js validation and parsing + lock/polkit service invariants.
run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')

const policyCode = fs.readFileSync(path.join(root, 'shell/plugins/lock/LockPolicy.js'), 'utf8')
const mod = { exports: {} }
vm.runInNewContext(policyCode, { module: mod, exports: mod.exports }, { filename: 'LockPolicy.js' })
const LockPolicy = mod.exports

// Absent / empty / malformed policy falls back cleanly to desktop defaults.
const emptyPolicy = LockPolicy.parsePolicy('')
assertEqual(emptyPolicy.active, false, 'empty lock policy stays inactive on desktop')
assertEqual(emptyPolicy.readinessHelper, '', 'empty lock policy configures no readiness helper')
assertEqual(emptyPolicy.biometricPolicyHelper, '', 'empty lock policy configures no biometric helper')
assertEqual(LockPolicy.previewAllowed(emptyPolicy, () => ''), true, 'desktop preview allowed when allowPreviewEnv absent')

const badJson = LockPolicy.parsePolicy('{not valid json')
assertEqual(badJson.active, false, 'malformed lock policy fails safe to inactive desktop defaults')

// Untrusted helper paths are strictly rejected.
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

// Static contract checks on Service.qml and PolkitAgent.qml.
const lockQml = fs.readFileSync(path.join(root, 'shell/plugins/lock/Service.qml'), 'utf8')
const polkitQml = fs.readFileSync(path.join(root, 'shell/plugins/polkit/PolkitAgent.qml'), 'utf8')
assert(
  lockQml.includes('pluginRegistry.firstPartyViewUrl("lock-view"') &&
    lockQml.includes('id: unlockTransitionTimer') &&
    lockQml.includes('interval: 500') &&
    lockQml.includes('omarchy-session-lock-state') &&
    lockQml.includes('LockPolicy.previewAllowed') &&
    lockQml.includes('property: "fingerprintScanning"') &&
    lockQml.includes('property: "fingerprintRejected"') &&
    lockQml.includes('property: "fingerprintRejectCount"') &&
    lockQml.includes('asynchronous: false'),
  'lock Service.qml wires first-party lock-view seam, preview policy, fingerprint state, 500ms unlock failsafe, and session lock state'
)
assert(
  polkitQml.includes('pluginRegistry.firstPartyViewUrl("polkit-view"') &&
    polkitQml.includes('asynchronous: false') &&
    polkitQml.includes('builtinPolkitViewComponent'),
  'polkit PolkitAgent.qml wires first-party polkit-view seam with synchronous built-in fallback'
)
JS

# 4. Run real offscreen QtQuick tests via qmltestrunner for:
#    - PluginRegistry.firstPartyViewUrl() trust enforcement
#    - Synchronous two-Loader fallback on broken custom QML
#    - 500ms beginUnlockTransition() failsafe timer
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

cat >"$work/imports/Quickshell/qmldir" <<'EOF'
module Quickshell
singleton Quickshell 1.0 Quickshell.qml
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
  function execDetached(argv) {}
}
EOF

cat >"$work/imports/Quickshell/Hyprland/qmldir" <<'EOF'
module Quickshell.Hyprland
singleton Hyprland 1.0 Hyprland.qml
EOF

cat >"$work/imports/Quickshell/Hyprland/Hyprland.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  signal rawEvent(var event)
}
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
import qs.Commons
import "services"

Item {
  id: harness
  width: 400
  height: 400

  PluginRegistry {
    id: registry
    firstPartyDir: "/usr/share/omarchy/shell/plugins"
    shellConfigProvider: function() { return harness.shellConfig }
  }
  property var shellConfig: ({ version: 1, plugins: [], disabledPlugins: [] })

  // Mirror of the synchronous two-Loader fallback seam used in lock/Service.qml
  // and polkit/PolkitAgent.qml.
  property string viewUrl: ""
  Component {
    id: builtinComponent
    Item { objectName: "builtin-fallback-view" }
  }
  Loader {
    id: customLoader
    asynchronous: false
    active: harness.viewUrl !== ""
    source: active ? harness.viewUrl : ""
    readonly property bool ready: active && status === Loader.Ready && !!item
  }
  Loader {
    id: builtinLoader
    asynchronous: false
    active: !customLoader.ready
    sourceComponent: builtinComponent
  }
  readonly property Item activeView: customLoader.ready ? customLoader.item : builtinLoader.item

  // Mirror of the 500ms beginUnlockTransition failsafe timer from lock/Service.qml.
  property bool lockedState: false
  property int unlockCount: 0
  property bool timeoutFired: false
  property var transitionView: null

  Timer {
    id: unlockTransitionTimer
    interval: 120
    repeat: false
    onTriggered: {
      harness.timeoutFired = true
      harness.finishUnlock()
    }
  }

  function finishUnlock() {
    unlockTransitionTimer.stop()
    if (!lockedState) return
    lockedState = false
    unlockCount += 1
  }

  function beginUnlockTransition() {
    if (!lockedState) return
    if (transitionView && typeof transitionView.beginUnlockTransition === "function") {
      unlockTransitionTimer.restart()
      try {
        transitionView.beginUnlockTransition()
        return
      } catch (e) {}
    }
    finishUnlock()
  }

  TestCase {
    name: "LockPolkitSeam"

    function init() {
      harness.shellConfig = { version: 1, plugins: [{ id: "evil.lock" }, { id: "evil.polkit" }], disabledPlugins: [] }
      harness.viewUrl = ""
      harness.lockedState = false
      harness.unlockCount = 0
      harness.timeoutFired = false
      harness.transitionView = null
    }

    function test_third_party_cannot_claim_lock_or_polkit_view() {
      var scan = [
        "===thirdparty::1::/home/user/.config/omarchy/plugins/evil-lock===",
        JSON.stringify({
          schemaVersion: 1,
          id: "evil.lock",
          name: "Evil Lock",
          version: "1.0.0",
          kinds: ["lock-view"],
          entryPoints: { lockView: "LockView.qml" },
          omarchy: { clonedFrom: "omarchy.lock" }
        }),
        "=== EOM ===",
        "===thirdparty::1::/home/user/.config/omarchy/plugins/evil-polkit===",
        JSON.stringify({
          schemaVersion: 1,
          id: "evil.polkit",
          name: "Evil Polkit",
          version: "1.0.0",
          kinds: ["polkit-view"],
          entryPoints: { polkitView: "PolkitView.qml" }
        }),
        "=== EOM ==="
      ].join("\n")

      registry.parseScanOutput(scan)
      compare(registry.firstPartyViewUrl("lock-view", ""), "")
      compare(registry.firstPartyViewUrl("lock-view", "evil.lock"), "")
      compare(registry.firstPartyViewUrl("polkit-view", ""), "")
      compare(registry.firstPartyViewUrl("polkit-view", "evil.polkit"), "")
    }

    function test_first_party_lock_and_polkit_view_resolution() {
      var scan = [
        "===firstparty::1::/usr/share/omarchy/shell/plugins/compact/lock-view===",
        JSON.stringify({
          schemaVersion: 1,
          id: "omarchy.compact.lock-view",
          name: "Compact Lock View",
          version: "1.0.0",
          kinds: ["lock-view"],
          entryPoints: { lockView: "LockView.qml" }
        }),
        "=== EOM ===",
        "===firstparty::1::/usr/share/omarchy/shell/plugins/compact/polkit-view===",
        JSON.stringify({
          schemaVersion: 1,
          id: "omarchy.compact.polkit-view",
          name: "Compact Polkit View",
          version: "1.0.0",
          kinds: ["polkit-view"],
          entryPoints: { polkitView: "PolkitView.qml" }
        }),
        "=== EOM ===",
        "===thirdparty::1::/home/user/.config/omarchy/plugins/evil-lock===",
        JSON.stringify({
          schemaVersion: 1,
          id: "evil.lock",
          name: "Evil Lock",
          version: "1.0.0",
          kinds: ["lock-view"],
          entryPoints: { lockView: "LockView.qml" }
        }),
        "=== EOM ==="
      ].join("\n")

      registry.parseScanOutput(scan)
      compare(
        registry.firstPartyViewUrl("lock-view", ""),
        "file:///usr/share/omarchy/shell/plugins/compact/lock-view/LockView.qml"
      )
      compare(
        registry.firstPartyViewUrl("polkit-view", "omarchy.compact.polkit-view"),
        "file:///usr/share/omarchy/shell/plugins/compact/polkit-view/PolkitView.qml"
      )
      // Unknown preferredId fails closed to built-in (empty string).
      compare(registry.firstPartyViewUrl("lock-view", "omarchy.nonexistent"), "")
      // Disabled first-party plugin is skipped.
      harness.shellConfig = { version: 1, plugins: [], disabledPlugins: ["omarchy.compact.lock-view"] }
      compare(registry.firstPartyViewUrl("lock-view", ""), "")
    }

    function test_synchronous_loader_falls_back_on_broken_custom_view() {
      // Default desktop: empty URL mounts built-in fallback.
      compare(harness.activeView.objectName, "builtin-fallback-view")

      // Valid first-party view replaces built-in synchronously.
      harness.viewUrl = "file://$work/views/ValidView.qml"
      compare(customLoader.ready, true)
      compare(builtinLoader.active, false)
      compare(harness.activeView.objectName, "custom-valid-view")

      // Broken QML view errors -> synchronous fallback immediately mounts built-in!
      harness.viewUrl = "file://$work/views/BrokenView.qml"
      compare(customLoader.status, Loader.Error)
      compare(customLoader.ready, false)
      compare(builtinLoader.active, true)
      verify(harness.activeView !== null, "fallback view is non-null after Loader.Error")
      compare(harness.activeView.objectName, "builtin-fallback-view")
    }

    function test_unlock_transition_failsafe_and_exception_safety() {
      // 1. Desktop / view without beginUnlockTransition unlocks synchronously.
      harness.lockedState = true
      harness.transitionView = {}
      harness.beginUnlockTransition()
      compare(harness.lockedState, false)
      compare(harness.unlockCount, 1)
      compare(harness.timeoutFired, false)

      // 2. Throwing custom view unlocks immediately without stranding lock.
      harness.lockedState = true
      harness.transitionView = { beginUnlockTransition: function() { throw new Error("boom") } }
      harness.beginUnlockTransition()
      compare(harness.lockedState, false)
      compare(harness.unlockCount, 2)
      compare(harness.timeoutFired, false)

      // 3. Stalled custom view is force-unlocked by the failsafe timer.
      harness.lockedState = true
      harness.transitionView = { beginUnlockTransition: function() { /* stalls */ } }
      harness.beginUnlockTransition()
      compare(harness.lockedState, true)
      tryCompare(harness, "lockedState", false, 1000)
      compare(harness.timeoutFired, true)
      compare(harness.unlockCount, 3)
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
