import QtQuick
import Quickshell.Services.Mpris
import "Interactions.js" as Actions
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "DockModel.js" as DockModel

// One screen's dock. Mapped only while this screen is on a workspace that has
// one, so a session with the tiled dock turned off holds no live layer surface
// and dmabuf swapchain on its tiled workspaces. Under a fullscreen window it
// stays mapped and as it was, since the compositor keeps it out of sight:
// mapping it again would bring the dock in several frames late on the way
// back to a workspace that shows it.
PanelWindow {
  id: window
  visible: window.present
  // Right-to-left languages read this window mirrored.
  Binding { target: window.contentItem; property: "LayoutMirroring.enabled"; value: Commons.I18n.rightToLeft }
  Binding { target: window.contentItem; property: "LayoutMirroring.childrenInherit"; value: true }

  property var dock: null

  readonly property string position: dock ? dock.position : "bottom"
  readonly property bool vertical: dock ? dock.vertical : false
  readonly property var monitor: Hyprland.monitorFor(screen)
  readonly property var workspace: monitor ? monitor.activeWorkspace : null
  readonly property int workspaceId: workspace ? workspace.id : -1
  // The most fullscreen window on the workspace, as Hyprland counts it: 1 is
  // maximized, and 2 or 3 fullscreen.
  readonly property int fullscreenMode: currentFullscreenMode()

  function currentFullscreenMode() {
    var mode = 0
    var toplevels = Hyprland.toplevels.values
    for (var i = 0; i < toplevels.length; i++) {
      var toplevel = toplevels[i]
      if (!toplevel.workspace || toplevel.workspace.id !== workspaceId) continue
      var ipc = toplevel.lastIpcObject
      mode = Math.max(mode, ipc && ipc.fullscreen ? ipc.fullscreen : 0)
    }
    return mode
  }

  // Whether a fullscreen window is over the dock, worked out afresh: asked in
  // the middle of a switch of workspace, the properties above may not have
  // caught up with it yet.
  function covered() {
    return currentFullscreenMode() >= 2
  }
  readonly property bool floating: !!dock && dock.isFloating(workspaceId)
  // Whether the workspace has a window on it. One minimized to the dock waits
  // on a workspace of its own, so it does not count.
  readonly property bool occupied: {
    var toplevels = Hyprland.toplevels.values
    for (var i = 0; i < toplevels.length; i++) {
      if (toplevels[i].workspace && toplevels[i].workspace.id === workspaceId) return true
    }
    return false
  }
  // An auto dock is glassy once its workspace has a window, and clear on
  // the wallpaper of an empty one.
  readonly property bool glassy: !!dock && (dock.background === "glassy" || (dock.background === "auto" && occupied))
  readonly property bool present: !!dock && dock.visibility !== "off" && (floating || !!workspace)
  readonly property bool shown: present && fullscreenMode < 2
  // A hidden dock waits off screen until the pointer reaches its edge, and
  // stays while the pointer, a menu, or a drag still needs it. As it comes, the
  // dock stays out on an empty workspace, where it is the way to start
  // something, and hides once the workspace has a window. It can also be set to
  // stay out always or to hide always. A maximized window hides it either way,
  // so it can still be called up.
  // Test the position the shelf occupies when fully revealed. Hyprland
  // reports window and monitor coordinates in the same logical units.
  readonly property bool obstructed: {
    if (!dock || !dock.smartMode || !monitor || !screen) return false
    var at = origin()
    var rect = {
      x: monitor.x + at.x + (vertical ? (position === "right" ? width - slotSize : 0) : (width - body.width) / 2),
      y: monitor.y + at.y + (vertical ? (height - body.height) / 2 : (position === "bottom" ? height - slotSize : 0)),
      width: vertical ? slotSize : body.width, height: vertical ? body.height : slotSize
    }
    var special = monitor.lastIpcObject?.specialWorkspace?.name || ""
    return Hyprland.toplevels.values.some(function(t) {
      return Actions.overlaps(t.lastIpcObject, workspaceId, special, rect)
    })
  }
  readonly property bool autohide: !!dock && (dock.visibility === "hidden" || fullscreenMode === 1 ||
    (dock.smartMode && obstructed) || (dock.visibility === "first-app" && occupied))
  property bool revealed: false
  readonly property bool menuOpen: menuItem !== null || settingsMenu
  readonly property bool tucked: autohide && !(revealed || files.containsDrag || menuOpen || dragging || movingDock || holdOpen || insertIndex >= 0)
  readonly property bool contentShown: shown && !tucked

  readonly property int gap: Style.spacing.xs
  readonly property var prefs: dock ? dock.prefs : Actions.defaults
  // Fit the compositor's usable span, including the grid button. Keep
  // click targets large enough by paging only when compact slots won't fit.
  readonly property int span: Math.max(1, (vertical ? height : width) - Style.space(32))
  readonly property int compact: Style.space(22)
  readonly property bool paged: (appRepeater.count + 1) * compact > span
  readonly property int capacity: paged ? Math.max(1, Math.floor(span / compact) - 3) : appRepeater.count
  readonly property int lastStart: Math.max(0, appRepeater.count - capacity)
  property int firstApp: 0
  readonly property int leading: paged ? 2 : 1
  onLastStartChanged: firstApp = Math.min(firstApp, lastStart)
  onFirstAppChanged: {
    dismissPreview()
    closeMenu()
  }

  function page(direction) {
    if (!paged || dragging || movingDock) return
    firstApp = Math.max(0, Math.min(lastStart, firstApp + direction * capacity))
  }

  readonly property int slotSize: Math.min(Math.round(prefs.size * Style.fontScale) + 2 * Style.spacing.md,
    Math.max(compact, Math.floor(span / (capacity + (paged ? 3 : 1)))))
  readonly property int iconInset: Math.max(0, Math.min(Style.spacing.md, Math.floor((slotSize - Style.space(16)) / 2)))
  readonly property int iconSize: slotSize - 2 * iconInset
  readonly property real cursorAxis: vertical ? bodyHover.point.position.y : bodyHover.point.position.x
  readonly property bool zooming: bodyHover.hovered && contentShown && !Style.reduceMotion
    && !dragging && !movingDock && !menuOpen && !hoverStale && insertIndex < 0

  property Item previewSlot: null
  property bool customizing: false
  function dismissPreview() {
    leaveDelay.stop()
    previewSlot = null
  }

  onMenuOpenChanged: if (menuOpen) dismissPreview()
  onPreviewSlotChanged: if (!previewSlot && autohide) hideTimer.restart()
  onDraggingChanged: if (dragging) dismissPreview()
  onMovingDockChanged: if (movingDock) dismissPreview()
  onContentShownChanged: if (!contentShown) dismissPreview()
  onInsertIndexChanged: if (insertIndex >= 0) dismissPreview()

  Timer {
    id: leaveDelay
    interval: 220
    onTriggered: {
      if (peek.hovered || (window.previewSlot && window.previewSlot.hovered)) return
      window.dismissPreview()
      if (window.autohide) hideTimer.restart()
    }
  }

  // Use the actual layer height. The work area can be shorter than the
  // logical screen when a bar reserves part of it.
  readonly property int popupHeight: Math.max(0, height - (vertical ? 0 : slotSize + gap) - gap * 2)

  DockPreview {
    id: peek
    availableWidth: (window.vertical ? window.width - window.slotSize - window.gap : window.width) - window.gap * 2
    availableHeight: window.popupHeight
    slot: window.previewSlot
    dock: window.dock
    visible: !!slot && !!app && window.contentShown && !window.menuOpen
    z: 5
    x: window.popupX(slot, peek)
    y: window.popupY(slot, peek)
    onHoveredChanged: {
      if (hovered) leaveDelay.stop()
      else leaveDelay.restart()
    }
    onDismiss: {
      window.dismissPreview()
      if (window.autohide) hideTimer.restart()
    }
  }

  DockPreferences {
    id: customPanel
    availableHeight: window.popupHeight
    dock: window.dock
    visible: window.contentShown && window.settingsMenu && window.customizing
    x: window.popupX(window.menuSlot, customPanel)
    y: window.popupY(window.menuSlot, customPanel)
    z: 6
    onDone: window.closeMenu()
  }
  // Each slot includes the gap at the screen edge. These offsets keep the
  // icons and shelf inset when the extra space comes before them.
  readonly property int leftInset: position === "left" ? gap : 0
  readonly property int topInset: position === "top" ? gap : 0
  // An app that is starting pulses down to this.
  readonly property real pulseOpacity: 0.7
  readonly property int popupRoom: (vertical ? customPanel.width : customPanel.fullHeight) + gap * 2
  // A submenu opens beside the menu, which a vertical dock needs the width for.
  // It is as wide as the widest choice any of the submenus holds, so none is
  // clipped by the window, and the window does not resize as one opens.
  readonly property int submenuRoom: Math.max(Style.space(140), Math.ceil(submenu.widestOf(false))) + Style.spacing.sm * 2 + Style.normalBorderWidth * 2 + gap
  // Icons pop away from the screen edge.
  readonly property int popOrigin: position === "top" ? Item.Top
    : position === "left" ? Item.Left
    : position === "right" ? Item.Right
    : Item.Bottom

  // The app being dragged along the dock, how far the pointer has taken it,
  // and the slot it would land in.
  property int dragIndex: -1
  property int dropIndex: -1
  property real dragOffset: 0
  readonly property bool dragging: dragIndex >= 0
  // Off while a drop resets the slots: they snap to where the reorder puts
  // them rather than sliding back from where they stepped aside. Set before
  // the drag state changes, so the slots never see the reset animated.
  property bool animateShifts: true
  // After a drop the slots have moved under a pointer that has not, so what
  // they think is hovered is stale until it moves again.
  property bool hoverStale: false
  property point dropPoint
  // Where an app dragged in from the app grid would land, or -1.
  property int insertIndex: -1
  // The apps button dragged toward another screen edge moves the dock there,
  // to any edge but the bar's.
  property bool movingDock: false
  // A dock that has just moved stays out a moment, auto-hide or not, so it is
  // seen to have arrived rather than vanishing as it lands.
  property bool holdOpen: false

  function holdOpenBriefly() {
    window.holdOpen = true
    holdTimer.restart()
  }

  // A move asked for here: by the drag or the Position menu. The saved
  // position lands a moment later, so the dock is held open from the request
  // and again from its arrival. A position that arrives unasked, as the saved
  // one does at startup, holds nothing open.
  property bool moveRequested: false

  function moveTo(edge) {
    window.moveRequested = true
    window.holdOpenBriefly()
    Util.execDetached("omarchy-dock position " + edge)
  }

  onPositionChanged: {
    if (!window.moveRequested) return
    window.moveRequested = false
    window.holdOpenBriefly()
  }

  Timer {
    id: holdTimer
    interval: 1000
    onTriggered: {
      window.holdOpen = false
      if (window.autohide) hideTimer.restart()
    }
  }

  // The edge the pointer is nearest while the dock is dragged, shown by the
  // outline that previews the move.
  function trackMove(point) {
    if (!window.dock) return
    window.dock.moveScreen = window.screen
    window.dock.moveLength = window.vertical ? body.height : body.width
    window.dock.moveThickness = window.slotSize
    window.dock.moveEdge = DockModel.nearestEdge(point.x, point.y, window.screen.width, window.screen.height, window.barEdge)
  }

  function endMove() {
    window.movingDock = false
    if (!window.dock) return
    window.dock.moveEdge = ""
    window.dock.moveScreen = null
  }
  // The bar's edge, which the dock keeps off. A hidden bar holds none.
  readonly property string barEdge: dock && dock.shell && dock.shell.bar && !dock.shell.bar.barHidden ? String(dock.shell.bar.position || "top") : ""

  // Where this window sits on its screen, which a point from the app grid's
  // fullscreen surface is given in: against its edge, clear of the space
  // other surfaces such as the bar reserve. Hyprland lists that space as
  // left, top, right, bottom.
  readonly property var reservedInsets: monitor?.lastIpcObject?.reserved || [0, 0, 0, 0]
  readonly property int workHeight: Math.max(1, screen.height - reservedInsets[1] - reservedInsets[3])

  function origin() {
    var left = reservedInsets[0], top = reservedInsets[1], right = reservedInsets[2], bottom = reservedInsets[3]
    var x = window.position === "right" ? screen.width - right - window.width : left
    var y = window.position === "bottom" ? screen.height - bottom - window.height : top
    return Qt.point(x, y)
  }

  // An app from the app grid lands where the pointer is, once it is over the
  // dock or close to it on the inward side.
  function moveExternalDrag(screenX, screenY) {
    var at = window.origin()
    var point = Qt.point(screenX - at.x - body.x, screenY - at.y - body.y)
    var reach = window.slotSize
    var along = window.vertical ? point.y : point.x
    var across = window.vertical ? point.x : point.y
    var length = window.vertical ? body.height : body.width
    var depth = window.vertical ? body.width : body.height
    var near = along >= -window.slotSize && along <= length + window.slotSize && across >= -reach && across <= depth + reach
    if (window.shown && window.autohide && near) window.revealed = true
    window.insertIndex = window.shown && near ? window.slotIndexAt(point) : -1
  }

  function dropExternalDrag(screenX, screenY, key) {
    window.moveExternalDrag(screenX, screenY)
    window.settleShifts()
    if (window.insertIndex >= 0 && key && window.dock) window.dock.pinAt(key, window.insertIndex)
    window.endExternalDrag()
  }

  function endExternalDrag() {
    window.insertIndex = -1
    if (window.autohide) hideTimer.restart()
  }

  // The slot a point along the dock falls before, counting from the first app,
  // which comes after the apps button.
  function slotIndexAt(point) {
    var along = window.vertical ? point.y : point.x
    var relative = Math.round(along / window.slotSize - window.leading)
    return window.firstApp + Math.max(0, Math.min(window.capacity, relative))
  }
  property string menuKey: ""
  readonly property var menuItem: menuKey && dock ? dock.itemFor(menuKey) : null
  onMenuItemChanged: if (menuKey && !menuItem) closeMenu()
  property Item menuSlot: null
  // The apps button's menu: where the dock sits, the layout, and when the dock
  // is out. Each opens its choices in a submenu beside it, on hover as a menu
  // bar's do, or on a click.
  property bool settingsMenu: false
  property string openSubmenu: ""
  // Whether the submenu opens on the near side of the menu, for the rows'
  // marks to point that way.
  readonly property bool submenuBefore: submenu.x < menu.x

  onWorkspaceIdChanged: {
    dismissPreview()
    if (dock) dock.readMode(workspaceId)
  }
  onShownChanged: {
    if (shown) return
    closeMenu()
    endMove()
    window.revealed = false
  }
  Component.onCompleted: if (dock) dock.readMode(workspaceId)

  function openMenu(item, slot) {
    window.customizing = false
    window.settingsMenu = false
    if (!item) return
    window.menuKey = item.key
    window.menuSlot = slot
  }

  function openSettingsMenu(slot) {
    window.customizing = false
    window.menuKey = ""
    window.openSubmenu = ""
    window.settingsMenu = true
    window.menuSlot = slot
  }

  // The layout picked here goes to the workspace the dock is on and becomes
  // the default every workspace uses, as under Appearance > Workspace Layout.
  // Other workspaces with windows on them keep the layout they have. The
  // layout commands act on the focused workspace, so a choice on another
  // screen's dock focuses that screen first. The default is saved only when
  // it changes, as saving it reloads Hyprland, and not at all for a workspace
  // that cannot take a layout, such as a named one.
  function setLayout(mode) {
    var command = "omarchy-hyprland-workspace-layout-toggle " + mode
      + " && if [[ $(omarchy-hyprland-workspace-layout-default) != \"" + mode + "\" ]]; then omarchy-hyprland-workspace-layout-default " + mode + "; fi"
    if (window.monitor && !window.monitor.focused)
      command = "hyprctl dispatch " + Util.shellQuote("hl.dsp.focus({ monitor = \"" + window.monitor.name + "\" })") + " >/dev/null && { " + command + "; }"
    Util.execDetached(command)
  }

  function settleShifts() {
    window.animateShifts = false
    Qt.callLater(function() { window.animateShifts = true })
  }

  function endDrag() {
    window.settleShifts()
    window.hoverStale = true
    window.dragIndex = -1
    window.dropIndex = -1
    window.dragOffset = 0
  }

  function closeMenu() {
    window.customizing = false
    window.menuKey = ""
    window.settingsMenu = false
    window.openSubmenu = ""
    window.menuSlot = null
    if (window.autohide) hideTimer.restart()
  }

  // Places the menu inward of the dock, centered on a slot.
  function popupX(slot, popup) {
    if (!slot) return 0
    var center = slot.mapToItem(window.contentItem, slot.width / 2, 0).x
    if (window.position === "left") return body.x + body.width + window.gap
    if (window.position === "right") return body.x - window.gap - popup.width
    return Math.max(window.gap, Math.min(window.width - popup.width - window.gap, center - popup.width / 2))
  }

  // A submenu sits beside the menu, away from the dock, with its first row
  // level with the row that opened it, as far as the room inward of the dock
  // allows. It overlaps the menu by a border, as macOS's do, so the two share
  // one edge rather than standing a sliver apart.
  function submenuX(popup) {
    var after = menu.x + menu.width - Style.normalBorderWidth
    var before = menu.x - popup.width + Style.normalBorderWidth
    if (window.position === "left") return after
    if (window.position === "right") return before
    if (Commons.I18n.rightToLeft) return before >= window.gap ? before : after
    return after + popup.width <= window.width - window.gap ? after : before
  }

  function submenuY(row, popup) {
    if (!row) return 0
    var top = menu.y + menuColumn.y + row.y - popup.contentTopInset
    var low = window.position === "top" ? body.y + body.height + window.gap : window.gap
    var high = window.position === "bottom" ? body.y - window.gap - popup.height : window.height - popup.height - window.gap
    return Math.max(low, Math.min(high, top))
  }

  function popupY(slot, popup) {
    if (!slot) return 0
    var center = slot.mapToItem(window.contentItem, 0, slot.height / 2).y
    if (window.position === "top") return body.y + body.height + window.gap
    if (window.position === "bottom") return body.y - window.gap - popup.height
    return Math.max(window.gap, Math.min(window.height - popup.height - window.gap, center - popup.height / 2))
  }

  color: "transparent"
  WlrLayershell.namespace: "omarchy-dock"
  WlrLayershell.layer: WlrLayer.Top
  WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
  // Kept clear of the bar's reserved edge, without reserving one of its own:
  // floating windows go where they are put.
  exclusionMode: ExclusionMode.Normal
  exclusiveZone: 0

  anchors {
    top: window.position !== "bottom"
    bottom: window.position !== "top"
    left: window.position !== "right"
    right: window.position !== "left"
  }

  // Changing an anchored layer's depth can briefly show the previous
  // buffer at the new origin. Keep the surface fixed across hover, clicks
  // and menus. The mask below limits input to the visible controls.
  readonly property int previewDepth: Math.min(Style.space(vertical ? 910 : 542),
      Math.floor((vertical ? screen.width : screen.height) * 0.72))
  readonly property int depthNeeded: Math.max(previewDepth, popupRoom + (vertical ? submenuRoom : 0))
  implicitWidth: window.vertical ? window.gap + window.slotSize + depthNeeded : 0
  implicitHeight: window.vertical ? 0 : Math.min(workHeight, window.gap + window.slotSize + depthNeeded)

  mask: Region {
    item: window.contentShown ? body : null

    Region { item: window.shown && window.autohide ? edgeTrigger : null }
    Region { item: peek.visible ? peek : null }
    Region { item: customPanel.visible ? customPanel : null }
    Region { item: menu.visible ? menu : null }
    Region { item: submenu.visible ? submenu : null }
  }

  onAutohideChanged: window.revealed = autohide && (bodyHover.hovered || edgeHover.hovered || peek.hovered)

  Timer {
    id: hideTimer
    // Long enough to cross a gap between the edge and the icons, no longer.
    interval: 150
    onTriggered: {
      if (!bodyHover.hovered && !edgeHover.hovered && !peek.visible && !window.menuOpen && !window.dragging && !window.movingDock && !window.holdOpen) window.revealed = false
    }
  }

  // The zone that brings an auto-hidden dock back and keeps it out. Tucked, it
  // is a strip along the screen edge, running past both ends of the dock so a
  // pointer aimed at the last icon still lands in it. Out, it reaches around
  // the dock by half its depth, so a pointer straying just off the icons does
  // not send the dock away.
  Item {
    id: edgeTrigger

    readonly property int margin: Math.round((window.slotSize + window.gap) / 2)
    readonly property int depth: window.tucked ? (window.gap + Style.spacing.xxs) * 2 : window.gap + window.slotSize + margin
    readonly property int length: (window.vertical ? body.height : body.width) + margin * 2

    x: window.position === "left" ? 0 : window.position === "right" ? window.width - depth : body.x - margin
    y: window.position === "top" ? 0 : window.position === "bottom" ? window.height - depth : body.y - margin
    width: window.vertical ? depth : length
    height: window.vertical ? length : depth

    HoverHandler {
      id: edgeHover
      onHoveredChanged: {
        if (hovered) window.revealed = true
        else hideTimer.restart()
      }
    }
  }

  // A drag enters at the reveal edge even when the dock is tucked. The
  // target remains stationary while the icons slide up under the pointer.
  DropArea {
    id: files
    enabled: window.shown && window.prefs.fileDrop && !window.dragging && !window.menuOpen
    keys: ["text/uri-list"]
    z: 4
    width: body.width
    height: body.height
    x: window.vertical ? (window.position === "right" ? window.width - width : 0) : body.x
    y: window.vertical ? body.y : (window.position === "bottom" ? window.height - height : 0)
    property string key: ""
    function target(x, y) {
      var relative = Math.floor((window.vertical ? y : x) / window.slotSize) - window.leading
      if (relative < 0 || relative >= window.capacity) return ""
      var item = appRepeater.itemAt(window.firstApp + relative)
      var entry = item && window.dock ? window.dock.entryFor(item.modelData) : null
      return entry && /%[fFuU]/.test(entry.execString || "") ? item.key : ""
    }
    property int direction: 0
    Timer {
      interval: 600
      repeat: true
      running: files.containsDrag && files.direction !== 0
      onTriggered: window.page(files.direction)
    }
    function track(event) {
      var slot = Math.floor((window.vertical ? event.y : event.x) / window.slotSize)
      direction = !window.paged ? 0 : slot === 1 ? -1 : slot === window.capacity + 2 ? 1 : 0
      key = target(event.x, event.y)
      if (event.supportedActions & Qt.CopyAction) event.accept(Qt.CopyAction)
      else event.accepted = false
    }
    onEntered: function(event) {
      window.dismissPreview()
      if (event.supportedActions & Qt.CopyAction) window.revealed = true
      track(event)
    }
    onPositionChanged: function(event) { track(event) }
    onContainsDragChanged: if (!containsDrag) hideTimer.restart()
    onDropped: function(event) {
      var id = target(event.x, event.y)
      if (id && (event.supportedActions & Qt.CopyAction) && window.dock.openFiles(id, event.urls))
        event.accept(Qt.CopyAction)
      else event.accepted = false
      key = ""
      hideTimer.restart()
    }
    onExited: { key = ""; hideTimer.restart() }
  }

  HyprlandFocusGrab {
    active: window.menuOpen
    windows: [window]
    onCleared: window.closeMenu()
  }

  // A glassy dock stands its icons on a see-through shelf of the theme's
  // background, which Hyprland blurs behind (the dock-glassy toggle, as for a
  // glassy bar); a clear one leaves them bare on whatever is under them. An
  // auto dock goes by its workspace having a window and not by what the
  // dock is over: any choice made by that was wrong on some window.
  //
  // The shelf belongs to the dock, and slides and dims with it. It wraps the
  // icons and not the slots the icons sit in, so it is slim and stands clear
  // of the screen edge, with more room past the ends than across: equal
  // room looks tighter at the ends, where the icons' own shapes fall away.
  // Along a side it is as wide as the slots: icons are as wide as they get
  // more often than as tall, and a slim shelf pinches them.
  Rectangle {
    readonly property int inset: Math.max(0, window.iconInset - Style.spacing.sm)
    readonly property int past: Style.spacing.xxs

    id: shelf

    // The window that makes an auto dock glassy can also send the dock
    // off, and the shelf would flash onto it as it left. A dock on its way out
    // stays as it was, and has the shelf the next time it comes. Asked once
    // everything the window changes has settled, in whichever order the
    // bindings update.
    property bool on: false
    readonly property bool leaving: window.tucked && body.tuck < body.tuckTarget

    function place() {
      if (!(window.glassy && leaving)) on = window.glassy
    }

    onLeavingChanged: place()
    Component.onCompleted: place()

    Connections {
      target: window
      function onGlassyChanged() { Qt.callLater(shelf.place) }
    }

    visible: on && window.present && body.tuck < window.slotSize + window.gap
    opacity: body.opacity
    color: Util.alpha(Commons.Color.background, window.prefs.opacity / 100)
    radius: Math.round(window.slotSize * 0.2)
    x: window.vertical ? body.x + window.leftInset : body.x - past
    y: window.vertical ? body.y - past : body.y + window.topInset + inset
    width: window.vertical ? window.slotSize : body.width + past * 2
    height: window.vertical ? body.height + past * 2 : window.slotSize - inset * 2
  }

  Item {
    id: body

    // Dimmed while the dock is being dragged to another edge.
    opacity: window.movingDock ? 0.45 : 1
    Behavior on opacity { NumberAnimation { duration: Style.duration(120); easing.type: Easing.OutCubic } }

    // The strip keeps its order in every language, like the bar: drags and
    // drops reckon slots along x from the first app. Only the menu mirrors.
    LayoutMirroring.enabled: false
    LayoutMirroring.childrenInherit: true

    width: slots.implicitWidth
    height: slots.implicitHeight
    // How far the dock is tucked past its edge. Auto-hide slides it, but only
    // on the workspace it was already out on: a dock that was not shown, or
    // one arriving with a switch of workspace, is where it belongs at once.
    // Switching happens all day, and a dock sliding off as the windows come
    // in says nothing about where either went.
    readonly property real tuckTarget: window.tucked ? window.slotSize + window.gap : 0
    property real tuck: 0
    // The workspace the dock has been placed on. It follows a switch only
    // once everything the switch changes has settled, so whatever comes of
    // the switch finds the two apart, in whichever order the bindings update.
    property int tuckWorkspace: -1

    // Under a fullscreen window the dock is out of sight and stays where it
    // was on the workspace before. The compositor brings a layer it hid back
    // as last drawn, some frames before the shell can draw it again, and the
    // workspace gone back to is most often the one just left: tucked here, the
    // wallpaper would stand without its dock for those frames.
    function placeTuck() {
      if (window.covered()) return
      tuckMotion.stop()
      if (window.present && tuckWorkspace === window.workspaceId) {
        tuckMotion.to = tuckTarget
        tuckMotion.start()
      } else {
        tuck = tuckTarget
      }
    }

    function catchUpTuck() {
      if (window.covered()) return
      tuckMotion.stop()
      tuck = tuckTarget
    }

    function settleWorkspace() {
      tuckWorkspace = window.workspaceId
    }

    onTuckTargetChanged: placeTuck()
    Component.onCompleted: {
      settleWorkspace()
      tuck = tuckTarget
    }

    Connections {
      target: window
      function onWorkspaceIdChanged() { Qt.callLater(body.settleWorkspace) }
      function onShownChanged() { body.catchUpTuck() }
    }

    // Tucking away is quicker than coming back, though not so quick that the
    // dock seems to vanish rather than slide off. A gentler curve than
    // Style.easeOut, which crosses the short slide in a frame or two.
    NumberAnimation {
      id: tuckMotion
      target: body
      property: "tuck"
      duration: Style.duration(tuckMotion.to > 0 ? 156 : 180)
      easing.type: Easing.OutCubic
    }

    x: window.position === "left" ? -tuck
      : window.position === "right" ? window.width - width + tuck
      : Math.round((window.width - width) / 2)
    y: window.position === "top" ? -tuck
      : window.position === "bottom" ? window.height - height + tuck
      : Math.round((window.height - height) / 2)

    HoverHandler {
      id: bodyHover
      onHoveredChanged: if (!hovered && window.autohide) hideTimer.restart()
      // Only a real move clears it: the release itself reports the pointer too.
      onPointChanged: {
        if (!window.hoverStale || window.dragging) return
        var at = point.position
        if (Math.hypot(at.x - window.dropPoint.x, at.y - window.dropPoint.y) > Style.space(4)) window.hoverStale = false
      }
    }

    Grid {
      id: slots
      anchors.centerIn: parent
      columns: window.vertical ? 1 : appRepeater.count + 3

      AppsSlot {}
      PageSlot { direction: -1 }

      Repeater {
        id: appRepeater
        model: window.dock ? window.dock.itemModel : null

        delegate: AppSlot {}
      }
      PageSlot { direction: 1 }
    }
  }

  component Slot: Item {
    id: slot

    // Only the dragged icon is lifted while a drag is on; none of the others
    // pop as it passes over them.
    property bool hovered: mouse.containsMouse && !window.hoverStale && !window.dragging
    property bool pressed: mouse.pressed
    // The pointer always targets the original slots. Only the artwork shifts.
    readonly property real distance: window.zooming
      ? ((window.vertical ? y : x) + window.slotSize / 2 - window.cursorAxis) / window.slotSize : 3
    readonly property real magnify: Actions.magnification(Math.abs(distance), window.prefs.zoom)
    readonly property real spread: window.zooming ? Math.max(-1, Math.min(1, distance)) *
      Math.max(0, (window.prefs.zoom / 100 - 1) * window.iconSize * 0.77 - window.iconInset * 1.7) : 0
    property real offset: spread
    Behavior on offset { NumberAnimation { duration: Style.duration(110); easing.type: Easing.OutCubic } }
    property alias mouse: mouse

    width: window.slotSize + (window.vertical ? window.gap : 0)
    height: window.slotSize + (window.vertical ? 0 : window.gap)

    MouseArea {
      id: mouse
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      acceptedButtons: Qt.LeftButton | Qt.MiddleButton | Qt.RightButton
    }
  }

  component PageSlot: Slot {
    id: arrow
    required property int direction
    visible: window.paged
    enabled: direction < 0 ? window.firstApp > 0 : window.firstApp < window.lastStart
    mouse.onClicked: window.page(direction)
    Text {
      anchors.centerIn: parent
      textFormat: Text.PlainText
      text: window.vertical ? (arrow.direction < 0 ? "↑" : "↓") : (arrow.direction < 0 ? "←" : "→")
      color: Commons.Color.foreground
      font.pixelSize: window.iconSize
      opacity: arrow.enabled ? 1 : 0.35
    }
  }

  component AppsSlot: Slot {
    id: appsSlot

    property real displayedShift: window.insertIndex >= 0 ? -window.slotSize / 2 : 0
    property point pressPoint
    property bool dragged: false

    mouse.cursorShape: window.movingDock ? Qt.ClosedHandCursor : Qt.PointingHandCursor

    // Where the pointer is on the screen, which the dock's edge is chosen by.
    function screenPoint(event) {
      var at = window.origin()
      var point = appsSlot.mapToItem(window.contentItem, event.x, event.y)
      return Qt.point(at.x + point.x, at.y + point.y)
    }

    // Only the left button drags; another pressed meanwhile is no part of it.
    // A drag dropped away from the button is followed by no click to clear
    // its mark, so any press outside a drag starts clean.
    mouse.onPressed: function(event) {
      if (!window.movingDock) appsSlot.dragged = false
      if (event.button === Qt.LeftButton) appsSlot.pressPoint = Qt.point(event.x, event.y)
    }

    // Past a short way from where it was pressed, the press is a move of the
    // whole dock rather than a click. From then on the dock dims and an
    // outline shows the edge it would land on.
    mouse.onPositionChanged: function(event) {
      if (!(appsSlot.mouse.pressedButtons & Qt.LeftButton)) return
      if (!window.movingDock) {
        if (Math.hypot(event.x - appsSlot.pressPoint.x, event.y - appsSlot.pressPoint.y) < Style.space(6)) return
        window.closeMenu()
        appsSlot.dragged = true
        window.movingDock = true
      }
      window.trackMove(appsSlot.screenPoint(event))
    }

    mouse.onReleased: function(event) {
      if (!window.movingDock || event.button !== Qt.LeftButton) return
      window.trackMove(appsSlot.screenPoint(event))
      var edge = window.dock ? window.dock.moveEdge : ""
      window.endMove()
      if (edge && edge !== window.position) window.moveTo(edge)
      else if (window.autohide) hideTimer.restart()
    }

    mouse.onCanceled: {
      window.endMove()
      if (window.autohide) hideTimer.restart()
    }

    Behavior on displayedShift {
      enabled: window.animateShifts
      NumberAnimation { duration: Style.duration(150); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
    }

    transform: Translate {
      x: window.vertical ? 0 : appsSlot.displayedShift
      y: window.vertical ? appsSlot.displayedShift : 0
    }

    mouse.onClicked: function(event) {
      // A drag ends in a release over the button, which is not a click on it.
      if (appsSlot.dragged) {
        appsSlot.dragged = false
        return
      }
      if (event.button === Qt.RightButton) {
        window.openSettingsMenu(appsSlot)
        return
      }
      window.closeMenu()
      if (window.dock) window.dock.openApps()
    }

    // A grid of app squares reads as "all apps" in any icon theme. Drawn
    // rather than taken from a font, so its edges stay crisp on the
    // transparent dock and it fills its slot like the app icons beside it.
    Item {
      x: window.leftInset + window.iconInset
      y: window.topInset + window.iconInset
      width: window.iconSize
      height: window.iconSize
      scale: appsSlot.magnify
      transform: Translate {
        x: window.vertical ? 0 : appsSlot.offset
        y: window.vertical ? appsSlot.offset : 0
      }
      transformOrigin: window.popOrigin

      Behavior on scale { NumberAnimation { duration: Style.duration(120); easing.type: Easing.OutCubic } }

      Grid {
        // Snapped to device pixels, so a scaled display can use its half steps.
        readonly property real square: Math.round(window.iconSize * 0.185 * Screen.devicePixelRatio) / Screen.devicePixelRatio
        // A theme change fades it with the bar's palette.
        property color tint: Commons.Color.bar.text

        Behavior on tint { ColorAnimation { duration: Style.duration(250); easing.type: Easing.OutCubic } }

        anchors.centerIn: parent
        columns: 3
        spacing: Math.round(window.iconSize * 0.09)

        Repeater {
          model: 9

          delegate: Rectangle {
            width: parent.square
            height: parent.square
            radius: Math.max(1, Math.round(parent.square * 0.2))
            color: parent.tint
          }
        }
      }
    }
  }

  component AppSlot: Slot {
    id: appSlot

    required property int index
    required property string key
    visible: index >= window.firstApp && index < window.firstApp + window.capacity
    readonly property var modelData: window.dock ? window.dock.itemFor(key) : null
    readonly property bool launching: !!window.dock && window.dock.isLaunching(key)
    readonly property bool lifted: window.dragIndex === index
    property point pressPoint
    property bool dragged: false
    property real pulse: 1
    readonly property var info: window.dock ? window.dock.status.apps[key.toLowerCase()] || {} : ({})
    readonly property int unread: !window.prefs.badges ? 0 :
      (info.badge !== undefined ? info.badge : window.prefs.estimates ? Actions.titleCount(modelData) : 0)
    readonly property bool partial: window.prefs.estimates && window.prefs.progress && !!window.dock &&
      Actions.partialFor(key, window.dock.items, window.dock.status.partial)
    readonly property bool motion: window.prefs.motion && !Style.reduceMotion
    readonly property bool hasDivider: Actions.separatorAt(window.prefs, modelData,
      window.dock && index > 0 ? window.dock.items[index - 1] : null)
    readonly property bool dropTarget: files.containsDrag && files.key === key
    readonly property int minimizedCount: modelData ? modelData.windows.filter(function(c) { return c.minimized }).length : 0
    property int previousMinimized: -1
    property real lift: 0
    property real compress: 1
    Component.onCompleted: previousMinimized = minimizedCount
    onMinimizedCountChanged: {
      if (previousMinimized >= 0 && minimizedCount > previousMinimized && motion && window.contentShown) shrink.restart()
      previousMinimized = minimizedCount
    }
    onLaunchingChanged: if (launching && motion && window.contentShown) hop.restart()
    onMotionChanged: if (!motion) { hop.stop(); shrink.stop(); lift = 0; compress = 1 }

    SequentialAnimation {
      id: hop
      NumberAnimation { target: appSlot; property: "lift"; from: 0; to: window.iconSize * 0.22; duration: Style.duration(118); easing.type: Easing.OutCubic }
      NumberAnimation { target: appSlot; property: "lift"; to: 0; duration: Style.duration(150); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
    }
    SequentialAnimation {
      id: shrink
      NumberAnimation { target: appSlot; property: "compress"; from: 1; to: 0.84; duration: Style.duration(100); easing.type: Easing.OutCubic }
      NumberAnimation { target: appSlot; property: "compress"; to: 1; duration: Style.duration(155); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
    }
    Rectangle {
      visible: appSlot.dropTarget
      anchors.fill: parent
      anchors.margins: Style.space(3)
      color: Util.alpha(Commons.Color.accent, 0.2)
      border.width: Style.space(2)
      border.color: Commons.Color.accent
      radius: Style.cornerRadius
    }
    Rectangle {
      visible: !window.dragging && window.insertIndex < 0 &&
          appSlot.hasDivider
      width: window.vertical ? Math.round(window.iconSize * 0.78) : Math.max(1, Style.space(1))
      height: window.vertical ? Math.max(1, Style.space(1)) : Math.round(window.iconSize * 0.78)
      x: window.vertical ? Math.round((parent.width - width) / 2) : 0
      y: window.vertical ? 0 : Math.round((parent.height - height) / 2)
      color: Util.alpha(Commons.Color.foreground, window.zooming ? 0.15 : 0.38)
      radius: 1
    }

    readonly property var player: window.prefs.media ? Actions.playerFor(key, Mpris.players.values) : null
    readonly property int count: modelData ? modelData.windows.length : 0
    onHoveredChanged: {
      if (!hovered && window.previewSlot === appSlot) leaveDelay.restart()
    }
    Timer {
      interval: 350
      running: appSlot.hovered && !files.containsDrag && window.contentShown && !window.menuOpen && !appSlot.pressed
        && !window.movingDock && window.insertIndex < 0 && window.previewSlot !== appSlot
      onTriggered: {
        leaveDelay.stop()
        window.previewSlot = appSlot
      }
    }
    Timer { id: wheelDelay; interval: 140 }
    mouse.onWheel: function(event) {
      if (!window.prefs.wheel || window.menuOpen || window.dragging || count < 2 || !event.angleDelta.y) {
        event.accepted = false
        return
      }
      if (wheelDelay.running) return
      window.dismissPreview()
      window.dock.cycle(appSlot.modelData, event.angleDelta.y < 0 ? 1 : -1)
      wheelDelay.start()
    }

    // Slots between where the dragged app was and where it would land step
    // aside to make room; the dragged one follows the pointer.
    readonly property real shift: window.insertIndex >= 0 ? (index >= window.insertIndex ? 1 : -1) * window.slotSize / 2
      : !window.dragging ? 0
      : lifted ? window.dragOffset
      : (window.dragIndex < index && index <= window.dropIndex) ? -window.slotSize
      : (window.dropIndex <= index && index < window.dragIndex) ? window.slotSize
      : 0
    property real displayedShift: shift

    // Only while dragging: once the drop reorders the slots, they are already
    // where they were shown.
    Behavior on displayedShift {
      enabled: window.animateShifts && ((window.dragging && !appSlot.lifted) || window.insertIndex >= 0)
      NumberAnimation { duration: Style.duration(150); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
    }

    z: lifted ? 1 : 0

    // The slot, and the pointer handling in it, stays where it is; only the
    // icon moves. Reading the pointer through a slot that moves with it would
    // feed each move back into the next.
    function bodyPoint(event) {
      return appSlot.mapToItem(body, event.x, event.y)
    }

    mouse.onPressed: function(event) {
      window.dismissPreview()
      appSlot.dragged = false
      if (event.button === Qt.LeftButton) appSlot.pressPoint = appSlot.bodyPoint(event)
    }

    mouse.onPositionChanged: function(event) {
      if (!(appSlot.mouse.pressedButtons & Qt.LeftButton)) return
      var point = appSlot.bodyPoint(event)
      var delta = window.vertical ? point.y - appSlot.pressPoint.y : point.x - appSlot.pressPoint.x
      // A press that wanders is a drag in the making, not a click.
      if (Math.hypot(point.x - appSlot.pressPoint.x, point.y - appSlot.pressPoint.y) > Style.space(4)) appSlot.dragged = true
      if (!window.dragging) {
        if (Math.abs(delta) < Style.space(6)) return
        window.closeMenu()
        // The landing slot first: with the dragged slot set and no landing
        // slot yet, every slot before it would count as in between and step
        // aside for a moment.
        window.dropIndex = appSlot.index
        window.dragIndex = appSlot.index
      }
      if (!appSlot.lifted) return
      window.dragOffset = delta
      window.dropIndex = window.firstApp + DockModel.dropIndex(appSlot.index - window.firstApp, delta, window.slotSize, window.capacity)
    }

    mouse.onReleased: function(event) {
      if (!appSlot.lifted) return
      window.dropPoint = appSlot.mapToItem(body, event.x, event.y)
      var from = window.dragIndex
      var to = window.dropIndex
      appSlot.dragged = true
      window.endDrag()
      window.dock.moveItem(from, to)
    }

    mouse.onCanceled: if (appSlot.lifted) window.endDrag()

    mouse.onClicked: function(event) {
      // A drag ends in a release over the app, which is not a click on it.
      if (appSlot.dragged) {
        appSlot.dragged = false
        return
      }
      if (event.button === Qt.RightButton) {
        window.openMenu(appSlot.modelData, appSlot)
        return
      }
      window.closeMenu()
      if (event.button === Qt.MiddleButton) window.dock.launch(appSlot.modelData)
      else window.dock.activate(appSlot.modelData)
    }

    // Animate the artwork without moving the pointer target.
    AppIcon {
      id: artwork
      x: window.leftInset + window.iconInset
      y: window.topInset + window.iconInset
      width: window.iconSize
      height: window.iconSize
      source: window.dock && appSlot.modelData ? window.dock.iconFor(appSlot.modelData) : ""
      opacity: appSlot.launching ? appSlot.pulse : 1
      transform: Translate {
        x: window.vertical ? (window.position === "left" ? appSlot.lift : -appSlot.lift) : appSlot.displayedShift + appSlot.offset
        y: window.vertical ? appSlot.displayedShift + appSlot.offset : (window.position === "top" ? appSlot.lift : -appSlot.lift)
      }
      scale: appSlot.lifted ? 1.1 : appSlot.magnify * appSlot.compress
      transformOrigin: window.popOrigin

      Behavior on scale {
        enabled: !shrink.running
        NumberAnimation { duration: Style.duration(120); easing.type: Easing.OutCubic }
      }
    }

    // App-published counts and transfers are independent of the window count.
    Rectangle {
      id: unreadBadge
      visible: appSlot.unread > 0
      height: Math.max(Style.space(17), unreadLabel.implicitHeight + Style.space(4))
      width: Math.max(height, unreadLabel.implicitWidth + Style.space(9))
      x: artwork.x - width * 0.22 + (window.vertical ? 0 : appSlot.displayedShift + appSlot.offset)
      y: counter.y
      radius: height / 2
      color: Commons.Color.urgent
      border.color: Commons.Color.background
      border.width: 1
      Text {
        id: unreadLabel
        anchors.centerIn: parent
        textFormat: Text.PlainText
        font.family: Style.font.family
        font.pixelSize: Style.font.caption
        font.bold: true
        color: Commons.Color.background
        text: appSlot.unread > 99 ? Commons.I18n.formatNumber(99) + "+" : Commons.I18n.formatNumber(appSlot.unread)
      }
    }
    Rectangle {
      id: transfer
      readonly property bool known: typeof appSlot.info.progress === "number"
      visible: window.prefs.progress && (known || appSlot.partial)
      x: artwork.x + (window.vertical ? 0 : appSlot.displayedShift + appSlot.offset)
      y: artwork.y + artwork.height - height + (window.vertical ? appSlot.displayedShift + appSlot.offset : 0)
      width: artwork.width
      height: Style.space(6)
      radius: height / 2
      color: Commons.Color.background
      border.color: Util.alpha(Commons.Color.foreground, 0.5)
      Rectangle {
        id: fill
        readonly property real travel: Math.max(0, parent.width - width - 2)
        property real phase: 0
        width: (parent.width - 2) * (transfer.known ? appSlot.info.progress : 0.36)
        height: parent.height - 2
        radius: height / 2
        x: 1 + (transfer.known ? 0 : travel * (appSlot.motion ? phase : 0.5))
        y: 1
        color: Commons.Color.accent
        SequentialAnimation on phase {
          running: transfer.visible && !transfer.known && appSlot.motion && window.contentShown
          loops: Animation.Infinite
          NumberAnimation { from: 0; to: 1; duration: Style.duration(280); easing.type: Easing.InOutSine }
          NumberAnimation { from: 1; to: 0; duration: Style.duration(280); easing.type: Easing.InOutSine }
        }
      }
    }

    // A count belongs to the app, not to the focused window.
    Rectangle {
      id: counter
      readonly property bool urgent: window.prefs.counts && !!appSlot.modelData && appSlot.modelData.windows.some(function(c) {
        return c.handle && c.handle.urgent
      })
      visible: (window.prefs.counts && appSlot.count > 1) || playing || urgent
      readonly property bool playing: !!appSlot.player && appSlot.player.isPlaying
      height: Math.max(Style.space(16), badge.implicitHeight + Style.space(3))
      width: Math.max(height, badge.implicitWidth + Style.space(8))
      x: artwork.x + artwork.width - width * 0.76 + (window.vertical ? 0 : appSlot.displayedShift + appSlot.offset)
      y: artwork.y - height * 0.2 + (window.vertical ? appSlot.displayedShift + appSlot.offset : 0)
      radius: height / 2
      color: urgent ? Commons.Color.foreground : Commons.Color.accent
      border.width: 1
      border.color: Commons.Color.background
      Text {
        id: badge
        anchors.centerIn: parent
        font.family: Style.font.family
        font.pixelSize: Style.font.caption
        font.bold: true
        textFormat: Text.PlainText
        color: Commons.Color.background
        text: (counter.urgent ? "!" : counter.playing ? "♫" : "") + (window.prefs.counts && appSlot.count > 1 ? Commons.I18n.formatNumber(appSlot.count) : "")
      }
    }

    // Follow the same group of windows as activation, including minimized ones.
    Rectangle {
      readonly property var clients: appSlot.modelData ? appSlot.modelData.windows : []
      readonly property bool focused: clients.some(function(client) {
        return client.toplevel && client.toplevel.activated
      })
      readonly property int dot: Math.max(5, Style.space(5))
      readonly property int length: focused ? dot * 3 : dot
      readonly property int center: Math.round((window.slotSize - length) / 2)
      readonly property int edgeOffset: Math.max(0, Math.round((window.iconInset - dot) / 2))
      readonly property int edge: window.position === "left" || window.position === "top"
        ? edgeOffset : window.slotSize - dot - edgeOffset

      visible: clients.length > 0
      width: window.vertical ? dot : length
      height: window.vertical ? length : dot
      x: window.leftInset + (window.vertical ? edge : center + appSlot.displayedShift)
      y: window.topInset + (window.vertical ? center + appSlot.displayedShift : edge)
      radius: dot / 2
      color: focused ? Commons.Color.accent : Commons.Color.foreground
      border.width: 1
      border.color: Util.alpha(Commons.Color.background, 0.75)
    }

    // With animations off it holds still rather than spinning through
    // zero-length steps.
    SequentialAnimation {
      running: appSlot.launching && appSlot.motion && window.contentShown
      loops: Animation.Infinite
      onRunningChanged: if (!running) appSlot.pulse = 1

      NumberAnimation { target: appSlot; property: "pulse"; from: 1; to: window.pulseOpacity; duration: Style.duration(280); easing.type: Easing.InOutSine }
      NumberAnimation { target: appSlot; property: "pulse"; to: 1; duration: Style.duration(280); easing.type: Easing.InOutSine }
    }
  }

  // A theme switch redraws Omarchy's app icons. The icon on screen stays until
  // its successor has loaded, rather than blanking while it loads, and the new
  // one fades in over it like the bar's palette.
  component AppIcon: Item {
    id: appIcon

    property url source

    function reveal() {
      if (current.status !== Image.Loading && previous.source.toString() !== "") fadeIn.restart()
    }

    onSourceChanged: {
      fadeIn.stop()
      // Set while the current image still holds it, so it comes from the
      // cache. One still loading leaves the icon on screen where it is.
      if (current.status === Image.Ready) previous.source = current.source
      current.opacity = previous.source.toString() !== "" ? 0 : 1
      current.source = appIcon.source
      appIcon.reveal()
    }
    Component.onCompleted: current.source = appIcon.source

    Image {
      id: previous
      anchors.fill: parent
      sourceSize: current.sourceSize
      fillMode: Image.PreserveAspectFit
      asynchronous: true
      smooth: true
      mipmap: true
    }

    Image {
      id: current
      anchors.fill: parent
      sourceSize: Qt.size(window.iconSize * 2, window.iconSize * 2)
      fillMode: Image.PreserveAspectFit
      asynchronous: true
      smooth: true
      mipmap: true
      onStatusChanged: appIcon.reveal()
    }

    NumberAnimation {
      id: fadeIn
      target: current
      property: "opacity"
      to: 1
      duration: Style.duration(250)
      easing.type: Easing.OutCubic
      onFinished: previous.source = ""
    }
  }

  BorderSurface {
    id: menu

    readonly property var item: window.menuItem
    readonly property bool hasEntry: !!item && !!window.dock && !!window.dock.entryFor(item)
    readonly property bool running: !!item && item.windows.length > 0
    readonly property var quickActions: {
      var entry = hasEntry ? window.dock.entryFor(item) : null
      if (!entry || !entry.actions) return []
      return Array.from(entry.actions).filter(function(action) {
        return action && action.name && (!running || !/^new[-_]?window$/i.test(action.id))
      }).slice(0, 4)
    }

    visible: window.contentShown && !window.customizing && (!!item || window.settingsMenu)
    width: {
      var widest = Style.space(140)
      for (var i = 0; i < menuColumn.children.length; ++i) {
        var row = menuColumn.children[i]
        if (row.visible && row.contentWidth) widest = Math.max(widest, row.contentWidth)
      }
      return Math.ceil(widest) + contentLeftInset + contentRightInset
    }
    height: menuColumn.implicitHeight + padding * 2
    x: window.popupX(window.menuSlot, menu)
    y: window.popupY(window.menuSlot, menu)
    radius: Style.cornerRadius
    color: Commons.Color.popups.background
    borderSpec: Border.surfaceSpec("popups", "border", Commons.Color.popups.border, Style.normalBorderWidth)
    padding: Style.spacing.sm

    Column {
      id: menuColumn
      x: menu.contentLeftInset
      y: menu.contentTopInset
      width: menu.width - menu.contentLeftInset - menu.contentRightInset

      PopupMenuRow {
        id: positionRow
        visible: window.settingsMenu
        text: Commons.I18n.t("dock.position")
        submenu: true
        submenuBefore: window.submenuBefore
        highlighted: window.openSubmenu === "position"
        onHoveredChanged: if (hovered) window.openSubmenu = "position"
        onTriggered: window.openSubmenu = "position"
      }

      PopupMenuRow {
        id: layoutRow
        visible: window.settingsMenu
        text: Commons.I18n.t("dock.layout")
        submenu: true
        submenuBefore: window.submenuBefore
        highlighted: window.openSubmenu === "layout"
        onHoveredChanged: if (hovered) window.openSubmenu = "layout"
        onTriggered: window.openSubmenu = "layout"
      }

      PopupMenuRow {
        id: visibilityRow
        visible: window.settingsMenu
        text: Commons.I18n.t("dock.visibility")
        submenu: true
        submenuBefore: window.submenuBefore
        highlighted: window.openSubmenu === "visibility"
        onHoveredChanged: if (hovered) window.openSubmenu = "visibility"
        onTriggered: window.openSubmenu = "visibility"
      }

      PopupMenuRow {
        id: backgroundRow
        visible: window.settingsMenu
        text: Commons.I18n.t("dock.background")
        submenu: true
        submenuBefore: window.submenuBefore
        highlighted: window.openSubmenu === "background"
        onHoveredChanged: if (hovered) window.openSubmenu = "background"
        onTriggered: window.openSubmenu = "background"
      }

      PopupMenuRow {
        visible: window.settingsMenu
        text: Commons.I18n.t("dock.customize")
        onHoveredChanged: if (hovered) window.openSubmenu = ""
        onTriggered: {
          window.openSubmenu = ""
          window.customizing = true
        }
      }

      PopupMenuRow {
        visible: menu.hasEntry && menu.running
        text: Commons.I18n.t("dock.newWindow")
        onTriggered: {
          window.dock.launch(menu.item)
          window.closeMenu()
        }
      }

      Repeater {
        model: menu.quickActions
        delegate: PopupMenuRow {
          required property var modelData
          text: modelData.name
          onTriggered: {
            modelData.execute()
            window.closeMenu()
          }
        }
      }

      PopupMenuRow {
        visible: menu.hasEntry
        text: menu.item && menu.item.pinned ? Commons.I18n.t("dock.removeFromDock") : Commons.I18n.t("dock.keepInDock")
        onTriggered: {
          window.dock.setPinned(menu.item.key, !menu.item.pinned)
          window.closeMenu()
        }
      }

      PopupMenuRow {
        visible: !!menu.item && window.prefs.separators
        text: Commons.I18n.t("dock.divider")
        checked: !!menu.item && !!window.menuSlot && !!window.menuSlot.hasDivider
        onTriggered: {
          window.dock.toggleDivider(menu.item.key)
          window.closeMenu()
        }
      }

      PopupMenuRow {
        visible: menu.running
        text: Commons.I18n.t("dock.quit")
        onTriggered: {
          window.dock.quit(menu.item)
          window.closeMenu()
        }
      }
    }
  }

  BorderSurface {
    id: submenu

    // Wide enough for its longest choice with its tick, which a translation
    // can make longer than any in English: of the choices showing, or of every
    // submenu's.
    function widestOf(showing) {
      var width = 0
      for (var i = 0; i < submenuColumn.children.length; i++) {
        var choice = submenuColumn.children[i]
        if ((choice.visible || !showing) && choice.contentWidth > width) width = choice.contentWidth
      }
      return width
    }
    readonly property Item row: window.openSubmenu === "position" ? positionRow
      : window.openSubmenu === "layout" ? layoutRow
      : window.openSubmenu === "visibility" ? visibilityRow
      : window.openSubmenu === "background" ? backgroundRow
      : null

    visible: menu.visible && window.settingsMenu && !!row
    width: Math.max(Style.space(140), Math.ceil(widestOf(true))) + padding * 2
    height: submenuColumn.implicitHeight + padding * 2
    x: window.submenuX(submenu)
    y: window.submenuY(row, submenu)
    radius: Style.cornerRadius
    color: Commons.Color.popups.background
    borderSpec: Border.surfaceSpec("popups", "border", Commons.Color.popups.border, Style.normalBorderWidth)
    padding: Style.spacing.sm

    Column {
      id: submenuColumn
      x: submenu.contentLeftInset
      y: submenu.contentTopInset
      width: submenu.width - submenu.contentLeftInset - submenu.contentRightInset

      Repeater {
        model: [["top", Commons.I18n.t("dock.positionTop")], ["bottom", Commons.I18n.t("dock.positionBottom")], ["left", Commons.I18n.t("dock.positionLeft")], ["right", Commons.I18n.t("dock.positionRight")]]

        // Each row acts, then closes the menu: the actions read its item.
        delegate: PopupMenuRow {
          required property var modelData

          // The bar's edge is no place for the dock, so it isn't offered.
          visible: window.openSubmenu === "position" && modelData[0] !== window.barEdge
          text: modelData[1]
          checked: window.position === modelData[0]
          onTriggered: {
            if (modelData[0] !== window.position) window.moveTo(modelData[0])
            window.closeMenu()
          }
        }
      }

      Repeater {
        model: [["dwindle", Commons.I18n.t("dock.layoutTiling")], ["floating", Commons.I18n.t("dock.layoutFloating")], ["scrolling", Commons.I18n.t("dock.layoutScrolling")]]

        delegate: PopupMenuRow {
          required property var modelData

          visible: window.openSubmenu === "layout"
          text: modelData[1]
          // The layout of the workspace being looked at, which picking one
          // switches along with the default.
          checked: !!window.dock && (window.dock.modes[window.workspaceId] || "dwindle") === modelData[0]
          onTriggered: {
            window.setLayout(modelData[0])
            window.closeMenu()
          }
        }
      }

      Repeater {
        model: [["always", Commons.I18n.t("dock.visibilityAlways")], ["smart", Commons.I18n.t("dock.smart")],
                ["first-app", Commons.I18n.t("dock.visibilityFirstApp")], ["hidden", Commons.I18n.t("dock.visibilityHidden")]]

        delegate: PopupMenuRow {
          required property var modelData

          visible: window.openSubmenu === "visibility"
          text: modelData[1]
          checked: !!window.dock && window.dock.visibility === modelData[0]
          onTriggered: {
            Util.execDetached("omarchy-dock visibility " + modelData[0])
            window.closeMenu()
          }
        }
      }

      Repeater {
        model: [["auto", Commons.I18n.t("dock.backgroundAuto")], ["glassy", Commons.I18n.t("dock.backgroundGlassy")], ["none", Commons.I18n.t("dock.backgroundClear")]]

        delegate: PopupMenuRow {
          required property var modelData

          visible: window.openSubmenu === "background"
          text: modelData[1]
          checked: !!window.dock && window.dock.background === modelData[0]
          onTriggered: {
            Util.execDetached("omarchy-dock background " + modelData[0])
            window.closeMenu()
          }
        }
      }
    }
  }
}
