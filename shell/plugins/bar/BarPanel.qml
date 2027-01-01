import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import QtQml.Models
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "BarModel.js" as BarModel

// Per-screen bar PanelWindow, tooltip popup, section layouts, widget pool,
// and module slots.
PanelWindow {
  id: barWindow

  required property var bar

  onWidthChanged: barWindow.bar.noteWidgetsMoved()
  onHeightChanged: barWindow.bar.noteWidgetsMoved()

  // Hiding parks the bar just past its screen edge instead of unmapping it.
  // Unmapping frees the layer surface and the whole scene graph, so every
  // reveal has to rebuild them — new surface, re-shaped glyphs, re-uploaded
  // textures — which measures ~150ms against ~20ms to tear down. Parking
  // keeps the surface alive, so showing is only a margin change.
  //
  // A top bar that can't tell its notch floor yet waits for Hyprland's mode
  // before it maps (see BarModel.cutoutPending), so it maps at its floor
  // instead of growing once the windows are laid out. The wait ends once, for
  // good: when the mode settles it, or after two seconds without one.
  property string surfaceEdge: barWindow.bar.position
  readonly property bool surfaceVertical: surfaceEdge === "left" || surfaceEdge === "right"
  property bool reanchoring: false
  visible: !reanchoring && (cutoutWaitOver || !cutoutPending)
  // An explicit zone instead of Auto, so it moves with the surface's
  // thickness in the same commit (settle below).
  exclusionMode: barWindow.bar.barHidden ? ExclusionMode.Ignore : ExclusionMode.Normal
  exclusiveZone: surfaceThickness

  // sameWindow, not identity: the drag records the QsWindow interface of
  // the slot's window, which is not this PanelWindow object itself.
  readonly property bool dragActive: (barWindow.bar.barDragSource !== null && barWindow.bar.sameWindow(barWindow.bar.barDragWindow, barWindow)) ||
    (barWindow.bar.barMoveActive && barWindow.bar.sameWindow(barWindow.bar.barMoveWindow, barWindow))

  // Parked by its whole thickness, so none of it stays on screen however
  // thick a notch floor makes it.
  // qmllint disable unresolved-type
  margins {
    top: barWindow.bar.barHidden && barWindow.surfaceEdge === "top" ? -barWindow.surfaceThickness : 0
    bottom: barWindow.bar.barHidden && barWindow.surfaceEdge === "bottom" ? -barWindow.surfaceThickness : 0
    left: barWindow.bar.barHidden && barWindow.surfaceEdge === "left" ? -barWindow.surfaceThickness : 0
    right: barWindow.bar.barHidden && barWindow.surfaceEdge === "right" ? -barWindow.surfaceThickness : 0
  }
  // qmllint enable unresolved-type

  anchors {
    top: barWindow.surfaceEdge === "top" || barWindow.surfaceVertical
    bottom: barWindow.surfaceEdge === "bottom" || barWindow.surfaceVertical
    left: barWindow.surfaceEdge === "left" || !barWindow.surfaceVertical
    right: barWindow.surfaceEdge === "right" || !barWindow.surfaceVertical
  }

  readonly property var panelMode: barWindow.bar.panelModeFor(screen)

  readonly property bool centerBesideRight: BarModel.centerBesideRight(barWindow.bar.displayCutouts, barWindow.bar.position, screen.name, screen.width, screen.height, screen.devicePixelRatio, panelMode, Style.bar.notchWidth)
  // The width of a display notch of known width in the middle of the bar, or
  // 0. The center sections split around it.
  readonly property real notchSpan: BarModel.notchSpan(barWindow.bar.displayCutouts, barWindow.bar.position, screen.name, screen.width, screen.height, screen.devicePixelRatio, panelMode, Style.bar.notchWidth)

  readonly property bool cutoutPending: BarModel.cutoutPending(barWindow.bar.displayCutouts, barWindow.bar.position, screen.name, screen.width, screen.height, screen.devicePixelRatio, panelMode)
  property bool cutoutWaitOver: false
  onCutoutPendingChanged: if (!cutoutPending) cutoutWaitOver = true

  Timer {
    interval: 2000
    running: barWindow.cutoutPending && !barWindow.cutoutWaitOver
    onTriggered: barWindow.cutoutWaitOver = true
  }

  // The same thickness the bar publishes for its screen (screenBarSizes).
  readonly property int thickness: barWindow.bar.thicknessFor(screen)

  // The surface is the strip and nothing more: a drag that strays off it
  // keeps the pointer because the compositor holds a pressed surface's
  // pointer focus until release. Omarchy's Hyprland carries that for an
  // empty workspace (held-pointer-without-keyboard-focus.patch); stock
  // Hyprland drops it there unless something holds keyboard focus.
  //
  // A resize, moving to a side edge or changing thickness, commits the new
  // size with the last buffer still attached, and Hyprland draws that
  // buffer across the new size until a frame at it lands: the strip laid
  // out for its new size, stretched or squeezed into the box. So a resize
  // settles: the strip turns clear, the surface resizes behind a clear
  // buffer, and the strip comes back once a frame at the new size is up.
  // Until its first frame is up the surface follows the bar directly, so a
  // bar that waits for its notch floor maps at it.
  property int surfaceThickness: thickness
  implicitWidth: surfaceVertical ? surfaceThickness : 0
  implicitHeight: surfaceVertical ? 0 : surfaceThickness

  property bool presented: false
  // clearing: waiting on a clear frame before resizing. revealing: waiting
  // on a frame at the new size before showing the strip again.
  property string settle: ""
  property int settleFrames: 0
  // A binding, so the strip is clear in the next frame whatever order the
  // position and thickness handlers run in.
  readonly property bool resizeDue: presented && (barWindow.bar.vertical !== surfaceVertical || thickness !== surfaceThickness)

  // Flipping between horizontal and vertical edges switches which axis is
  // doubly anchored (size 0 in zwlr_layer_surface_v1). Quickshell updates
  // set_size before set_anchor on the GUI thread while the render thread can
  // still commit a frame on the live surface, which Hyprland rejects with a
  // protocol error. Unmapping across the orientation flip destroys the old
  // layer surface so the new one commits its new size and anchors together
  // before rendering resumes.
  function holdSurface() {
    var nextVertical = barWindow.bar.position === "left" || barWindow.bar.position === "right"
    var remapping = surfaceVertical !== nextVertical && visible
    if (remapping) reanchoring = true
    surfaceEdge = barWindow.bar.position
    surfaceThickness = thickness
    if (remapping) reanchoring = false
    return remapping
  }

  function finishSettle() {
    settleWatchdog.stop()
    holdSurface()
    settle = ""
  }

  function requestFrame() {
    var window = barStrip.Window.window
    if (window) window.update()
  }

  // Runs once every binding on the position and thickness has caught up.
  // Mid-settle, the resize takes whatever is current when it lands. Moving
  // between opposite edges keeps the size, and with nothing on screen to
  // stretch, a resize needs no settle either.
  function follow() {
    if (!presented || settle !== "") return
    if (resizeDue && visible && !barWindow.bar.barHidden && !underFullscreen && surfaceThickness > 0 && thickness > 0) {
      settle = "clearing"
      settleFrames = 0
      settleWatchdog.restart()
      requestFrame()
    } else {
      holdSurface()
    }
  }

  Component.onCompleted: {
    if (!cutoutPending) cutoutWaitOver = true
    if (visible) surfaceEdge = barWindow.bar.position
  }
  onVisibleChanged: {
    if (reanchoring) return
    if (visible) {
      if (surfaceEdge !== barWindow.bar.position) holdSurface()
      else surfaceEdge = barWindow.bar.position
    } else if (!presented) {
      surfaceEdge = Qt.binding(function() { return barWindow.bar.position })
    }
  }
  onThicknessChanged: followLater.restart()
  Connections {
    target: barWindow.bar
    function onPositionChanged() {
      if (!barWindow.presented) {
        if (barWindow.visible && barWindow.surfaceEdge !== barWindow.bar.position) barWindow.holdSurface()
      } else {
        followLater.restart()
      }
    }
    function onBarHiddenChanged() { if (barWindow.bar.barHidden && barWindow.settle !== "") barWindow.finishSettle() }
  }

  Timer {
    id: followLater
    interval: 0
    onTriggered: barWindow.follow()
  }

  // Frames stop for a surface Hyprland isn't showing, such as one on an
  // output that went to sleep mid-settle.
  Timer {
    id: settleWatchdog
    interval: 500
    onTriggered: if (barWindow.settle !== "") barWindow.finishSettle()
  }

  Connections {
    target: !barWindow.presented && barWindow.visible ? barStrip.Window.window : null
    function onFrameSwapped() {
      barWindow.holdSurface()
      barWindow.presented = true
    }
  }

  // Counts this window's own presented frames, asking for the next each
  // time. Two after the strip turns clear, the clear one is up even with
  // an opaque frame already in flight.
  Connections {
    target: barWindow.settle !== "" ? barStrip.Window.window : null
    function onFrameSwapped() {
      barWindow.settleFrames++
      if (barWindow.settle === "clearing") {
        if (barWindow.settleFrames >= 2) {
          if (barWindow.holdSurface()) settleWatchdog.restart()
          barWindow.settle = "revealing"
          barWindow.settleFrames = 0
        }
      } else if (barWindow.resizeDue) {
        barWindow.settle = "clearing"
        barWindow.settleFrames = 0
        settleWatchdog.restart()
      } else {
        var span = barWindow.surfaceVertical ? barWindow.width : barWindow.height
        if (span === barWindow.surfaceThickness && barWindow.settleFrames >= 1) {
          barWindow.finishSettle()
          return
        }
      }
      barWindow.requestFrame()
    }
  }

  color: "transparent"
  surfaceFormat.opaque: false
  WlrLayershell.namespace: "omarchy-bar"
  WlrLayershell.layer: WlrLayer.Top

  // Grab unclaimed right presses before Qt can dereference a null activeFocusItem
  // at window (0,0). Remove once Qt ships qtdeclarative 4360d8e157 (QTBUG-146671).
  MouseArea {
    anchors.fill: parent
    acceptedButtons: Qt.RightButton
  }

  // Only drop input while fullscreen covers the screen. A special workspace
  // exposes the bar above the normal workspace beneath it.
  readonly property bool underFullscreen: {
    var monitor = Hyprland.monitorFor(screen)
    var workspace = monitor ? monitor.activeWorkspace : null
    var ipc = monitor ? monitor.lastIpcObject : null
    var special = ipc ? ipc.specialWorkspace : null
    return !!workspace && !!ipc && BarModel.fullscreenOn(Hyprland.toplevels.values,
      workspace.id, workspace.hasFullscreen, special ? special.name : null,
      { x: ipc.x, y: ipc.y, width: screen.width, height: screen.height })
  }

  Connections {
    target: barWindow.screen
    function onGeometryChanged() {
      Hyprland.refreshMonitors()
      Hyprland.refreshToplevels()
    }
  }

  // Under a fullscreen window the strip takes no input: Hyprland 0.56
  // passes the pointer through a faded top layer only while it holds the
  // layer below fullscreen, and it lifts every layer on the monitor back
  // above whenever a window on any other workspace leaves fullscreen, or
  // the layer remaps. The invisible strip would then take the clicks meant
  // for the top of the fullscreen window.
  mask: underFullscreen && !dragActive ? noInputRegion : null

  Region {
    id: noInputRegion
  }

  // The bar itself, along its screen edge.
  Item {
    id: barStrip
    opacity: barWindow.settle === "" && !barWindow.resizeDue ? 1 : 0

    x: barWindow.bar.position === "right" ? parent.width - barWindow.thickness : 0
    y: barWindow.bar.position === "bottom" ? parent.height - barWindow.thickness : 0
    width: barWindow.bar.vertical ? barWindow.thickness : parent.width
    height: barWindow.bar.vertical ? parent.height : barWindow.thickness

    // A theme's edge and texture belong to a solid bar: over a clear one they
    // would be lines across the wallpaper.
    BorderSurface {
      readonly property bool solid: !barWindow.bar.transparent && !barWindow.bar.glassy

      anchors.fill: parent
      color: barWindow.bar.transparent ? "transparent" : (barWindow.bar.glassy ? barWindow.bar.glassBackground : barWindow.bar.background)
      borderSpec: solid ? Border.surfaceSpec("bar", "border", barWindow.bar.background, 0) : Border.none()
      texture: solid ? Border.texture("bar") : null
    }

    // Fills a clear or glassy bar with the theme background while the Quake
    // console is down, along the same blend as the text (consoleBlend), so
    // the bar settles as the panel lands and clears as it retracts.
    Rectangle {
      anchors.fill: parent
      color: barWindow.bar.background
      visible: opacity > 0 && (barWindow.bar.transparent || barWindow.bar.glassy)
      opacity: barWindow.bar.consoleBlend
    }

    Loader {
      anchors.fill: parent
      sourceComponent: barWindow.bar.vertical ? verticalBar : horizontalBar
    }
  }

  PopupWindow {
    id: tooltipWindow

    visible: barWindow.visible && barWindow.bar.tooltipShown && barWindow.bar.tooltipTarget !== null && barWindow.bar.tooltipText !== "" && barWindow.bar.targetBelongsToWindow(barWindow.bar.tooltipTarget, barWindow)
    color: "transparent"
    readonly property var shadowSpec: Shadow.surfaceSpec("tooltip")
    implicitWidth: Math.ceil(tooltipBubble.implicitWidth) + shadowSpec.left + shadowSpec.right
    implicitHeight: Math.ceil(tooltipBubble.implicitHeight) + shadowSpec.top + shadowSpec.bottom
    mask: Region { item: tooltipBubble }

    // Each show maps a fresh surface at a whole-number scale before Qt receives
    // the output's fractional one. Keep the bubble transparent until it matches the bar.
    readonly property bool scaleReady: visible && Math.round(devicePixelRatio * 120) === Math.round(barWindow.devicePixelRatio * 120)
    property bool revealed: false

    // Only hiding resets it: at a whole-number scale the ratio dips to 1 after the first frame.
    onVisibleChanged: if (!visible) revealed = false
    onScaleReadyChanged: if (scaleReady) Qt.callLater(function() {
      if (tooltipWindow.scaleReady) tooltipWindow.revealed = true
    })

    anchor {
      window: barWindow
      adjustment: PopupAdjustment.Slide
      edges: Edges.Top | Edges.Left
      gravity: Edges.Bottom | Edges.Right
      rect.width: 1
      rect.height: 1

      onAnchoring: {
        var target = barWindow.bar.tooltipTarget
        if (!barWindow.bar.targetBelongsToWindow(target, barWindow)) return

        var popupWidth = tooltipBubble.width
        var popupHeight = tooltipBubble.height
        var localX = target.width / 2 - popupWidth / 2
        var localY = target.height + 6

        if (barWindow.bar.position === "bottom") {
          localY = -popupHeight - 6
        } else if (barWindow.bar.position === "left") {
          localX = target.width + 6
          localY = target.height / 2 - popupHeight / 2
        } else if (barWindow.bar.position === "right") {
          localX = -popupWidth - 6
          localY = target.height / 2 - popupHeight / 2
        }

        var point = barWindow.contentItem.mapFromItem(target, localX, localY)
        // qmllint disable unresolved-type
        tooltipWindow.anchor.rect.x = Math.round(point.x - tooltipWindow.shadowSpec.left)
        tooltipWindow.anchor.rect.y = Math.round(point.y - tooltipWindow.shadowSpec.top)
        // qmllint enable unresolved-type
      }
    }

    BorderSurface {
      id: tooltipBubble
      x: tooltipWindow.shadowSpec.left
      y: tooltipWindow.shadowSpec.top
      shadowSection: "tooltip"
      opacity: tooltipWindow.revealed ? 1 : 0
      implicitWidth: tooltipLabel.implicitWidth + 20
      implicitHeight: tooltipLabel.implicitHeight + 14
      color: Commons.Color.tooltip.background
      borderSpec: Border.surfaceSpec("tooltip", "border", Commons.Color.tooltip.border, 1)
      radius: Style.cornerRadius

      Text {
        id: tooltipLabel
        textFormat: Text.PlainText
        anchors.centerIn: parent
        text: barWindow.bar.tooltipText
        color: Commons.Color.tooltip.text
        font.family: barWindow.bar.fontFamily
        font.pixelSize: Style.font.body
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
      }
    }
  }

  Component {
    id: horizontalBar

    Item {
      anchors.fill: parent

      WidgetPool { id: horizontalPool }

      CenterModules {
        anchors.fill: parent
        window: barWindow
        pool: horizontalPool
        drawn: !barWindow.centerBesideRight
        notchSpan: barWindow.notchSpan
        leftEnd: leftModules.x + leftModules.width + Style.space(4)
        rightStart: rightModules.x - Style.space(4)
      }

      LeftModules {
        id: leftModules
        window: barWindow
        pool: horizontalPool
        anchors.left: parent.left
        anchors.leftMargin: Style.space(8)
        anchors.verticalCenter: parent.verticalCenter
      }

      RightModules {
        window: barWindow
        pool: horizontalPool
        id: rightModules
        anchors.right: parent.right
        anchors.rightMargin: Style.space(8)
        anchors.verticalCenter: parent.verticalCenter
      }

      // Where a display notch of unknown width covers the middle of the
      // bar, the center sections run on just left of the right one. They keep their regions,
      // so settings pushes, drag and drop, and panel routing still address
      // them. The gap lets a drop at the seam land in the section the pointer
      // is nearer to.
      CenterSections {
        window: barWindow
        pool: horizontalPool
        active: barWindow.centerBesideRight
        besideRight: true
        anchors.right: rightModules.left
        anchors.rightMargin: Style.space(4)
        anchors.top: parent.top
        anchors.bottom: parent.bottom
      }
    }
  }

  Component {
    id: verticalBar

    Item {
      anchors.fill: parent

      WidgetPool { id: verticalPool }

      CenterModules {
        anchors.fill: parent
        window: barWindow
        pool: verticalPool
      }

      LeftModules {
        window: barWindow
        pool: verticalPool
        anchors.top: parent.top
        anchors.topMargin: Style.space(8)
        anchors.horizontalCenter: parent.horizontalCenter
      }

      RightModules {
        window: barWindow
        pool: verticalPool
        anchors.bottom: parent.bottom
        anchors.bottomMargin: Style.space(8)
        anchors.horizontalCenter: parent.horizontalCenter
      }
    }
  }

  Component { id: emptyModuleComponent; Item { implicitWidth: 0; implicitHeight: 0; visible: false } }

  component LeftModules: ModuleList {
    keys: barWindow.bar.layoutWidgets.sections.left
    region: "left"
    fixedEdge: "start"
  }

  component RightModules: ModuleList {
    keys: barWindow.bar.layoutWidgets.sections.right
    region: "right"
    fixedEdge: "end"
  }

  // The gesture area under the whole bar, with the center sections drawn over
  // it in the middle of it.
  component CenterModules: Item {
    id: centerRoot

    property var window: null
    property var pool: null
    // False where a display notch has moved the center sections beside the
    // right one.
    property bool drawn: true
    // A display notch's width in the middle of the bar, which the center
    // sections split around.
    property real notchSpan: 0
    property real leftEnd: 0
    property real rightStart: width

    CenterGestureArea { anchors.fill: parent }

    CenterSections {
      anchors.fill: parent
      window: centerRoot.window
      pool: centerRoot.pool
      active: centerRoot.drawn
      notchSpan: centerRoot.notchSpan
      leftEnd: centerRoot.leftEnd
      rightStart: centerRoot.rightStart
    }
  }

  // The center box and the two sections hanging off its edges. In the middle
  // of the bar the box is centered, and centerBegin and centerEnd grow away
  // from it. Around a display notch, centerBegin ends at its left edge and the
  // box and centerEnd start at its right one, growing away from it, so moving
  // a widget between the sections moves it across the notch. Beside the right
  // section the three run on as one, growing toward the start of the bar.
  // Placed by hand rather than by a Row or Column, which
  // cannot center one child and hang the others off it.
  component CenterSections: Item {
    id: sections

    property var window: null
    property var pool: null
    // Only one set of center sections per bar surface is active; the other
    // shows nothing.
    property bool active: true
    property bool besideRight: false
    property real notchSpan: 0
    property real leftEnd: 0
    property real rightStart: width
    // Around a notch, the room each side keeps clear of its edge.
    readonly property bool aroundNotch: !barWindow.bar.vertical && !besideRight && notchSpan > 0
    readonly property real notchStart: Math.round((width - notchSpan) / 2) - Style.space(4)
    readonly property real notchEnd: Math.round((width + notchSpan) / 2) + Style.space(4)
    readonly property bool dragHere: active && !!barWindow.bar.barDragSource && barWindow.bar.sameWindow(barWindow.bar.barDragWindow, window)

    // Keep measuring crowded sections. Making a list invisible releases its
    // widgets, shrinking it to zero and making it fit again on the next frame.
    // Hold the fit steady while a drag is opening spacers on this bar so a
    // spacer cannot hide its own section and yank the drop target out from
    // under the pointer.
    readonly property var liveFit: aroundNotch ? BarModel.notchFit(notchStart - leftEnd, rightStart - notchEnd, beginList.width, centerBox.width, endList.width) : null
    property var fit: null

    function sameFit(a, b) {
      if (a === b) return true
      if (!a || !b) return false
      return a.begin === b.begin && a.box === b.box && a.end === b.end
    }

    function syncFit(force) {
      if (!force && aroundNotch && dragHere && fit !== null) return
      var next = liveFit
      if (!sameFit(fit, next)) {
        fit = next
        if (dragHere) barWindow.bar.clearBarDrag()
      }
    }

    Component.onCompleted: syncFit(true)
    onAroundNotchChanged: syncFit(true)
    onWidthChanged: syncFit(true)
    onNotchSpanChanged: {
      syncFit(true)
      barWindow.bar.noteWidgetsMoved()
    }
    onDragHereChanged: syncFit(false)
    onLiveFitChanged: syncFit(false)
    onFitChanged: barWindow.bar.noteWidgetsMoved()

    implicitWidth: barWindow.bar.vertical ? barWindow.bar.barSize : beginList.width + centerBox.width + endList.width
    implicitHeight: barWindow.bar.vertical ? beginList.height + centerBox.height + endList.height : barWindow.bar.barSize

    ModuleList {
      id: beginList
      enabled: !sections.fit || sections.fit.begin
      opacity: enabled ? 1 : 0
      keys: sections.active ? barWindow.bar.layoutWidgets.sections.centerBegin : []
      window: sections.active ? sections.window : null
      pool: sections.pool
      region: "centerBegin"
      fixedEdge: "end"
      x: barWindow.bar.vertical ? Math.round((sections.width - width) / 2) : (sections.aroundNotch ? sections.notchStart - width : centerBox.x - width)
      y: barWindow.bar.vertical ? centerBox.y - height : Math.round((sections.height - height) / 2)
    }

    ModuleList {
      id: endList
      enabled: !sections.fit || sections.fit.end
      opacity: enabled ? 1 : 0
      keys: sections.active ? barWindow.bar.layoutWidgets.sections.centerEnd : []
      window: sections.active ? sections.window : null
      pool: sections.pool
      region: "centerEnd"
      fixedEdge: sections.besideRight ? "end" : "start"
      x: barWindow.bar.vertical ? Math.round((sections.width - width) / 2) : centerBox.x + centerBox.width
      y: barWindow.bar.vertical ? centerBox.y + centerBox.height : Math.round((sections.height - height) / 2)
    }

    CenterBox {
      id: centerBox
      enabled: !sections.fit || sections.fit.box
      opacity: enabled ? 1 : 0
      window: sections.window
      pool: sections.pool
      active: sections.active
      fixedEdge: sections.besideRight ? "end" : (sections.aroundNotch ? "start" : "center")
      beginGap: sections.aroundNotch ? sections.notchEnd - sections.notchStart : 0
      allowBegin: beginList.enabled
      allowEnd: endList.enabled
      crossSize: barWindow.bar.vertical ? sections.width : sections.height
      x: barWindow.bar.vertical ? 0 : (sections.besideRight ? beginList.width : (sections.aroundNotch ? sections.notchEnd : Math.round((sections.width - width) / 2)))
      y: barWindow.bar.vertical ? Math.round((sections.height - height) / 2) : 0
    }
  }

  // The middle of the bar: the center section's widgets, centered as one
  // group. Empty, it takes no room and the sections beside it meet in the
  // middle of the bar. During a drag on its bar it is outlined like the
  // widgets, around what it holds, a spacer for the dragged widget included,
  // and empty it shows as a line across the bar. A drop lands in it anywhere
  // within the bar's thickness of its middle (BarModel.centerDropZone).
  component CenterBox: Item {
    id: box

    property var window: null
    property var pool: null
    property bool active: true
    property string fixedEdge: "center"
    // How far before the box centerBegin's inner end is, across a display
    // notch, or 0 where centerBegin meets the box.
    property real beginGap: 0
    // False when crowding hides the neighbouring section, keeping drops out of it.
    property bool allowBegin: true
    property bool allowEnd: true
    // The bar's thickness: the least length along the bar a drop into the
    // box reaches.
    property real crossSize: 0
    readonly property bool dragHere: active && !!barWindow.bar.barDragSource && barWindow.bar.sameWindow(barWindow.bar.barDragWindow, window)
    readonly property bool dropInto: dragHere && barWindow.bar.barDragRegion === "center"
    readonly property real extent: barWindow.bar.vertical ? boxList.height : boxList.width

    width: barWindow.bar.vertical ? crossSize : extent
    height: barWindow.bar.vertical ? extent : crossSize

    Component.onCompleted: barWindow.bar.registerCenterBox(box)
    Component.onDestruction: barWindow.bar.unregisterCenterBox(box)

    ModuleList {
      id: boxList
      keys: box.active ? barWindow.bar.layoutWidgets.sections.center : []
      window: box.active ? box.window : null
      pool: box.pool
      region: "center"
      fixedEdge: box.fixedEdge
      firstEdge: box.fixedEdge === "center" ? "end" : ""
      lastEdge: box.fixedEdge === "center" ? "start" : ""
      x: Math.round((box.width - width) / 2)
      y: Math.round((box.height - height) / 2)
    }

    DropOutline {
      visible: box.dragHere && box.enabled
      length: box.extent
      dropInto: box.dropInto
      x: barWindow.bar.vertical ? Math.round((box.width - across) / 2) : 0
      y: barWindow.bar.vertical ? 0 : Math.round((box.height - across) / 2)
    }
  }

  // The outline of a dragged widget's room, inset from its edges: on the
  // ghost, on the room it leaves, and on the room it would land in.
  component RoomOutline: BorderSurface {
    anchors.fill: parent
    anchors.margins: Style.space(1)
    color: barWindow.bar.transparent ? "transparent" : barWindow.bar.background
    borderSpec: Border.flat(barWindow.bar.barForeground, 1)
    radius: Math.min(Style.cornerRadius, Math.min(width, height) / 2)
    opacity: barWindow.bar.transparent ? 0.22 : 0.32
  }

  // The outline of a section a drop can go into, the center box or the tray
  // section, during a drag: as wide across the bar as the dragged widget's
  // outline, and `length` along it, or a line where that is nothing.
  component DropOutline: BorderSurface {
    property real length: 0
    property bool dropInto: false
    readonly property real across: Math.max(1, (barWindow.bar.vertical ? barWindow.bar.barDragGhostWidth : barWindow.bar.barDragGhostHeight) - Style.space(1) * 2)

    width: barWindow.bar.vertical ? across : Math.max(1, length)
    height: barWindow.bar.vertical ? Math.max(1, length) : across
    color: "transparent"
    borderSpec: Border.flat(dropInto ? Commons.Color.accent : barWindow.bar.barForeground, 1)
    radius: Math.min(Style.cornerRadius, Math.min(width, height) / 2)
    opacity: dropInto ? 1 : 0.5
  }

  // A section's share of the room a drag has opened at one place, with a
  // faint copy of the dragged widget in it. It lives in the section's model
  // only while the room covers its place, and its length follows the room.
  component DragSpacer: Item {
    id: spacer

    required property var modelData
    property string region: ""
    property var window: null
    readonly property int place: modelData.place
    readonly property var dragged: barWindow.bar.barDragSource
    // How much of the room is open here, along the bar.
    readonly property real length: dragged ? (barWindow.bar.barDragLengths[region + ":" + place] || 0) : 0

    clip: true
    implicitWidth: barWindow.bar.vertical ? (dragged ? dragged.widgetWidth : 0) : length
    implicitHeight: barWindow.bar.vertical ? length : (dragged ? dragged.widgetHeight : 0)
    Layout.preferredWidth: implicitWidth
    Layout.preferredHeight: implicitHeight
    Layout.alignment: Qt.AlignLeft | Qt.AlignTop

    Component.onCompleted: barWindow.bar.registerDragSpacer(spacer)
    Component.onDestruction: barWindow.bar.unregisterDragSpacer(spacer)

    RoomOutline {}

    Image {
      anchors.centerIn: parent
      width: spacer.dragged ? spacer.dragged.widgetWidth : 0
      height: spacer.dragged ? spacer.dragged.widgetHeight : 0
      source: barWindow.bar.barDragImageUrl
      fillMode: Image.Stretch
      smooth: true
      opacity: 0.22
    }
  }

  component CenterGestureArea: MouseArea {
    id: gestureArea

    property bool dragging: false
    property bool suppressClick: false
    property real pressedX: 0
    property real pressedY: 0
    readonly property real dragThreshold: Style.space(4)

    acceptedButtons: Qt.LeftButton
    cursorShape: dragging ? Qt.ClosedHandCursor : Qt.ArrowCursor
    pressAndHoldInterval: 200

    function startDrag(x, y) {
      if (dragging) return
      dragging = true
      barWindow.bar.beginBarMove(barWindow.bar.targetWindow(gestureArea))
      var scenePoint = gestureArea.mapToItem(null, x, y)
      barWindow.bar.updateBarMove(barWindow.bar.windowScreenPoint(scenePoint, barWindow.bar.barMoveWindow))
    }

    onPressed: function(mouse) {
      dragging = false
      suppressClick = false
      pressedX = mouse.x
      pressedY = mouse.y
    }

    onPressAndHold: function(mouse) {
      // A widget above us propagates its composed press-and-hold down here without
      // ever handing over the grab, so we'd get no release or cancel to end the move.
      if (!gestureArea.pressed) return
      startDrag(mouse.x, mouse.y)
    }

    onPositionChanged: function(mouse) {
      if (!(mouse.buttons & Qt.LeftButton)) return

      if (!dragging) {
        var distance = Math.abs(mouse.x - pressedX) + Math.abs(mouse.y - pressedY)
        if (distance < dragThreshold) return
        startDrag(mouse.x, mouse.y)
        return
      }

      var scenePoint = gestureArea.mapToItem(null, mouse.x, mouse.y)
      barWindow.bar.updateBarMove(barWindow.bar.windowScreenPoint(scenePoint, barWindow.bar.barMoveWindow))
    }

    onReleased: function(mouse) {
      if (!dragging) return
      dragging = false
      suppressClick = true
      barWindow.bar.finishBarMove()
      mouse.accepted = true
    }

    onCanceled: {
      dragging = false
      suppressClick = false
      barWindow.bar.clearBarMove()
    }

    onClicked: function(mouse) {
      if (suppressClick) {
        suppressClick = false
        mouse.accepted = true
      }
    }

    onDoubleClicked: function(mouse) {
      if (suppressClick) {
        suppressClick = false
        return
      }
      if (mouse.button === Qt.LeftButton) {
        barWindow.bar.cycleBackground()
        mouse.accepted = true
      }
    }
  }

  // A layout rather than a Row or Column: sizes drive it, so spacers and a
  // folding dragged widget move their neighbours as they grow and shrink,
  // and it keeps placing a widget folded to nothing where it left.
  component ModuleList: GridLayout {
    id: moduleListRoot

    // The widgets the list shows, by their keys (root.layoutWidgets).
    property var keys: []
    property string region: ""
    property string trayHostRegion: ""
    // The edge of each module that stays put when the module grows: the side
    // this list is anchored by. The centered box grows both ways.
    property string fixedEdge: "center"
    // The edges the first and last of several modules grow from instead, if
    // not the list's own: the centered box's outer modules grow away from the
    // middle of the bar, as centerBegin's and centerEnd's do
    // (BarModel.slotEdge).
    property string firstEdge: ""
    property string lastEdge: ""
    // The bar surface the list is drawn on, where a drag opens room in it.
    // Null for a list that isn't drawn.
    property var window: null
    // The bar surface's widgets, which the list's slots show (WidgetPool).
    property var pool: null
    // Kept between updates, so a row stays the same object for as long as it
    // is shown (BarModel.sectionRows).
    property var rowMemo: ({})
    readonly property var listRows: BarModel.sectionRows(keys, barWindow.bar.sectionSpacers(region, window), rowMemo)

    visible: listRows.length > 0
    flow: barWindow.bar.vertical ? GridLayout.TopToBottom : GridLayout.LeftToRight
    rowSpacing: 0
    columnSpacing: 0

    Repeater {
      // Keyed rows, so a config change or a drag only adds, moves and removes
      // the slots and spacers that changed. A list makes no slots while it is
      // hidden, where they would hold their widgets out of sight, or before it
      // has the pool its slots take their widgets from, as the tray's drawer
      // section until its slot hands it one.
      model: ScriptModel {
        objectProp: "key"
        values: moduleListRoot.visible && moduleListRoot.pool ? moduleListRoot.listRows : []
      }

      delegate: DelegateChooser {
        role: "kind"

        DelegateChoice {
          roleValue: "spacer"

          DragSpacer {
            region: moduleListRoot.region
            window: moduleListRoot.window
          }
        }

        DelegateChoice {
          ModuleSlot {
            required property var modelData
            widgetKey: modelData.key
            region: moduleListRoot.region
            trayHostRegion: moduleListRoot.trayHostRegion
            fixedEdge: BarModel.slotEdge(moduleListRoot.keys.length, moduleListRoot.keys.indexOf(modelData.key), moduleListRoot.fixedEdge, moduleListRoot.firstEdge, moduleListRoot.lastEdge)
            pool: moduleListRoot.pool
            window: moduleListRoot.window
          }
        }
      }
    }
  }

  // The tray section's list, which the tray's slot draws inside the tray's
  // drawer and hands its bar surface's pool and window.
  Component {
    id: traySectionComponent

    ModuleList {
      keys: barWindow.bar.layoutWidgets.sections.tray
      region: "tray"
    }
  }

  // A bar surface's widgets: one for each entry in the layout, under the key
  // it keeps wherever it moves (root.layoutWidgets), and lent to the slot
  // that shows it in whichever section that is. A widget moved to another
  // section goes from the slot it leaves to the one made for it there,
  // rather than being built again. Between the two, as one section's list
  // lets go of it and the other's takes it up, it waits here, out of sight
  // and out of the pointer's way. It goes when its entry leaves the layout,
  // and with its bar surface.
  component WidgetPool: Item {
    id: widgetPool

    // Key -> its WidgetHost, and the ModuleSlot showing it.
    property var hosts: ({})
    property var slots: ({})

    width: 0
    height: 0
    clip: true

    // A slot for a key takes its widget, from the pool or from the slot that
    // had it, whichever of the two lists changes first.
    function claim(slot) {
      var key = slot.widgetKey
      var last = slots[key]
      if (last && last !== slot) last.host = null
      slots[key] = slot
      var host = hosts[key] || null
      slot.host = host
      if (host) host.owner = slot
    }

    function release(slot) {
      var key = slot.widgetKey
      if (slots[key] !== slot) return
      delete slots[key]
      slot.host = null
      if (hosts[key]) hosts[key].owner = null
    }

    function addHost(host) {
      hosts[host.key] = host
      var slot = slots[host.key] || null
      host.owner = slot
      if (slot) slot.host = host
    }

    function removeHost(host) {
      if (hosts[host.key] !== host) return
      delete hosts[host.key]
      var slot = slots[host.key]
      if (slot) slot.host = null
    }

    // Keys alone, in a fixed order: a widget's row never moves or changes,
    // and is added and removed with its entry.
    Instantiator {
      model: ScriptModel { values: barWindow.bar.layoutWidgets.keys }
      delegate: WidgetHost { pool: widgetPool }
    }
  }

  // One widget on a bar surface, loaded from its entry, and drawn in the slot
  // that holds it (WidgetPool). It hands the widget its settings, the bar,
  // and the edge its slot's section grows from.
  component WidgetHost: Item {
    id: host

    required property string modelData
    property var pool: null
    readonly property string key: modelData
    readonly property var entry: barWindow.bar.layoutWidgets.entries[key] || null
    // The slot showing it, set by the pool; null while it waits there.
    property var owner: null
    // Whether a slot has held it yet. The widget is loaded only then, so it
    // knows the edge its section grows from before it has a bar.
    property bool placed: false
    readonly property bool dragSource: !!owner && owner.dragSource
    // The edge it grows from, as the slot that last held it says.
    property string fixedEdge: "center"
    // Whether that slot is in the tray's drawer.
    property bool inTraySection: false
    // Whether a fullscreen window covers this widget's bar surface.
    readonly property bool underFullscreen: !!owner && !!owner.window && !!owner.window.underFullscreen
    readonly property string moduleName: barWindow.bar.entryId(entry)
    readonly property var moduleSettings: barWindow.bar.entrySettings(entry)
    readonly property string customType: barWindow.bar.customModuleType(entry)
    readonly property var registryMetadata: barWindow.bar.barWidgetRegistry.metadataFor(barWindow.bar.canonicalWidgetId(moduleName))
    readonly property bool firstParty: registryMetadata && registryMetadata.firstParty === true
    readonly property string pluginApiId: registered ? barWindow.bar.canonicalWidgetId(moduleName) : "bar-entry:" + moduleName
    // Re-evaluate when the registry mutates (Component reference changes,
    // plugin enabled/disabled, etc.). Reading the `widgets` property creates
    // the binding dependency — the wrapped function call alone wouldn't.
    readonly property var registryComponent: {
      var w = barWindow.bar.barWidgetRegistry.widgets
      if (customType) return null
      var registryName = barWindow.bar.canonicalWidgetId(moduleName)
      return w[registryName] ? w[registryName].component : null
    }
    readonly property bool qmlCustom: customType === "qml"
    readonly property bool commandCustom: customType === "command"
    readonly property bool registered: registryComponent !== null
    readonly property var activeItem: {
      if (registered) return registryLoader.item
      if (qmlCustom) return qmlLoader.item
      return componentLoader.item
    }
    readonly property real widgetWidth: activeItem && activeItem.visible ? (barWindow.bar.vertical ? barWindow.bar.barSize : activeItem.implicitWidth) : 0
    readonly property real widgetHeight: activeItem && activeItem.visible ? activeItem.implicitHeight : 0

    parent: owner ? owner.widgetHolder : pool
    width: widgetWidth
    height: widgetHeight
    onWidgetWidthChanged: barWindow.bar.noteWidgetsMoved()
    onWidgetHeightChanged: barWindow.bar.noteWidgetsMoved()

    Component.onCompleted: {
      if (pool) pool.addHost(host)
      barWindow.bar.registerWidgetHost(host)
    }
    Component.onDestruction: {
      if (pool) pool.removeHost(host)
      barWindow.bar.unregisterWidgetHost(host)
    }

    // Waiting in the pool, it keeps the edge it had, so a widget handed from
    // one section to another hears only of the edge it lands with.
    onOwnerChanged: {
      barWindow.bar.noteWidgetsMoved()
      if (!owner) {
        unplaced.restart()
        return
      }
      fixedEdge = owner.fixedEdge
      inTraySection = owner.region === "tray"
      placed = true
    }
    // One no slot takes up again by the time the update is over, as one in
    // the tray's drawer while the tray is off the bar, is unloaded rather
    // than left running where nothing shows it, and loaded again when a slot
    // holds it.
    Timer {
      id: unplaced
      interval: 0
      onTriggered: if (!host.owner) host.placed = false
    }
    Connections {
      target: host.owner
      function onFixedEdgeChanged() { host.fixedEdge = host.owner.fixedEdge }
    }

    Loader {
      id: componentLoader
      active: host.placed && !host.qmlCustom && !host.registered
      sourceComponent: host.commandCustom ? customCommandModuleComponent : emptyModuleComponent
      width: host.widgetWidth
      height: host.widgetHeight
      opacity: host.dragSource ? 0.22 : 1.0
      onLoaded: {
        host.injectProps()
        Qt.callLater(host.injectProps)
      }
    }

    Loader {
      id: registryLoader
      active: host.placed && host.registered
      sourceComponent: host.registered ? host.registryComponent : null
      width: host.widgetWidth
      height: host.widgetHeight
      opacity: host.dragSource ? 0.22 : 1.0
      onLoaded: {
        host.injectProps()
        Qt.callLater(host.injectProps)
      }
    }

    Loader {
      id: qmlLoader
      active: host.placed && host.qmlCustom
      source: host.qmlCustom ? barWindow.bar.customModuleSource(host.entry) : ""
      width: host.widgetWidth
      height: host.widgetHeight
      opacity: host.dragSource ? 0.22 : 1.0
      onLoaded: {
        host.injectProps()
        Qt.callLater(host.injectProps)
      }
    }

    onActiveItemChanged: Qt.callLater(injectProps)
    onModuleSettingsChanged: injectProps()
    onFixedEdgeChanged: injectProps()
    onInTraySectionChanged: injectProps()
    onUnderFullscreenChanged: injectProps()

    function injectProps() {
      var target = activeItem
      if (!target) return
      // Ahead of bar: a widget can start laying itself out the moment it has
      // a bar, as the indicators do by reporting which are already active.
      if ("fixedEdge" in target) target.fixedEdge = fixedEdge
      if ("inTraySection" in target) target.inTraySection = inTraySection
      if ("bar" in target) target.bar = firstParty
        ? barWindow.bar : barWindow.bar.pluginBarApiFor(pluginApiId, moduleName, registered)
      if ("moduleName" in target) target.moduleName = moduleName
      if ("settings" in target) target.settings = moduleSettings
      if ("underFullscreen" in target && ((registered && firstParty) || target.acceptsUnderFullscreen === true))
        target.underFullscreen = underFullscreen
    }

    Component {
      id: customCommandModuleComponent
      CustomCommandModule { entry: host.entry }
    }
  }

  // A widget's place in its section. It shows the widget its bar surface
  // keeps under its key, lent by the pool (WidgetPool), is sized by it, and
  // takes the pointer: clicks, the open-panel mark, and drags.
  component ModuleSlot: Item {
    id: slot

    property string widgetKey: ""
    property string region: ""
    property string trayHostRegion: ""
    property string fixedEdge: "center"
    property var pool: null
    // The bar surface its section is drawn on.
    property var window: null
    // The widget, while the slot holds it (WidgetPool.claim).
    property var host: null
    readonly property var entry: host ? host.entry : null
    readonly property string moduleName: host ? host.moduleName : ""
    readonly property var activeItem: host ? host.activeItem : null
    readonly property bool hovered: moduleHover.hovered
    readonly property bool dragSource: barWindow.bar.barDragSource === slot
    // A widget let go of past the removal threshold leaves the bar the
    // moment its poof starts, though its entry stays in the layout until
    // the poof has played.
    readonly property bool removalPending: barWindow.bar.isPendingRemoval(widgetKey)
    readonly property bool panelOpen: barWindow.bar.activePopout === slot.activeItem
    // Modules bigger than the mark they want (a text label in a padded slot,
    // a multi-line stack on a vertical bar) can say how long the open-panel
    // dot should be along the bar, so it tracks what the module paints
    // instead of a fraction of whatever slot it happens to fill.
    readonly property real panelIndicatorExtent: {
      var mark = panelIndicatorItem
      if (mark) return Math.max(Style.space(10), Math.round((barWindow.bar.vertical ? mark.height : mark.width) * 0.55))
      var key = barWindow.bar.vertical ? "openPanelIndicatorHeight" : "openPanelIndicatorWidth"
      var hint = activeItem && key in activeItem ? activeItem[key] : undefined
      if (hint !== undefined && hint !== null && hint > 0) return Math.round(hint)
      return Math.max(Style.space(10), Math.round((barWindow.bar.vertical ? slot.widgetHeight : slot.widgetWidth) * 0.55))
    }
    // A module holding several things a panel can open from (the tray's
    // icons) names the one whose panel is open, and the mark sits under it
    // rather than under the middle of the module.
    readonly property Item panelIndicatorItem: activeItem && "openPanelIndicatorItem" in activeItem ? activeItem.openPanelIndicatorItem : null
    readonly property real panelIndicatorCenter: {
      var mark = panelIndicatorItem
      if (!mark) return (barWindow.bar.vertical ? widgetArea.height : widgetArea.width) / 2
      // A menu opened while the drawer is still sliding open moves with it;
      // mapToItem alone would not re-run as the item moves.
      var reveal = "revealProgress" in activeItem ? activeItem.revealProgress : 0
      var point = mark.mapToItem(widgetArea, mark.width / 2, mark.height / 2)
      return barWindow.bar.vertical ? point.y : point.x
    }
    // The tray, or a clone of it, hosts the tray section in its drawer; one
    // inside the drawer does not, so the section never holds itself.
    readonly property bool hostsTraySection: region !== "tray" && !!activeItem && "sectionHost" in activeItem
    // Its drawer section is outlined while a widget that could go in it is
    // dragged on this bar, as the center box is.
    readonly property bool traySectionShown: hostsTraySection && barWindow.bar.traySectionDragActive && barWindow.bar.sameWindow(barWindow.bar.barDragWindow, window)
    // A drop now would land in its drawer section, so the whole tray lights up.
    readonly property bool trayDropInto: traySectionShown && barWindow.bar.barDragRegion === "tray"
    // The part of the section the drawer shows, in the slot's widget area,
    // or null while the drawer hides all of it (the tray's sectionShown).
    readonly property var traySectionGeometry: {
      var shown = hostsTraySection ? activeItem.sectionShown : null
      if (!shown) return null
      return { x: holder.x + shown.x, y: holder.y + shown.y, width: shown.width, height: shown.height }
    }
    // Where the section is now, for a drop: as traySectionGeometry, or for a
    // tray cloned before trays said how much of it shows, the whole section.
    function traySectionNow() {
      if (!hostsTraySection) return null
      if ("sectionShown" in activeItem) return traySectionGeometry
      var area = activeItem.sectionHost
      if (!area) return null
      var point = area.mapToItem(widgetArea, 0, 0)
      return { x: point.x, y: point.y, width: area.width, height: area.height }
    }

    function traySectionContains(x, y) {
      var area = hostsTraySection ? activeItem.sectionHost : null
      if (!area || !area.visible || area.width <= 0 || area.height <= 0) return false
      var point = slot.mapToItem(area, x, y)
      return point.x >= 0 && point.y >= 0 && point.x <= area.width && point.y <= area.height
    }
    readonly property real widgetWidth: host ? host.widgetWidth : 0
    readonly property real widgetHeight: host ? host.widgetHeight : 0
    // Its length along the bar. The dragged widget keeps its place's share
    // of the room: all of it until the room moves away.
    readonly property real alongLength: removalPending ? 0 : dragSource
      ? (barWindow.bar.barDragLengths[barWindow.bar.barDragHome] || 0)
      : (barWindow.bar.vertical ? widgetHeight : widgetWidth)

    // Where the dragged widget lands when it goes back where it was.
    readonly property Item widgetRoom: widgetArea
    // Where the pool puts the widget.
    readonly property Item widgetHolder: holder
    // The section's layout sizes the slot by these, and lines slots up at
    // their start across the bar rather than centering them.
    // Handed to it as preferred sizes, since a layout left to read a size
    // that drops from a fraction of a pixel to nothing keeps the old size,
    // leaving a hole where a widget hid itself.
    implicitWidth: barWindow.bar.vertical ? widgetWidth : alongLength
    implicitHeight: barWindow.bar.vertical ? alongLength : widgetHeight
    Layout.preferredWidth: implicitWidth
    Layout.preferredHeight: implicitHeight
    Layout.alignment: Qt.AlignLeft | Qt.AlignTop
    z: modulePointer.dragging ? 100 : 0

    Component.onCompleted: {
      if (pool) pool.claim(slot)
      barWindow.bar.registerModuleSlot(slot)
    }
    Component.onDestruction: {
      // Later, since a slot goes while its section's model is being changed,
      // which the drag's room feeds.
      if (barWindow.bar.barDragSource === slot) Qt.callLater(barWindow.bar.clearBarDrag)
      if (pool) pool.release(slot)
      barWindow.bar.unregisterModuleSlot(slot)
    }

    HoverHandler { id: moduleHover }

    // The widget at its own size. Lifted out by a drag, it folds away with
    // its room.
    Item {
      id: widgetArea

      width: barWindow.bar.vertical ? slot.widgetWidth : slot.alongLength
      height: barWindow.bar.vertical ? slot.alongLength : slot.widgetHeight
      clip: slot.dragSource || slot.removalPending

      RoomOutline { visible: slot.dragSource }

      // The whole tray, lit while a drop would land in its drawer section and
      // dark again the moment the pointer takes the widget out, so in and out
      // of the tray read at a glance. Under the icons, so they stay crisp.
      DropOutline {
        visible: slot.trayDropInto
        length: barWindow.bar.vertical ? parent.height : parent.width
        dropInto: true
        color: Util.alpha(Commons.Color.accent, 0.15)
        x: barWindow.bar.vertical ? Math.round((parent.width - across) / 2) : 0
        y: barWindow.bar.vertical ? 0 : Math.round((parent.height - across) / 2)
      }

      // Folding away under a drag, the slot keeps the widget centred, like
      // the copy in the room it opens (DragSpacer).
      Item {
        id: holder
        anchors.centerIn: parent
        width: slot.widgetWidth
        height: slot.widgetHeight
      }

      // The tray section's outline, as the center box's: around what it
      // holds, the room for the dragged widget included, or a line where it
      // holds nothing. Drawn over the tray rather than in its drawer, whose
      // clip would hide an empty section's line. Faint until a drop would
      // land in it; then the whole tray's highlight takes over.
      DropOutline {
        readonly property var section: slot.traySectionGeometry || { x: 0, y: 0, width: 0, height: 0 }

        visible: slot.traySectionShown && !slot.trayDropInto && !!slot.traySectionGeometry
        length: barWindow.bar.vertical ? section.height : section.width
        x: barWindow.bar.vertical ? Math.round((parent.width - across) / 2) : section.x
        y: barWindow.bar.vertical ? section.y : Math.round((parent.height - across) / 2)
        z: 40
      }

      Rectangle {
        id: openPanelIndicator

        readonly property int inset: Style.space(2)

        visible: opacity > 0
        // A module that lights up what its panel hangs from needs no mark.
        opacity: slot.panelOpen && !slot.dragSource && !(slot.activeItem && slot.activeItem.marksOwnPanel === true) ? 0.9 : 0
        color: Commons.Color.accent
        radius: Math.min(width, height) / 2
        width: barWindow.bar.vertical ? Style.space(2) : slot.panelIndicatorExtent
        height: barWindow.bar.vertical ? slot.panelIndicatorExtent : Style.space(2)
        // The mark sits on the module's inner edge — the one facing the
        // desktop — so it underlines a top bar, overlines a bottom one, and
        // points inward from a left or right one. It reads as pointing at the
        // panel that opens on that side.
        // Snap toward the start of the slot, matching native glyph rendering.
        x: barWindow.bar.vertical
          ? (barWindow.bar.position === "left" ? parent.width - width - inset : inset)
          : Math.floor(slot.panelIndicatorCenter - width / 2)
        y: barWindow.bar.vertical
          ? Math.floor(slot.panelIndicatorCenter - height / 2)
          : (barWindow.bar.position === "top" ? parent.height - height - inset : inset)
        z: 50

        Behavior on opacity {
          NumberAnimation { duration: Style.duration(120); easing.type: Easing.OutCubic }
        }
      }
    }

    // The tray section's widgets, drawn inside the tray's drawer. They are
    // ordinary module slots of their own region, so they open panels, drag
    // and keep settings the way widgets on the bar do.
    // Built through a Component outside ModuleSlot: a module list holds
    // module slots, so one declared in here would make the types a cycle.
    Loader {
      id: traySectionLoader
      readonly property Item host: slot.hostsTraySection ? slot.activeItem.sectionHost : null
      parent: host || slot
      active: !!host
      sourceComponent: traySectionComponent
    }
    Binding { target: traySectionLoader.item; property: "window"; value: slot.window }
    Binding { target: traySectionLoader.item; property: "pool"; value: slot.pool }
    Binding { target: traySectionLoader.item; property: "trayHostRegion"; value: slot.region }
    // Its widgets grow from the edge the tray anchors the section by.
    Binding { target: traySectionLoader.item; property: "fixedEdge"; value: slot.hostsTraySection && slot.activeItem.sectionEdge || "center" }

    MouseArea {
      id: modulePointer

      property bool dragging: false
      property bool suppressClick: false
      // This area sits over the slot's widget and takes its press, so the
      // widget never sees itself held; it's told, for its press feedback.
      property var heldTarget: null
      property real pressedX: 0
      property real pressedY: 0
      readonly property bool canReorder: barWindow.bar.shell && typeof barWindow.bar.shell.mutateShellConfig === "function"
      readonly property real dragThreshold: Style.space(4)

      anchors.fill: parent
      acceptedButtons: Qt.LeftButton
      // Sized by the widget, not the slot, which a drag can shrink to nothing
      // under the pointer that holds it.
      enabled: slot.visible && slot.widgetWidth > 0 && slot.widgetHeight > 0
      propagateComposedEvents: true
      // Only the hovered slot needs the hit test; without the guard every
      // slot on every monitor re-ran it on each click target change.
      cursorShape: moduleHover.hovered && barWindow.bar.moduleClickTargetAt(slot, moduleHover.point.position.x, moduleHover.point.position.y) ? Qt.PointingHandCursor : Qt.ArrowCursor
      // Do not assign drag.target here: the section's layout places
      // ModuleSlot, and moving slot.x/slot.y by hand fights it. The ghost
      // follows the pointer instead.

      onPressed: function(mouse) {
        // A press on a widget in the tray's drawer belongs to that widget's
        // own slot, underneath this one, so it drags that widget, not the tray.
        if (slot.traySectionContains(mouse.x, mouse.y)) {
          mouse.accepted = false
          return
        }
        dragging = false
        suppressClick = false
        pressedX = mouse.x
        pressedY = mouse.y
        hold(barWindow.bar.moduleClickTargetAt(slot, mouse.x, mouse.y), mouse.button)
        barWindow.bar.finishBarSettle()
        barWindow.bar.clearBarDrag()
      }

      function hold(target, button) {
        if (heldTarget && heldTarget !== target && "heldButtons" in heldTarget) heldTarget.heldButtons = Qt.NoButton
        heldTarget = target && "heldButtons" in target ? target : null
        if (heldTarget) heldTarget.heldButtons = button
      }

      onPositionChanged: function(mouse) {
        if (!canReorder || !(mouse.buttons & Qt.LeftButton)) return

        var distance = Math.abs(mouse.x - pressedX) + Math.abs(mouse.y - pressedY)
        if (distance >= dragThreshold) {
          if (!dragging) barWindow.bar.beginBarDrag(slot, pressedX, pressedY)
          dragging = true
          hold(null)
          barWindow.bar.hideTooltip(slot.activeItem)
        }

        // A drag let go of from elsewhere (onLayoutWidgetsChanged) stays let
        // go of until the button comes up.
        if (dragging && barWindow.bar.barDragSource === slot) {
          var scenePoint = slot.mapToItem(null, mouse.x, mouse.y)
          var screenPoint = barWindow.bar.barDragScreenPoint(scenePoint)
          barWindow.bar.barDragSceneX = scenePoint.x
          barWindow.bar.barDragSceneY = scenePoint.y
          barWindow.bar.barDragScreenX = screenPoint.x
          barWindow.bar.barDragScreenY = screenPoint.y

          var drop = barWindow.bar.moduleDropAtScene(scenePoint, slot)
          barWindow.bar.barDragTarget = drop
          barWindow.bar.moveDragRoom(drop)
          barWindow.bar.setBarDragRemoveArmed(!drop && barWindow.bar.moduleRemoveDistance(screenPoint) >= barWindow.bar.barDragRemoveDistance)
        }
      }

      onReleased: function(mouse) {
        var wasDragging = dragging
        hold(null)

        dragging = false

        if (wasDragging) {
          suppressClick = true
          if (barWindow.bar.barDragSource === slot && barWindow.bar.barDragRemoveArmed) barWindow.bar.removeBarDrag(slot)
          else if (barWindow.bar.barDragSource === slot) barWindow.bar.settleBarDrag(slot)
          mouse.accepted = true
        } else {
          barWindow.bar.clearBarDrag()
          mouse.accepted = false
        }
      }

      onCanceled: {
        dragging = false
        suppressClick = false
        hold(null)
        barWindow.bar.clearBarDrag()
      }

      onClicked: function(mouse) {
        if (suppressClick) {
          suppressClick = false
          mouse.accepted = true
          return
        }

        if (!barWindow.bar.pressModuleClickTarget(slot, mouse.button, mouse.x, mouse.y)) mouse.accepted = false
      }
    }
  }

  component CustomCommandModule: WidgetButton {
    id: customRoot

    required property var entry
    // Writable, as on any widget: its host hands it the same values.
    property string moduleName: barWindow.bar.entryId(entry)
    property var settings: barWindow.bar.entrySettings(entry)
    property string outputText: ""
    property string outputTooltip: ""
    property bool outputActive: false

    function setting(name, fallback) {
      var value = settings ? settings[name] : undefined
      return value === undefined || value === null ? fallback : value
    }

    function update(raw) {
      var data = Util.parseModuleJson(raw)
      var klass = data.class || data.alt || ""

      outputText = data.text || String(raw || "").trim()
      outputTooltip = data.tooltip || String(setting("tooltip", ""))
      outputActive = klass === "active" || (Array.isArray(klass) && klass.indexOf("active") !== -1)
    }

    bar: barWindow.bar
    text: outputText || String(setting("text", ""))
    tooltipText: outputTooltip || String(setting("tooltip", ""))
    active: outputActive
    keepSpace: setting("keepSpace", false) === true
    horizontalMargin: Number(setting("horizontalMargin", 7.5))
    verticalPadding: Number(setting("verticalPadding", 6))
    fontSize: Number(setting("fontSize", 12))

    onPressed: function(button) {
      var command = ""
      if (button === Qt.RightButton)
        command = String(setting("onRightClick", ""))
      else if (button === Qt.MiddleButton)
        command = String(setting("onMiddleClick", ""))
      else
        command = String(setting("onClick", ""))

      if (command) barWindow.bar.run(command)
    }

    Process {
      id: customProc
      command: ["bash", "-lc", String(customRoot.setting("exec", ""))]
      stdout: StdioCollector {
        waitForEnd: true
        onStreamFinished: customRoot.update(text)
      }
    }

    Timer {
      interval: Math.max(1, Number(customRoot.setting("interval", 5))) * 1000
      running: String(customRoot.setting("exec", "")) !== ""
      repeat: true
      triggeredOnStart: true
      onTriggered: barWindow.bar.runProcess(customProc)
    }
  }
}
