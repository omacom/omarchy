import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Welcome: the first-login onboarding tour for Omarchy, re-openable any time
// from Setup > Welcome or `omarchy launch welcome`. docs/welcome.md covers the
// flow and IPC reply contract.
//
//   omarchy-shell shell summon omarchy.welcome '{}'
Item {
  id: root

  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  property var shell: null
  property var manifest: null

  property bool opened: false
  property bool hasOpenedOnce: false
  // Each opening owns its reply directory and cancellation rights.
  property string reply: ""
  // Whether this request has actually appeared on screen.
  property bool seen: false
  property var screens: ({})
  // First login follows the overlay through replacements. Its launcher can
  // still cancel only the opening it requested.
  property var firstRun: null

  function open(payloadJson) {
    var payload = {}
    try { payload = JSON.parse(payloadJson || "{}") || {} } catch (e) {}

    if (Number(payload.expires) > 0 && Date.now() / 1000 > Number(payload.expires)) {
      if (!opened) Qt.callLater(function() { if (!root.opened) root.dismiss() })
      return
    }

    var reopen = hasOpenedOnce
    var replacing = opened
    hasOpenedOnce = true

    release(replacing)
    reply = String(payload.reply || "")
    if (payload.firstRun && reply && !firstRun)
      firstRun = { reply: reply, screens: {}, seen: false }
    if (opened && panel.contentRevealed) {
      var request = reply
      Qt.callLater(function() {
        if (root.opened && root.reply === request) root.seen = true
      })
    }

    if (reopen) data.reload()
    card.start()
    opened = true
    Qt.callLater(function() {
      if (root.opened) keys.forceActiveFocus()
    })
  }

  function close() {
    data.detachPendingTheme()
    opened = false
    release(false)
  }

  // Whether `omarchy-shell omarchy.agents open` has a live handler to reach.
  function agentsPanelThere() {
    var handler = IpcRegistry.handlerFor("omarchy.agents")
    return !!handler && IpcRegistry.declaredFunctions(handler).indexOf("open") !== -1 && handler.open.length === 0
  }

  function answer(directory, markers, replaced) {
    var names = Object.keys(markers)
    if (replaced) names.push("replaced")
    names.push("closed")
    Quickshell.execDetached(["touch", "--"].concat(names.map(function(name) { return directory + "/" + name })))
  }

  function release(wasReplaced) {
    if (seen) {
      if (firstRun) {
        Object.assign(firstRun.screens, screens)
        firstRun.seen = true
      }
      if (reply && (!firstRun || reply !== firstRun.reply)) answer(reply, screens, wasReplaced)
    }
    if (!wasReplaced && firstRun) {
      if (firstRun.seen) answer(firstRun.reply, firstRun.screens, false)
      firstRun = null
    }
    reply = ""
    seen = false
    screens = ({})
  }

  function state(request) {
    if (!opened) return "other"
    if (firstRun && request === firstRun.reply) return firstRun.seen || seen ? "shown" : "opening"
    if (String(request).startsWith("/") && request !== reply) return "other"
    return seen ? "shown" : "opening"
  }

  function currentStep() {
    if (!opened || !seen) return ""
    if (card.onSplash) return "splash"
    return card.onSummary ? "ready" : card.step.id
  }

  function cancel(request) {
    if (opened && reply !== "" && request === reply) dismiss()
  }

  function dismiss() {
    data.detachPendingTheme()
    if (shell && typeof shell.hide === "function") shell.hide((manifest && manifest.id) || "omarchy.welcome")
    else close()
  }

  function finish(argv) {
    // Close the overlay before launching anything so terminals or panels never
    // open behind Welcome.
    dismiss()
    if (argv && argv.length > 0) Util.execArgv(argv)
  }

  WelcomeData {
    id: data
    omarchyPath: root.omarchyPath
  }

  OverlayWindow {
    id: panel
    shown: root.opened
    WlrLayershell.namespace: "omarchy-welcome"

    onContentRevealedChanged: {
      if (!contentRevealed) return
      root.seen = true
      card.entered()
    }

    // Re-assert focus if a live theme switch reloads Hyprland underneath us.
    Connections {
      target: Commons.Color
      function onBackgroundChanged() {
        if (root.opened) Qt.callLater(function() { if (root.opened) keys.forceActiveFocus() })
      }
    }

    Rectangle {
      anchors.fill: parent
      color: Commons.Color.menu.scrim
    }

    // Stray clicks outside the tour card should not discard choices in progress.
    MouseArea {
      anchors.fill: parent
    }

    Item {
      id: keys
      anchors.fill: parent
      focus: true

      Keys.onPressed: function(event) {
        if (card.handleKey(event)) event.accepted = true
      }

      WelcomeCard {
        id: card
        anchors.centerIn: parent
        steps: data.steps
        currentTheme: data.selectedTheme
        initialTheme: data.initialTheme
        applyingTheme: data.applyingTheme
        agentsAvailable: data.agentsAvailable
        ready: data.ready
        readonly property real fit: Math.min(1, (keys.width - Style.space(32)) / width, (keys.height - Style.space(32)) / height)
        scale: fit * (panel.contentRevealed ? 1 : 0.97)
        opacity: panel.contentRevealed ? 1 : 0

        Behavior on scale {
          enabled: panel.contentRevealed
          NumberAnimation { duration: Style.duration(180); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
        }
        Behavior on opacity {
          enabled: panel.contentRevealed
          NumberAnimation { duration: Style.duration(180); easing.type: Easing.OutCubic }
        }

        onDismissed: root.dismiss()
        onAboutToList: data.agentsPanel = root.agentsPanelThere()
        onThemeRequested: function(themeId, immediate) { data.applyTheme(themeId, immediate) }
        onFlushPendingTheme: data.flushPendingTheme()
        onStepViewed: function(stepId) {
          if (stepId === "keys") root.screens["seen-keys"] = true
          else if (stepId === "theme") root.screens["seen-theme"] = true
          else if (stepId === "ready" && data.agentsAvailable) root.screens["seen-agent"] = true
        }
        onFinished: function(argv) { root.finish(argv) }
      }
    }
  }
}
