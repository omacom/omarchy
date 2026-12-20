#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

# 1. Verify QML syntax of every file touched by the adaptive shell surface when
#    qmllint is installed (skip import-resolution warnings since Quickshell
#    types live in the runtime binary).
if command -v qmllint >/dev/null 2>&1; then
  qml_files=(
    "$ROOT/shell/Commons/Style.qml"
    "$ROOT/shell/Ui/Panel.qml"
    "$ROOT/shell/Ui/PanelSlider.qml"
    "$ROOT/shell/Ui/KeyboardPanel.qml"
    "$ROOT/shell/services/PluginRegistry.qml"
    "$ROOT/shell/services/PluginShellApi.qml"
    "$ROOT/shell/shell.qml"
    "$ROOT/shell/plugins/notifications/Toast.qml"
    "$ROOT/shell/plugins/notifications/Service.qml"
    "$ROOT/shell/plugins/panels/network/Panel.qml"
    "$ROOT/shell/plugins/panels/audio/Panel.qml"
    "$ROOT/shell/plugins/panels/bluetooth/Panel.qml"
    "$ROOT/shell/plugins/panels/power/Panel.qml"
    "$ROOT/shell/plugins/panels/monitor/Panel.qml"
    "$ROOT/shell/plugins/panels/weather/Panel.qml"
    "$ROOT/shell/plugins/panels/clock/Panel.qml"
    "$ROOT/shell/plugins/panels/tailscale/Panel.qml"
    "$ROOT/shell/plugins/panels/dropbox/Panel.qml"
    "$ROOT/shell/plugins/panels/fingerprint/Panel.qml"
    "$ROOT/shell/plugins/panels/fingerprint/EnrollView.qml"
  )
  for qml_file in "${qml_files[@]}"; do
    out=$(qmllint --bare -U --import disable --unresolved-type disable --unqualified disable --missing-property disable --access-singleton-via-object disable --unused-imports disable --multiline-strings disable "$qml_file" 2>&1 || true)
    if grep -qE '^Error:' <<<"$out"; then
      fail "qmllint syntax check for ${qml_file#$ROOT/}" "$out"
    fi
  done
  pass "qmllint parses all adaptive shell QML files without syntax errors"
else
  skip "qmllint not installed; skipping QML syntax parse check"
fi

# 2. Verify shell/services/scan-plugins first-party discovery widens to depth 4
#    and skips shared `common/` directories by running the real scanner against
#    a synthetic plugin tree.
plugin_tree="$TMPDIR/plugins"
mkdir -p \
  "$plugin_tree/bar" \
  "$plugin_tree/panels/network" \
  "$plugin_tree/compact/panels/demo" \
  "$plugin_tree/compact/common/helpers" \
  "$plugin_tree/too/deep/nested/plugin"
printf '{"id":"omarchy.bar"}\n' >"$plugin_tree/bar/manifest.json"
printf '{"id":"omarchy.network"}\n' >"$plugin_tree/panels/network/manifest.json"
printf '{"id":"omarchy.compact.demo"}\n' >"$plugin_tree/compact/panels/demo/manifest.json"
printf '{"id":"omarchy.compact.common"}\n' >"$plugin_tree/compact/common/helpers/manifest.json"
printf '{"id":"omarchy.too.deep"}\n' >"$plugin_tree/too/deep/nested/plugin/manifest.json"

scan_output=$("$ROOT/shell/services/scan-plugins" "$plugin_tree" "$TMPDIR/no-third-party")
grep -qF "===firstparty::1::$plugin_tree/bar===" <<<"$scan_output" ||
  fail "depth-2 first-party manifest discovered" "$scan_output"
grep -qF "===firstparty::1::$plugin_tree/panels/network===" <<<"$scan_output" ||
  fail "depth-3 first-party manifest discovered" "$scan_output"
grep -qF "===firstparty::1::$plugin_tree/compact/panels/demo===" <<<"$scan_output" ||
  fail "depth-4 first-party manifest discovered" "$scan_output"
if grep -qF "common" <<<"$scan_output"; then
  fail "manifests under common/ must be excluded" "$scan_output"
fi
if grep -qF "too/deep" <<<"$scan_output"; then
  fail "depth-5 manifests must not be scanned" "$scan_output"
fi
pass "scan-plugins depth-4 discovery includes grouped plugins and excludes common/"

