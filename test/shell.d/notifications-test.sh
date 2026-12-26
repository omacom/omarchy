#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The plugin's JS modules, plus Service.qml's admission, close and replay
# functions run against a fake ListModel and fake senders.
require_command node

if output=$(node "$SHELL_TEST_DIR/notifications/logic.cjs" 2>&1); then
  pass "notification logic holds its policies"
else
  fail "notification logic holds its policies" "$output"
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

service="$ROOT/shell/plugins/notifications/Service.qml"

# The startup step that makes the state directory, run as the service runs
# it, on a scratch HOME. It must keep the current files, replace a symlinked
# one rather than write through it, and leave the directory and the files the
# shell writes private.
prepare=$(node -e '
  const source = require("node:fs").readFileSync(process.argv[1], "utf8")
  const m = source.match(/id: storePrepare\s+command: \["bash", "-c",([^]*?),\s*"omarchy-notifications-state"/)
  process.stdout.write(require("node:vm").runInNewContext(m[1]))
' "$service")
state="$tmp/.local/state/omarchy/notifications"
mkdir -p "$state" "$tmp/outside"
touch "$tmp/outside/keep.json"
echo '[{"key":"n2"}]' >"$state/history.json"
chmod 644 "$state/history.json"
ln -s "$tmp/outside/keep.json" "$state/quiet.json"
bash -c "$prepare" omarchy-notifications-state "$state" || fail "the state directory is prepared"
left=$(cd "$state" && find . | sort | tr '\n' ' ')
[[ $left == ". ./history.json ./live.json ./quiet.json " ]] || fail "the state files are made" "$left"
[[ -f $tmp/outside/keep.json && $(cat "$state/history.json") == '[{"key":"n2"}]' && ! -L $state/quiet.json && ! -s $state/quiet.json ]] ||
  fail "current state is kept and a symlinked state file replaced"
[[ $(stat -c %a "$state" "$state/live.json" "$state/history.json" "$state/quiet.json" | tr '\n' ' ') == "700 600 600 600 " ]] ||
  fail "the state directory and its files are private"
pass "the state directory is prepared"

# Keybindings and commands call the notifications IPC target by method name.
# Every name they use must be one the service declares, or the key fires into
# "target not found".
declared=$(sed -n '/target: "notifications"/,/^  }/p' "$service" | grep -oE '^    function [A-Za-z]+' | awk '{print $2}' | sort -u)
used=$(
  {
    sed -nE 's/^ipc notifications\.([A-Za-z]+)$/\1/p' "$ROOT/default/omarchy/shortcuts"
    grep -rhoE 'ipc = "notifications\.[A-Za-z]+"' "$ROOT/default/hypr" | sed -E 's/.*notifications\.([A-Za-z]+)"/\1/'
    grep -rhoE 'omarchy-shell( -q)? notifications [A-Za-z]+' "$ROOT/bin" "$ROOT/install" "$ROOT/migrations" | awk '{print $NF}'
  } | sort -u
)
missing=$(comm -13 <(echo "$declared") <(echo "$used"))
[[ -z $missing ]] || fail "every notifications IPC method callers use is declared" "missing: $missing"
pass "every notifications IPC method callers use is declared"

# While startup-cover.qml holds WlrLayer.Overlay on boot, the notification
# surface must sit below it on WlrLayer.Top and promote to WlrLayer.Overlay
# once bootIntro.startupPending clears.
layers=$(node -e '
  const source = require("node:fs").readFileSync(process.argv[1], "utf8")
  const expr = source.match(/id: surface\n[^]*?WlrLayershell\.layer: (.+(?:\n\s+\?.+)?)/)[1]
  const layer = shell => require("node:vm").runInNewContext(expr, { service: { shell }, WlrLayer: { Top: "Top", Overlay: "Overlay" } })
  console.log([{ bootIntro: { startupPending: true } }, { bootIntro: { startupPending: false } }, {}, null].map(layer).join(" "))
' "$service")
[[ $layers == "Top Overlay Overlay Overlay" ]] || fail "notifications sit below the boot startup cover until reveal finishes" "$layers"
pass "notifications sit below the boot startup cover until reveal finishes"

# Touch hold pauses expiry without resetting remaining time; axis-locked
# sideways and upward touch swipes dismiss while downward drags stay untouched.
qml_test_runner=""
for candidate in /usr/lib/qt6/bin/qmltestrunner /usr/lib/qt6/qmltestrunner; do
  if [[ -x $candidate ]]; then
    qml_test_runner=$candidate
    break
  fi
done

if [[ -z $qml_test_runner ]]; then
  skip "Qt6 qmltestrunner not found; skipping Toast touch tests"
  exit 0
fi

fixture="$tmp/toast-touch"
mkdir -p "$fixture/Quickshell" "$fixture/qs/Commons" "$fixture/qs/Ui"

cat >"$fixture/Quickshell/qmldir" <<'EOF'
module Quickshell
singleton Quickshell 1.0 Quickshell.qml
singleton DesktopEntries 1.0 DesktopEntries.qml
EOF
cat >"$fixture/Quickshell/Quickshell.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  function env(name) { return "" }
  function iconPath(name, fallback) { return "" }
}
EOF
cat >"$fixture/Quickshell/DesktopEntries.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  readonly property QtObject applications: QtObject { readonly property var values: [] }
  function heuristicLookup(name) { return null }
}
EOF

cat >"$fixture/qs/Commons/qmldir" <<'EOF'
module qs.Commons
singleton Color 1.0 Color.qml
singleton Style 1.0 Style.qml
singleton Util 1.0 Util.qml
singleton Border 1.0 Border.qml
singleton I18n 1.0 I18n.qml
EOF
cat >"$fixture/qs/Commons/Color.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  readonly property color foreground: "#e0e0e0"
  readonly property color background: "#181818"
  readonly property color accent: "#5294e2"
  readonly property color urgent: "#e06c75"
  readonly property QtObject notifications: QtObject {
    readonly property color background: "#181818"
    readonly property color text: "#e0e0e0"
    readonly property color border: "#303030"
    readonly property color countdown: "#5294e2"
  }
}
EOF
cat >"$fixture/qs/Commons/Style.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  readonly property int cornerRadius: 0
  readonly property QtObject font: QtObject {
    readonly property string family: "monospace"
    readonly property int caption: 10
    readonly property int bodySmall: 11
    readonly property int body: 12
    readonly property int title: 14
    readonly property int icon: 14
    readonly property int displayLarge: 28
  }
  readonly property QtObject spacing: QtObject {
    readonly property int controlHeight: 28
  }
  function space(px) { return Math.max(1, Math.round(Number(px) || 0)) }
  function duration(ms) { return 0 }
  readonly property var easeOut: [0.23, 1.0, 0.32, 1.0, 1.0, 1.0]
  function normalFillFor(fg) { return Qt.rgba(fg.r, fg.g, fg.b, 0.04) }
  function hoverFillFor(fg) { return Qt.rgba(fg.r, fg.g, fg.b, 0.08) }
}
EOF
cat >"$fixture/qs/Commons/Util.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  function fileUrl(p) { return p ? "file://" + p : "" }
  function alpha(c, a) { return Qt.rgba(c.r, c.g, c.b, a) }
}
EOF
cat >"$fixture/qs/Commons/Border.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  function none() { return { top: 0, right: 0, bottom: 0, left: 0, color: "transparent" } }
  function surfaceSpec(s, k, color, width) { return { top: width, right: width, bottom: width, left: width, color: color } }
  function top(spec) { return spec.top || 0 }
  function right(spec) { return spec.right || 0 }
  function bottom(spec) { return spec.bottom || 0 }
  function left(spec) { return spec.left || 0 }
  function needsOverlay(spec) { return false }
  function canUseNative(spec) { return true }
  function color(spec) { return spec.color || "transparent" }
  function uniformWidth(spec) { return spec.top || 0 }
}
EOF
cat >"$fixture/qs/Commons/I18n.qml" <<'EOF'
pragma Singleton
import QtQuick
QtObject {
  readonly property bool rightToLeft: false
  readonly property string formatLocale: "C"
  function t(key) { return key }
  function formatNumber(n) { return String(n) }
}
EOF

