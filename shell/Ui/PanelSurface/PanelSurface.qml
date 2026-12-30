pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.Commons

// One transparent overlay window per output that every KeyboardPanel and bar
// tooltip draws into. Quickshell destroys a layer-shell or popup window when
// it hides, freeing the Wayland surface, GL context, swapchain, and glyph
// atlas (~100-240 ms rebuild on every open/switch on NVIDIA, and ~15-40 ms on
// Mesa, plus N-1 dismissal windows on multi-monitor setups).
//
// Each output's window is created lazily the first time the pointer reaches a
// panel icon, a tooltip shows, or a panel opens, and stays mapped without
// resizing. It owns only window-level state: the input region (whole screen
// minus the bar strip while any non-yielding panel is open; nothing while
// idle), surface-level keyboard focus priming (so switching panels on the same
// output stays focused without Exclusive churn or focus flicker to windows
// underneath), a single outside-click dismissal catcher per output, and
// stepping aside under a real fullscreen window while idle so Hyprland can
// direct-scanout games and video.
Singleton {
  id: root

  property bool wanted: false
  // Every panel that has opened, oldest open first.
  property var panels: []
  // Every live KeyboardPanel, opened or not, so each output knows its bar edge
  // and thickness before any panel opens.
  property var known: []
  // Output name -> true while a bar tooltip is shown on that output.
  property var tooltipOutputs: ({})
  property int stackTop: 0
  // Output name -> the item cards and tooltips on that output are parented to.
  property var layers: ({})
  // Output name -> its PanelWindow.
  property var windows: ({})

  // Moves the panel to the top and returns its z, so the card that opened last
  // is drawn over one still fading out.
  function raise(panel) {
    wanted = true
    panels = panels.filter(function(p) { return p !== panel }).concat([panel])
    return ++stackTop
  }

  function track(panel) {
    if (known.indexOf(panel) === -1) known = known.concat([panel])
  }

  function forget(panel) {
    panels = panels.filter(function(p) { return p !== panel })
    known = known.filter(function(p) { return p !== panel })
  }

  function setTooltipActive(outputName, active) {
    if (!outputName) return
    var current = !!tooltipOutputs[outputName]
    if (current === !!active) return
    var next = Object.assign({}, tooltipOutputs)
    if (active) next[outputName] = true
    else delete next[outputName]
    tooltipOutputs = next
  }

  function openPanelFor(outputName) {
    if (!outputName) return null
    for (var i = panels.length - 1; i >= 0; i--) {
      var p = panels[i]
      if (p && p.open && onOutput(p, outputName)) return p
    }
    return null
  }

  function closeHolding() {
    var openPanels = panels.filter(function(p) { return p && p.open && !p.yielding })
    for (var i = 0; i < openPanels.length; i++) openPanels[i].close()
  }

  // A yielding panel (see KeyboardPanel.yielding) stays on show but doesn't
  // close on a click elsewhere, so only the others need the whole screen.
  readonly property bool anyHolding: panels.some(function(p) { return p.open && !p.yielding })
  readonly property bool anyAnimating: panels.some(function(p) { return p.animating })

  function onOutput(panel, name) {
    return !!panel.screen && panel.screen.name === name
  }

  // Only a real fullscreen window covering the output steps the surface aside
  // (for direct scanout) and clears the bar strip: a maximized window
  // (fullscreen == 1) or an off-viewport scrolling column still sets
  // workspace.hasFullscreen, while a non-fullscreen special workspace exposes
  // the bar above a fullscreen window beneath it.
  function fullscreenOn(output) {
    var monitor = Hyprland.monitorFor(output)
    var workspace = monitor ? monitor.activeWorkspace : null
    var ipc = monitor ? monitor.lastIpcObject : null
    if (!workspace || !ipc) return false
    var special = ipc.specialWorkspace ? ipc.specialWorkspace.name : ""
    if (!special && !workspace.hasFullscreen) return false
    var toplevels = Hyprland.toplevels.values || []
    for (var i = 0; i < toplevels.length; i++) {
      var tl = toplevels[i]
      if (!tl || !tl.workspace) continue
      if (special) {
        if (tl.workspace.name !== special) continue
      } else if (tl.workspace.id !== workspace.id) {
        continue
      }
      var tIpc = tl.lastIpcObject
      if (!tIpc || (Number(tIpc.fullscreen) & 2) === 0 || !tIpc.at || !tIpc.size) continue
      // IPC geometry rounds logical pixels at fractional scales.
      if (tIpc.at[0] <= ipc.x + 1 && tIpc.at[1] <= ipc.y + 1
          && tIpc.at[0] + tIpc.size[0] >= ipc.x + output.width - 1
          && tIpc.at[1] + tIpc.size[1] >= ipc.y + output.height - 1) return true
    }
    return false
  }

  function panelName(panel) {
    return String(panel.owner && (panel.owner.moduleName || panel.owner.ipcTarget) || "")
  }

  // Which panels are drawn, for scripts: the windows stay mapped between opens,
  // so the compositor can't tell.
  ShellIpc {
    target: "panels"

    function probe(): string {
      return JSON.stringify({
        open: root.panels.filter(function(p) { return p.open }).map(root.panelName),
        drawn: root.panels.filter(function(p) { return p.inUse }).map(root.panelName),
        surfaces: Object.keys(root.windows).map(function(name) {
          return { display: name, mapped: root.windows[name].visible && root.windows[name].backingWindowVisible }
        }) })
    }
  }

  Variants {
    model: root.wanted ? Quickshell.screens : []

    delegate: Component {
      PanelWindow {
        id: surface
        required property var modelData
        readonly property string outputName: modelData.name
        readonly property var openPanel: root.openPanelFor(surface.outputName)
        readonly property var holdingPanel: openPanel && !openPanel.yielding ? openPanel : null
        readonly property bool drawing: root.panels.some(function(p) { return p.inUse && root.onOutput(p, surface.outputName) })
        readonly property bool tooltipHere: !!root.tooltipOutputs[surface.outputName]
        readonly property bool underFullscreen: root.fullscreenOn(modelData)

        // Where this output's bar is, from a panel on it: the built-in bar's
        // first, since only it knows its notch floor and hidden state.
        readonly property var barSource: {
          var any = null
          for (var i = 0; i < root.known.length; i++) {
            var p = root.known[i]
            if (!p.bar || !root.onOutput(p, surface.outputName)) continue
            if (typeof p.bar.barSizeFor === "function") return p
            if (!any) any = p
          }
          return any
        }
        readonly property string barPos: barSource ? barSource.barPos : "top"
        // A fullscreen window covers the bar, so there is no bar to click there.
        readonly property real barStrip: barSource && !underFullscreen ? barSource.barStripSize : 0
        readonly property bool barVertical: barPos === "left" || barPos === "right"

        // Prime with Exclusive when a non-yielding panel acquires focus (first
        // open, resuming from yielding, or switching after an app took Wayland
        // keyboard focus), then settle on OnDemand. Switching while this
        // surface already holds Wayland focus stays OnDemand without bouncing
        // keyboard interactivity or flickering focus to windows beneath.
        property bool focusPrimed: false

        Timer {
          id: focusPrimeTimer
          interval: 75
          onTriggered: if (surface.holdingPanel) surface.focusPrimed = true
        }

        function syncFocusPrime() {
          if (!holdingPanel) {
            focusPrimeTimer.stop()
            focusPrimed = false
          } else if (!focusPrimed || !layer.Window.active) {
            focusPrimed = false
            if (backingWindowVisible) focusPrimeTimer.restart()
          }
        }

        function pressBarPoint(px, py, button) {
          var bar = barSource ? barSource.bar : null
          return !!bar && typeof bar.pressBarPoint === "function"
            && bar.pressBarPoint(modelData, px, py, button)
        }

        onHoldingPanelChanged: syncFocusPrime()
        onBackingWindowVisibleChanged: {
          if (holdingPanel && !focusPrimed && backingWindowVisible) focusPrimeTimer.restart()
        }

        screen: modelData
        visible: drawing || tooltipHere || root.anyHolding || !underFullscreen
        color: "transparent"
        exclusionMode: ExclusionMode.Ignore
        anchors {
          top: true
          bottom: true
          left: true
          right: true
        }

        WlrLayershell.namespace: "omarchy-keyboard-panel"
        WlrLayershell.layer: WlrLayer.Overlay
        // An output with no holding panel takes no focus: it only catches
        // outside clicks that close a panel open on another output.
        WlrLayershell.keyboardFocus: holdingPanel
          ? (focusPrimed ? WlrKeyboardFocus.OnDemand : WlrKeyboardFocus.Exclusive)
          : WlrKeyboardFocus.None

        // The bar strip is left out while a panel is open so clicks on the bar
        // reach every widget (first-party, third-party, or on another monitor)
        // directly; the bar closes the panel on clicks that miss widgets. A
        // yielding panel takes clicks on its card alone.
        readonly property bool yieldingHere: !!openPanel && openPanel.yielding
        readonly property real surfaceW: width > 0 ? width : modelData.width
        readonly property real surfaceH: height > 0 ? height : modelData.height
        mask: Region {
          item: surface.yieldingHere ? surface.openPanel.cardItem : null
          width: !surface.yieldingHere && root.anyHolding ? surface.surfaceW : 0
          height: !surface.yieldingHere && root.anyHolding ? surface.surfaceH : 0

          Region {
            x: surface.barPos === "right" ? surface.surfaceW - surface.barStrip : 0
            y: surface.barPos === "bottom" ? surface.surfaceH - surface.barStrip : 0
            width: !surface.yieldingHere && root.anyHolding
              ? (surface.barVertical ? surface.barStrip : surface.surfaceW) : 0
            height: !surface.yieldingHere && root.anyHolding
              ? (surface.barVertical ? surface.surfaceH : surface.barStrip) : 0
            intersection: Intersection.Subtract
          }
        }

        // Single outside-click dismissal catcher for this output (both when
        // holding a panel locally and when dismissing one on another output).
        MouseArea {
          anchors.fill: parent
          enabled: !surface.yieldingHere && root.anyHolding
          acceptedButtons: Qt.AllButtons
          onPressed: function(mouse) {
            // During the brief initial Exclusive focus prime on a fresh open,
            // Hyprland routes clicks on the bar strip here instead of the bar.
            // Hand those to the bar so fast clicks still switch panels in one click.
            if (surface.holdingPanel && !surface.focusPrimed
                && surface.pressBarPoint(mouse.x, mouse.y, mouse.button)) {
              return
            }
            // During a render-thread shrink morph, clicks on the visible card
            // area outside the card's final bounds should not dismiss the panel.
            if (surface.holdingPanel && surface.holdingPanel.morphing
                && surface.holdingPanel.containsLiveCardPoint(mouse.x, mouse.y)) {
              return
            }
            root.closeHolding()
          }
        }

        Item {
          id: layer
          anchors.fill: parent
        }

        Component.onCompleted: {
          root.layers = Object.assign({}, root.layers, { [outputName]: layer })
          root.windows = Object.assign({}, root.windows, { [outputName]: surface })
          syncFocusPrime()
        }
        Component.onDestruction: {
          if (root.layers[outputName] === layer) {
            var layers = Object.assign({}, root.layers)
            delete layers[outputName]
            root.layers = layers
          }
          if (root.windows[outputName] === surface) {
            var windows = Object.assign({}, root.windows)
            delete windows[outputName]
            root.windows = windows
          }
        }
      }
    }
  }
}