# 3. Verify shell.qml hybrid bar-widget + panel fallback routing, overlay order
#    tracking, keyboard coordination, and KeyboardPanel/network/audio contracts.
run_node_test <<'JS'
const fs = require('fs')

const shellQml = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8')
const kbPanelQml = fs.readFileSync(path.join(root, 'shell/Ui/KeyboardPanel.qml'), 'utf8')
const adaptedPanels = ['network', 'audio', 'bluetooth', 'power', 'monitor', 'weather', 'clock', 'tailscale', 'dropbox']
const panelManifests = {}
for (const name of adaptedPanels) {
  const m = JSON.parse(fs.readFileSync(path.join(root, `shell/plugins/panels/${name}/manifest.json`), 'utf8'))
  const qml = fs.readFileSync(path.join(root, `shell/plugins/panels/${name}/Panel.qml`), 'utf8')
  panelManifests[name] = m
  assert(
    m.kinds.includes('bar-widget') && m.kinds.includes('panel') && m.entryPoints.panel === 'Panel.qml',
    `omarchy.${name} manifest declares dual bar-widget + panel entry points`
  )
  assert(
    !/root\.bar\.(foreground|fontFamily|urgent|shell|run)\b/.test(qml),
    `omarchy.${name} does not dereference root.bar properties directly`
  )
  assert(
    !/\bbar\.shell\b/.test(qml),
    `omarchy.${name} routes shell access through effectiveShell`
  )
}
const networkManifest = panelManifests.network
const audioManifest = panelManifests.audio
const weatherManifest = panelManifests.weather

// Verify all 7 shared compact-target panels support touch-sheet sizing without
// relying on hover-only controls or fixed desktop-only grids.
const networkQml = fs.readFileSync(path.join(root, 'shell/plugins/panels/network/Panel.qml'), 'utf8')
const audioQml = fs.readFileSync(path.join(root, 'shell/plugins/panels/audio/Panel.qml'), 'utf8')
const bluetoothQml = fs.readFileSync(path.join(root, 'shell/plugins/panels/bluetooth/Panel.qml'), 'utf8')
const powerQml = fs.readFileSync(path.join(root, 'shell/plugins/panels/power/Panel.qml'), 'utf8')
const clockQml = fs.readFileSync(path.join(root, 'shell/plugins/panels/clock/Panel.qml'), 'utf8')
const weatherQml = fs.readFileSync(path.join(root, 'shell/plugins/panels/weather/Panel.qml'), 'utf8')
const fpEnrollQml = fs.readFileSync(path.join(root, 'shell/plugins/panels/fingerprint/EnrollView.qml'), 'utf8')