cat >"$fixture/qs/Ui/qmldir" <<'EOF'
module qs.Ui
BorderSurface 1.0 BorderSurface.qml
BorderOverlay 1.0 BorderOverlay.qml
EOF
cp "$ROOT/shell/Commons/BorderGeometry.js" "$fixture/qs/Commons/"
cp "$ROOT/shell/Ui/BorderSurface.qml" "$ROOT/shell/Ui/BorderOverlay.qml" "$fixture/qs/Ui/"
ln -s "$ROOT/shell/plugins/notifications" "$fixture/notifications"

cat >"$fixture/tst_toast_touch.qml" <<'EOF'
import QtQuick
import QtTest
import "notifications"

Item {
  id: harness
  width: 480
  height: 400

  property int dismissedCount: 0
  property real dismissedOffsetX: 0
  property real dismissedOffsetY: 0
  property int expiredCount: 0
  property int activatedCount: 0
  property var invokedActions: []
  property var toast: null

  Component {
    id: toastComponent
    Toast {
      x: 40
      y: 140
      baseWidth: 380
      row: ({
        key: "n1",
        app: "Chat",
        source: "Chat",
        summary: "Hello there",
        body: "Tap to open or hold to read",
        bodyRich: "Tap to open or hold to read",
        urgency: 1,
        ts: Math.floor(Date.now() / 1000),
        duration: 1200
      })
      actions: [{ id: "reply", text: "Open" }]
      place: ({ y: 0, scale: 1, opacity: 1, z: 1, front: true, hidden: false, leaving: false })
      drawnHeight: targetHeight
      onDismissed: {
        harness.dismissedOffsetX = swipeOffsetX
        harness.dismissedOffsetY = swipeOffsetY
        harness.dismissedCount += 1
      }
      onExpired: harness.expiredCount += 1
      onActivated: harness.activatedCount += 1
      onActionInvoked: function(id) { harness.invokedActions = harness.invokedActions.concat([id]) }
    }
  }

  TestCase {
    name: "ToastTouch"
    when: windowShown

    function init() {
      harness.dismissedCount = 0
      harness.dismissedOffsetX = 0
      harness.dismissedOffsetY = 0
      harness.expiredCount = 0
      harness.activatedCount = 0
      harness.invokedActions = []
      if (harness.toast) {
        harness.toast.destroy()
        harness.toast = null
      }
      harness.toast = toastComponent.createObject(harness)
      verify(harness.toast !== null)
      waitForRendering(harness.toast)
    }

    function cleanup() {
      if (harness.toast) {
        harness.toast.destroy()
        harness.toast = null
      }
    }

    function test_touch_hold_pauses_expiry() {
      var c = harness.toast
      compare(c.fingerHeld, false)
      compare(c.ticking, true)

      var cx = Math.round(c.width / 2)
      var cy = Math.round(c.height / 3)
      var touch = touchEvent(c)
      touch.press(0, c, cx, cy)
      touch.commit()

      compare(c.fingerHeld, true, "fingerHeld becomes true on touch press")
      compare(c.ticking, false, "ticking pauses while fingerHeld")
      var heldRemaining = c.remaining
      // Hold past both Qt's pressAndHoldInterval (800ms) and the card's 1200ms duration.
      wait(1400)
      compare(c.remaining, heldRemaining, "remaining does not decrease while held")
      compare(harness.expiredCount, 0)
      compare(harness.activatedCount, 0, "holding does not activate toast")

      touch.release(0, c, cx, cy)
      touch.commit()
      compare(c.fingerHeld, false, "fingerHeld clears on release")
      compare(c.ticking, true, "ticking resumes after release")
      compare(harness.activatedCount, 0, "releasing a touch hold does not activate toast")
      compare(harness.dismissedCount, 0, "releasing a touch hold does not dismiss toast")
      tryCompare(harness, "expiredCount", 1, 2200)
    }

    function test_hovered_pauses_expiry_and_mouse_does_not_set_fingerHeld() {
      var c = harness.toast
      compare(c.ticking, true)
      c.hovered = true
      compare(c.ticking, false, "hovered pauses ticking")
      c.hovered = false
      compare(c.ticking, true)

      var cx = Math.round(c.width / 2)
      var cy = Math.round(c.height / 3)
      mousePress(c, cx, cy)
      compare(c.fingerHeld, false, "mouse press does not activate touch-only fingerHeld")
      mouseRelease(c, cx, cy)
      compare(harness.activatedCount, 1, "mouse left-click still activates toast")

      // A slow mouse click held past pressAndHoldInterval still activates on release.
      mousePress(c, cx, cy)
      wait(1000)
      compare(c.fingerHeld, false, "slow mouse press keeps fingerHeld false")
      mouseRelease(c, cx, cy)
      compare(harness.activatedCount, 2, "slow mouse click still activates toast")

      mouseClick(c, cx, cy, Qt.RightButton)
      compare(harness.dismissedCount, 1, "mouse right-click still dismisses toast")
    }

    function test_touch_tap_activates_toast_and_action_button() {
      var c = harness.toast
      var cx = Math.round(c.width / 2)
      var cy = Math.round(c.height / 3)
      var touch = touchEvent(c)
      touch.press(0, c, cx, cy)
      touch.commit()
      touch.release(0, c, cx, cy)
      touch.commit()
      compare(harness.activatedCount, 1, "touch tap activates toast")
      compare(harness.dismissedCount, 0)

      // A tap that drifts within the 12px drag threshold still activates.
      touch = touchEvent(c)
      touch.press(0, c, cx, cy)
      touch.commit()
      touch.move(0, c, cx + 8, cy)
      touch.commit()
      touch.release(0, c, cx + 8, cy)
      touch.commit()
      compare(harness.activatedCount, 2, "touch tap with 8px drift still activates toast")
      compare(harness.dismissedCount, 0)

      // Tap inside the bottom action bar invokes the action, not card activation.
      var ay = Math.round(c.height - 12)
      touch = touchEvent(c)
      touch.press(0, c, cx, ay)
      touch.commit()
      touch.release(0, c, cx, ay)
      touch.commit()
      compare(harness.invokedActions.length, 1, "touch tap invokes action button")
      compare(harness.invokedActions[0], "reply")
      compare(harness.activatedCount, 2, "action button tap does not fall through to activate")
    }

    function test_touch_tap_close_button_when_hovered() {
      var c = harness.toast
      c.hovered = true
      wait(16)
      // Top-right close button area inside the card.
      var sx = Math.round(c.width - 20)
      var sy = 20
      var touch = touchEvent(c)
      touch.press(0, c, sx, sy)
      touch.commit()
      touch.release(0, c, sx, sy)
      touch.commit()
      compare(harness.dismissedCount, 1, "touch tap on visible close button dismisses toast")
      compare(harness.activatedCount, 0, "close button tap does not activate toast")
    }

    function test_swipe_up_dismisses_and_locks_axis() {
      var c = harness.toast
      var cx = Math.round(c.width / 2)
      var cy = Math.round(c.height / 2)
      var touch = touchEvent(c)
      touch.press(0, c, cx, cy)
      touch.commit()
      wait(16)
      for (var step = 1; step <= 6; step++) {
        touch.move(0, c, cx + (step > 2 ? (step - 2) * 14 : 1), cy - step * 10)
        touch.commit()
        wait(16)
      }
      compare(c.swipeAxis, "y", "axis locked to vertical upward")
      verify(c.swipeOffsetY <= -50, "toast translated upward")
      compare(c.swipeOffsetX, 0, "horizontal offset stays 0 during vertical lock")
      compare(c.ticking, false, "ticking paused while dragging")
      touch.release(0, c, cx + 56, cy - 60)
      touch.commit()
      wait(16)
      compare(harness.dismissedCount, 1, "swipe up past threshold dismisses")
      compare(harness.activatedCount, 0, "swipe up does not activate")
      compare(harness.dismissedOffsetX, 0, "vertical swipe keeps horizontal offset 0 on dismiss")
      verify(harness.dismissedOffsetY <= -50, "vertical swipe preserves displacement when dismissed fires")
      compare(c.swipeOffsetX, 0)
      verify(c.swipeOffsetY <= -50, "vertical swipe keeps displacement through exit animation")
      compare(c.swipeAxis, "")
    }

    function test_swipe_up_short_snaps_back_without_activating() {
      var c = harness.toast
      var cx = Math.round(c.width / 2)
      var cy = Math.round(c.height / 2)
      var touch = touchEvent(c)
      touch.press(0, c, cx, cy)
      touch.commit()
      wait(16)
      touch.move(0, c, cx, cy - 10)
      touch.commit()
      wait(16)
      touch.move(0, c, cx, cy - 20)
      touch.commit()
      wait(16)
      compare(c.swipeAxis, "y")
      compare(c.swipeOffsetY, -20)
      touch.release(0, c, cx, cy - 20)
      touch.commit()
      wait(16)
      compare(harness.dismissedCount, 0, "short swipe up does not dismiss")
      compare(harness.activatedCount, 0, "short swipe up does not activate")
      compare(c.swipeOffsetY, 0)
      compare(c.swipeAxis, "")
    }

    function test_swipe_down_untouched() {
      var c = harness.toast
      var cx = Math.round(c.width / 2)
      var cy = Math.round(c.height / 2)
      var touch = touchEvent(c)
      touch.press(0, c, cx, cy)
      touch.commit()
      wait(16)
      for (var step = 1; step <= 6; step++) {
        touch.move(0, c, cx + 2, cy + step * 10)
        touch.commit()
        wait(16)
      }
      compare(c.swipeAxis, "down", "downward drag locked to ignored down axis")
      compare(c.swipeOffsetX, 0, "no X movement on swipe down")
      compare(c.swipeOffsetY, 0, "no Y movement on swipe down")
      // Reversing upward within the same downward drag stays ignored.
      touch.move(0, c, cx + 2, cy - 60)
      touch.commit()
      wait(16)
      compare(c.swipeOffsetY, 0)
      touch.release(0, c, cx + 2, cy - 60)
      touch.commit()
      wait(16)
      compare(harness.dismissedCount, 0, "swipe down does not dismiss")
      compare(harness.activatedCount, 0, "swipe down does not activate")
      compare(c.swipeOffsetX, 0)
      compare(c.swipeOffsetY, 0)
      compare(c.swipeAxis, "")
    }

    function test_swipe_horizontal_dismisses_and_locks_axis() {
      var c = harness.toast
      var cx = Math.round(c.width / 2)
      var cy = Math.round(c.height / 2)
      var touch = touchEvent(c)
      touch.press(0, c, cx, cy)
      touch.commit()
      wait(16)
      for (var step = 1; step <= 11; step++) {
        touch.move(0, c, cx + step * 10, cy - (step > 2 ? (step - 2) * 8 : 1))
        touch.commit()
        wait(16)
      }
      compare(c.swipeAxis, "x", "axis locked to horizontal")
      verify(c.swipeOffsetX >= 100, "toast translated horizontally")
      compare(c.swipeOffsetY, 0, "vertical offset stays 0 during horizontal lock")
      touch.release(0, c, cx + 110, cy - 72)
      touch.commit()
      wait(16)
      compare(harness.dismissedCount, 1, "horizontal swipe past threshold dismisses")
      compare(harness.activatedCount, 0, "horizontal swipe does not activate")
      verify(harness.dismissedOffsetX >= 100, "horizontal swipe preserves displacement when dismissed fires")
      compare(harness.dismissedOffsetY, 0, "horizontal swipe keeps vertical offset 0 on dismiss")
      verify(c.swipeOffsetX >= 100, "horizontal swipe keeps displacement through exit animation")
      compare(c.swipeOffsetY, 0)
      compare(c.swipeAxis, "")

      // An in-place replacement update resets any preserved swipe displacement.
      c.row = ({
        key: "n1",
        app: "Chat",
        source: "Chat",
        summary: "Updated hello",
        body: "Replacement arrived",
        bodyRich: "Replacement arrived",
        urgency: 1,
        ts: Math.floor(Date.now() / 1000) + 1,
        duration: 1200
      })
      compare(c.swipeOffsetX, 0, "replacement update resets swipe X displacement")
      compare(c.swipeOffsetY, 0, "replacement update resets swipe Y displacement")
    }

    function test_swipe_horizontal_short_snaps_back_without_activating() {
      var c = harness.toast
      var cx = Math.round(c.width / 2)
      var cy = Math.round(c.height / 2)
      var touch = touchEvent(c)
      touch.press(0, c, cx, cy)
      touch.commit()
      wait(16)
      touch.move(0, c, cx + 10, cy)
      touch.commit()
      wait(16)
      touch.move(0, c, cx + 25, cy)
      touch.commit()
      wait(16)
      compare(c.swipeAxis, "x")
      compare(c.swipeOffsetX, 25)
      touch.release(0, c, cx + 25, cy)
      touch.commit()
      wait(16)
      compare(harness.dismissedCount, 0, "short horizontal swipe does not dismiss")
      compare(harness.activatedCount, 0, "short horizontal swipe does not activate")
      compare(c.swipeOffsetX, 0, "short horizontal swipe resets X offset")
      compare(c.swipeOffsetY, 0, "short horizontal swipe keeps Y offset 0")
      compare(c.swipeAxis, "")
    }
  }
}
EOF

output=$(QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORMTHEME= QT_QUICK_BACKEND=software \
  "$qml_test_runner" -import "$fixture" -input "$fixture/tst_toast_touch.qml" -o -,txt 2>&1) ||
  fail "toast touch hold and axis-locked swipe dismissal work" "$output"
printf '%s\n' "$output" | sed -n '/^Totals:/p'
pass "toast touch hold and axis-locked swipe dismissal work"