assert(/panel\.isSheet/.test(networkQml) && /Grid\s*\{\s*id:\s*dnsRow/.test(networkQml), 'network panel adapts DNS grid and touch forget targets for sheet mode')
assert(/panel\.isSheet/.test(audioQml) && /Math\.max\(0,\s*parent\.width - streamMuteIcon\.width/.test(audioQml), 'audio panel clamps stream label width and applies touch row floors in sheet mode')
assert(/panel\.isSheet/.test(bluetoothQml), 'bluetooth panel exposes touch forget targets and row floors in sheet mode')
assert(/Grid\s*\{\s*id:\s*statsGrid/.test(powerQml) && /Grid\s*\{\s*id:\s*usageSummaryGrid/.test(powerQml), 'power panel collapses 2-column stats and usage grids on narrow widths')
assert(/panel\.isSheet/.test(clockQml) && /_sheetInnerWidth/.test(clockQml), 'clock panel scales calendar cells to fit narrow sheet viewports')
assert(/compactLayout:\s*panel\.isSheet/.test(weatherQml), 'weather panel stacks hero and tightens forecast spacing on narrow sheets')
assert(/compactLayout/.test(fpEnrollQml) && /id:\s*compactActions/.test(fpEnrollQml), 'fingerprint EnrollView adapts whorl sizing and shows touch actions on compact viewports')

// KeyboardPanel must accept optional anchorItem and bar, and expose sheet presentation.
assert(
  !/required property Item anchorItem/.test(kbPanelQml)
    && !/required property QtObject bar/.test(kbPanelQml),
  'KeyboardPanel makes anchorItem and bar optional'
)
assert(
  /property string presentation:\s*\(Style\.isCompact \|\| !anchorItem \|\| !bar\) \? "sheet" : "popover"/.test(kbPanelQml),
  'KeyboardPanel switches to sheet mode on compact viewports or when unanchored'
)
assert(
  /property bool parkWhenClosed:\s*Style\.isCompact/.test(kbPanelQml),
  'KeyboardPanel parks surfaces when closed in compact mode'
)

// Extract and execute shell.qml's hybrid routing helpers against simulated
// desktop (bar widget mounted) and compact (no bar widget mounted) states.
function extractFn(source, name) {
  const re = new RegExp(`function ${name}\\([^)]*\\) \\{[\\s\\S]*?\\n  \\}`)
  const match = source.match(re)
  assert(!!match, `shell.qml defines ${name}()`)
  return match[0]
}

const helpersCode = [
  extractFn(shellQml, 'hasPanelLoaderKind'),
  extractFn(shellQml, 'isBarWidgetPanelPlugin'),
  extractFn(shellQml, '_pushOpenPanelOrder'),
  extractFn(shellQml, '_removeOpenPanelOrder'),
  extractFn(shellQml, 'topOverlayId'),
  extractFn(shellQml, 'summon'),
  extractFn(shellQml, 'hide'),
  extractFn(shellQml, 'isPluginOpen'),
  extractFn(shellQml, 'registerKeyboardHandler'),
  extractFn(shellQml, 'requestKeyboard'),
  extractFn(shellQml, 'dismissKeyboard')
].join('\n')

function buildShellHarness(barHasWidgets) {
  const installedPlugins = {
    'omarchy.network': networkManifest,
    'omarchy.audio': audioManifest,
    'omarchy.weather': weatherManifest,
    'omarchy.mock-widget': { id: 'omarchy.mock-widget', kinds: ['bar-widget'], entryPoints: { barWidget: 'Widget.qml' } },
    'omarchy.menu': { id: 'omarchy.menu', kinds: ['menu', 'bar-widget'], entryPoints: { menu: 'Menu.qml', barWidget: 'BarWidget.qml' } }
  }
  const barOpened = {}
  const state = {
    openPanelIds: {},
    openPanelOrder: [],
    pendingPayloads: {},
    panelLoaders: {},
    _keyboardHandler: null,
    keyboardVisible: false,
    events: []
  }

  const fn = new Function('state', 'installedPlugins', 'barHasWidgets', 'barOpened', `
    let openPanelIds = state.openPanelIds
    let openPanelOrder = state.openPanelOrder
    let pendingPayloads = state.pendingPayloads
    let panelLoaders = state.panelLoaders
    let _keyboardHandler = state._keyboardHandler
    let keyboardVisible = state.keyboardVisible
    const deferredStartupTimer = { running: false, stop() {} }
    function keyboardRequested(p) { state.events.push('kb:req:' + p) }
    function keyboardDismissed() { state.events.push('kb:dismiss') }
    function deliverIfLoaded(id) { state.events.push('deliver:' + id) }
    function invokeIfLoaded(id, method) { state.events.push('invoke:' + id + ':' + method) }
    function serviceFor() { return null }
    function surfaceItem(id) { return panelLoaders[id] ? panelLoaders[id].item : null }
    const shell = {
      startupDeferring: false,
      pluginReloading: false,
      syncPanelEntries() {},
      firstPartyServiceFor() { return null },
      pluginRegistry: {
        installedPlugins,
        resolveEnabledId: id => String(id || ''),
        isEnabled: id => !!installedPlugins[id]
      },
      bar: {
        summonBarWidget(id) {
          if (!barHasWidgets) return false
          barOpened[id] = true
          return true
        },
        hideBarWidget(id) {
          if (!barHasWidgets) return false
          barOpened[id] = false
          return true
        },
        isBarWidgetOpen(id) {
          return !!barHasWidgets && barOpened[id] === true
        }
      }
    }
    ${helpersCode}
    shell.hasPanelLoaderKind = hasPanelLoaderKind
    shell.isBarWidgetPanelPlugin = isBarWidgetPanelPlugin
    shell.summon = summon
    shell.hide = hide
    shell.isPluginOpen = isPluginOpen
    shell.topOverlayId = topOverlayId
    shell.registerKeyboardHandler = registerKeyboardHandler
    shell.requestKeyboard = requestKeyboard
    shell.dismissKeyboard = dismissKeyboard
    shell.getState = () => ({ openPanelIds, openPanelOrder, keyboardVisible })
    return shell
  `)
  return { shell: fn(state, installedPlugins, barHasWidgets, barOpened), state, barOpened }
}

// Desktop: bar widget mounted -> network routes to bar, panel loader stays idle.
const desktop = buildShellHarness(true)
assertEqual(desktop.shell.isBarWidgetPanelPlugin('omarchy.network'), true, 'hybrid network panel prefers bar widget when mounted')
assertEqual(desktop.shell.isBarWidgetPanelPlugin('omarchy.menu'), false, 'omarchy.menu with distinct entry points stays on panel loader')
assertEqual(desktop.shell.summon('omarchy.network', ''), true, 'desktop summon routes omarchy.network to bar widget')
assertEqual(desktop.barOpened['omarchy.network'], true, 'desktop bar widget opened for omarchy.network')
assertEqual(desktop.shell.getState().openPanelIds['omarchy.network'], undefined, 'desktop summon does not activate duplicate standalone loader')
assertEqual(desktop.shell.isPluginOpen('omarchy.network'), true, 'desktop reports bar-mounted network open')
assertEqual(desktop.shell.hide('omarchy.network'), true, 'desktop hide closes bar-mounted network')
assertEqual(desktop.barOpened['omarchy.network'], false, 'desktop bar widget closed for omarchy.network')

// Compact / mobile: no bar widget mounted -> network & audio fall back to standalone panel loader.
const compact = buildShellHarness(false)
assertEqual(compact.shell.summon('omarchy.network', ''), true, 'compact summon falls back to standalone panel loader for omarchy.network')
assertEqual(compact.shell.getState().openPanelIds['omarchy.network'], true, 'compact summon activates standalone loader for omarchy.network')
assertEqual(compact.shell.topOverlayId(), 'omarchy.network', 'topOverlayId tracks summoned standalone panel')
assertEqual(compact.shell.summon('omarchy.audio', ''), true, 'compact summon activates standalone loader for omarchy.audio')
assertEqual(compact.shell.topOverlayId(), 'omarchy.audio', 'topOverlayId returns most recently summoned panel')
assertEqual(compact.shell.hide('omarchy.audio'), true, 'compact hide closes standalone audio panel')
assertEqual(compact.shell.topOverlayId(), 'omarchy.network', 'topOverlayId falls back to remaining open panel')
assertEqual(compact.shell.summon('omarchy.weather', ''), true, 'compact summon falls back to standalone panel loader for omarchy.weather (separate BarWidget/Panel)')
assertEqual(compact.shell.summon('omarchy.mock-widget', ''), false, 'non-hybrid bar-widget without panel entry point still fails cleanly when unmounted')

// Keyboard handler coordination.
const kbCalls = []
compact.shell.registerKeyboardHandler({
  show(purpose) { kbCalls.push('show:' + purpose) },
  hide() { kbCalls.push('hide') }
})
assertEqual(compact.shell.requestKeyboard('pin'), true, 'requestKeyboard dispatches to registered handler')
assertEqual(compact.shell.getState().keyboardVisible, true, 'requestKeyboard sets keyboardVisible')
assertEqual(compact.shell.dismissKeyboard(), true, 'dismissKeyboard dispatches to registered handler')
assertEqual(compact.shell.getState().keyboardVisible, false, 'dismissKeyboard clears keyboardVisible')
assertDeepEqual(kbCalls, ['show:pin', 'hide'], 'keyboard handler received show/hide calls in order')
JS

# 4. Run real offscreen QtQuick runtime tests via qmltestrunner for Style,
#    Ui/Panel, Ui/PanelSlider, NotificationCard, and PluginShellApi.
qmltest=$(command -v qmltestrunner || command -v qmltestrunner6 || true)
if [[ -z $qmltest && -x /usr/lib/qt6/bin/qmltestrunner ]]; then
  qmltest=/usr/lib/qt6/bin/qmltestrunner
fi

if [[ -z $qmltest ]]; then
  skip "qmltestrunner not installed; skipping offscreen QtQuick adaptive shell tests"
  exit 0
fi

work="$TMPDIR/qmltest"
mkdir -p "$work/imports/qs" "$work/imports/Quickshell/Io" "$work/imports/Quickshell/Hyprland" "$work/imports/Quickshell/Services/Pipewire"
ln -s "$ROOT/shell/Commons" "$work/imports/qs/Commons"
ln -s "$ROOT/shell/Ui" "$work/imports/qs/Ui"
ln -s "$ROOT/shell/services" "$work/services"
ln -s "$ROOT/shell/plugins/notifications" "$work/notifications"
ln -s "$ROOT/shell/plugins/panels/fingerprint" "$work/fingerprint"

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
  property var execCalls: []
  function env(name) { return "" }
  function iconPath(name, fallback) { return "" }
  function execDetached(argv) { execCalls.push(argv) }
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
SplitParser 1.0 SplitParser.qml
StdioCollector 1.0 StdioCollector.qml
EOF

cat >"$work/imports/Quickshell/Io/SplitParser.qml" <<'EOF'
import QtQuick
QtObject {
  property string splitMarker: "\n"
  signal read(string data)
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

cat >"$work/imports/Quickshell/Io/IpcHandler.qml" <<'EOF'
import QtQuick
QtObject {
  property bool enabled: true
  property string target: ""
}
EOF

cat >"$work/tst_adaptive_shell.qml" <<'EOF'
import QtQuick
import QtTest
import Quickshell
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "services"
import "notifications"
import "fingerprint" as Fingerprint

Item {
  width: 400
  height: 400

  Panel {
    id: standalonePanel
    bar: null
    shell: mockShell
  }

  QtObject {
    id: mockShell
    property var summoned: []
    function summon(id, payload) { summoned.push(id); return true }
  }

  QtObject {
    id: mockBar
    property color foreground: "#112233"
    property color barForeground: "#223344"
    property color background: "#050607"
    property color urgent: "#ff0055"
    property string fontFamily: "MockMono"
    property var shell: mockShell
    property var runCommands: []
    function run(cmd) { runCommands.push(cmd) }
  }

  Panel {
    id: dockedPanel
    bar: mockBar
  }

  PanelSlider {
    id: standaloneSlider
    bar: null
  }

  Toast {
    id: toastCard
    row: ({
      key: "demo-1",
      app: "demo",
      summary: "Hello mobile",
      body: "Fits cleanly on narrow viewports",
      bodyRich: "Fits cleanly on narrow viewports",
      urgency: 1,
      ts: 0,
      duration: 0
    })
  }

  PluginShellApi {
    id: shellApi
    pluginId: "acme.demo"
    formFactor: Style.formFactor
    isCompact: Style.isCompact
    property var log: []
    _requestKeyboard: function(purpose) { log.push("req:" + purpose); return true }
    _dismissKeyboard: function() { log.push("dismiss"); return true }
    _topOverlayId: function() { return "omarchy.network" }
  }

  QtObject {
    id: mockFingerprintCtl
    property string phase: "enroll"
    property string hint: ""
    property string failure: ""
    property string scanType: "press"
    property int stage: 0
    property real progress: 0.25
    property int beginCount: 0
    function begin() { beginCount += 1 }
  }

  Fingerprint.EnrollView {
    id: fpEnrollView
    width: 1920
    height: 1080
    ctl: mockFingerprintCtl
  }

  TestCase {
    name: "AdaptiveShellRuntime"

    function init() {
      Style.formFactorOverride = ""
      Quickshell.screens = []
      Quickshell.execCalls = []
      mockBar.runCommands = []
      shellApi.log = []
    }

    function test_style_form_factor_and_touch_floors() {
      // Headless / no outputs defaults to desktop.
      compare(Style.formFactor, "desktop")
      compare(Style.isCompact, false)
      compare(Style.spacing.controlHeight, 28)
      compare(Style.spacing.popupRowHeight, 28)

      // 1920x1080 desktop display stays desktop.
      Quickshell.screens = [{ name: "DP-1", width: 1920, height: 1080 }]
      compare(Style.formFactor, "desktop")
      compare(Style.isCompact, false)
      compare(Style.spacing.controlHeight, 28)
      compare(Style.spacing.popupRowHeight, 28)

      // 360x780 portrait phone resolves to compact with 44px/48px touch floors.
      Quickshell.screens = [{ name: "DSI-1", width: 360, height: 780 }]
      compare(Style.formFactor, "compact")
      compare(Style.isCompact, true)
      verify(Style.spacing.controlHeight >= 44, "compact controlHeight meets 44px touch floor")
      verify(Style.spacing.popupRowHeight >= 48, "compact popupRowHeight meets 48px touch floor")

      // 780x360 landscape phone still resolves to compact (min dim < 600).
      Quickshell.screens = [{ name: "DSI-1", width: 780, height: 360 }]
      compare(Style.formFactor, "compact")
      compare(Style.isCompact, true)

      // Explicit override beats screen geometry in both directions.
      Style.formFactorOverride = "desktop"
      compare(Style.formFactor, "desktop")
      compare(Style.isCompact, false)
      compare(Style.spacing.controlHeight, 28)

      Quickshell.screens = [{ name: "DP-1", width: 2560, height: 1440 }]
      Style.formFactorOverride = "compact"
      compare(Style.formFactor, "compact")
      compare(Style.isCompact, true)
      verify(Style.spacing.controlHeight >= 44)
    }

    function test_panel_standalone_and_docked_modes() {
      compare(standalonePanel.hasBar, false)
      compare(standalonePanel.effectiveShell, mockShell)
      compare(standalonePanel.panelForeground, Commons.Color.popups.text)
      compare(standalonePanel.panelFontFamily, Style.font.family)
      compare(standalonePanel.panelUrgent, Commons.Color.urgent)

      standalonePanel.open("{}")
      compare(standalonePanel.opened, true)
      standalonePanel.close()
      compare(standalonePanel.opened, false)

      verify(standalonePanel.runCommand("echo hi"))
      compare(Quickshell.execCalls.length, 1)
      compare(Quickshell.execCalls[0][2], "echo hi")

      // Docked panel inherits bar theme and routes runCommand through bar.run.
      compare(dockedPanel.hasBar, true)
      compare(dockedPanel.panelForeground, mockBar.foreground)
      compare(dockedPanel.panelFontFamily, "MockMono")
      compare(dockedPanel.panelUrgent, mockBar.urgent)
      verify(dockedPanel.runCommand("echo docked"))
      compare(mockBar.runCommands.length, 1)
      compare(mockBar.runCommands[0], "echo docked")

      // PanelSlider works without a bar and grows knob/height in compact mode.
      compare(standaloneSlider.fillColor, Commons.Color.popups.text)
      Style.formFactorOverride = "desktop"
      var desktopHeight = standaloneSlider.implicitHeight
      Style.formFactorOverride = "compact"
      verify(standaloneSlider.implicitHeight > desktopHeight, "slider grows on compact form factor")
    }

    function test_notification_toast_clamps_on_compact_screens() {
      toastCard.baseWidth = Style.space(380)
      toastCard.maxWidth = Style.space(560)
      compare(toastCard.targetWidth, Style.space(380))

      // Narrow 360px phone viewport caps maxWidth at 340px -> targetWidth clamps inside viewport.
      toastCard.maxWidth = 340
      compare(toastCard.targetWidth, 340)
      verify(toastCard.targetWidth < 360, "toast card fits inside 360px phone viewport")
    }

    function test_plugin_shell_api_keyboard_and_overlay_surface() {
      Quickshell.screens = [{ name: "DSI-1", width: 360, height: 780 }]
      compare(shellApi.formFactor, "compact")
      compare(shellApi.isCompact, true)
      compare(shellApi.topOverlayId(), "omarchy.network")
      compare(shellApi.requestKeyboard("numeric"), true)
      compare(shellApi.dismissKeyboard(), true)
      compare(shellApi.log.join(","), "req:numeric,dismiss")
    }

    function test_fingerprint_enroll_view_adapts_for_compact_viewports() {
      // Desktop viewport keeps full 264px whorl and hides touch buttons.
      Style.formFactorOverride = "desktop"
      fpEnrollView.width = 1920
      fpEnrollView.height = 1080
      compare(fpEnrollView.compactLayout, false)

      // Compact portrait phone scales cleanly and activates compact touch layout.
      Style.formFactorOverride = "compact"
      fpEnrollView.width = 360
      fpEnrollView.height = 780
      compare(fpEnrollView.compactLayout, true)

      // Compact landscape viewport (780x360) stays in compactLayout without vertical overflow.
      fpEnrollView.width = 780
      fpEnrollView.height = 360
      compare(fpEnrollView.compactLayout, true)
    }
  }
}
EOF

log="$TMPDIR/qmltest.log"
status=0
QT_QPA_PLATFORM=offscreen "$qmltest" -import "$work/imports" -input "$work/tst_adaptive_shell.qml" >"$log" 2>&1 || status=$?
totals=$(grep -E '^Totals:' "$log" || true)
if [[ $status -ne 0 || -z $totals || $totals != *" 0 failed"* ]]; then
  fail "offscreen QtQuick adaptive shell tests pass" "$(cat "$log")"
fi
pass "offscreen QtQuick adaptive shell tests pass (${totals#Totals: })"
