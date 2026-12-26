import QtQuick
import Quickshell
import Quickshell.Hyprland
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Context and settings menus for the dock, mapped on demand in a PopupWindow
// so the dock's own layer surface never reserves swapchain room for menus
// while they are closed.
PopupWindow {
  id: popup

  required property var dockWindow
  readonly property var dock: dockWindow ? dockWindow.dock : null
  readonly property string position: dockWindow ? dockWindow.position : "bottom"
  readonly property bool vertical: dockWindow ? dockWindow.vertical : false
  readonly property var item: dockWindow ? dockWindow.menuItem : null
  readonly property Item slot: dockWindow ? dockWindow.menuSlot : null
  readonly property bool settingsMenu: !!dockWindow && dockWindow.settingsMenu
  readonly property bool hasEntry: !!item && !!dock && !!dock.entryFor(item)
  readonly property bool running: !!item && item.windows.length > 0
  readonly property bool open: !!dockWindow && dockWindow.contentShown && (!!item || settingsMenu)
  readonly property int gap: dockWindow ? dockWindow.gap : Style.spacing.xs
  readonly property bool rtl: Commons.I18n.rightToLeft

  // Each show maps a fresh surface at a whole-number scale before Qt receives
  // the output's fractional one. Keep the menu hidden until it matches the
  // dock, and reset only on hide: at a whole-number scale the ratio dips to 1
  // after the first frame (matching Bar.qml).
  readonly property bool scaleReady: visible && !!dockWindow
    && Math.round(devicePixelRatio * 120) === Math.round(dockWindow.devicePixelRatio * 120)
  property bool revealed: false

  onVisibleChanged: if (!visible) revealed = false
  onScaleReadyChanged: if (scaleReady) Qt.callLater(function() {
    if (popup.scaleReady) popup.revealed = true
  })

  property string openSubmenu: ""
  // Latch layout/anchor mode while open so closing never flips gravity,
  // edges, or width during compositor fade-out.
  property bool latchedSettings: false
  property bool latchedSubmenuBefore: false

  function syncLatch() {
    var win = popup.dockWindow
    if (!win || !win.contentShown || (!win.menuItem && !win.settingsMenu)) return
    popup.latchedSettings = win.settingsMenu
    popup.latchedSubmenuBefore = popup.submenuBefore()
  }

  onOpenChanged: {
    if (open) syncLatch()
    else openSubmenu = ""
  }
  onSlotChanged: {
    openSubmenu = ""
    syncLatch()
    // qmllint disable unresolved-type
    if (popup.open && popup.visible && popup.slot) popup.anchor.updateAnchor()
    // qmllint enable unresolved-type
  }

  readonly property Item activeSubmenuRow: openSubmenu === "position" ? positionRow
    : openSubmenu === "layout" ? layoutRow
    : openSubmenu === "visibility" ? visibilityRow
    : openSubmenu === "background" ? backgroundRow
    : null
  readonly property bool submenuVisible: open && settingsMenu && !!activeSubmenuRow

  readonly property int menuWidth: Math.max(Style.space(140), Math.ceil(menuColumn.implicitWidth)) + menu.padding * 2
  readonly property int menuHeight: Math.ceil(menuColumn.implicitHeight) + menu.padding * 2
  readonly property int submenuReserve: latchedSettings ? Math.max(Style.space(140), Math.ceil(submenu.widestOf(false))) + submenu.padding * 2 : 0
  readonly property int overlap: Math.min(Math.floor(menuWidth / 2), Style.normalBorderWidth)
  readonly property int menuX: latchedSettings && latchedSubmenuBefore ? Math.max(0, submenuReserve - overlap) : 0

  // A submenu sits beside the menu, away from the dock, with its first row
  // level with the row that opened it, as far as the room inward of the dock
  // allows. It overlaps the menu by a border, as macOS's do, so the two share
  // one edge rather than standing a sliver apart.
  //
  // A function, not a binding: the latch reads it from onSlotChanged, which
  // can run before a binding on the slot has caught up. Going straight from an
  // app's menu to the settings menu then latched the side worked out for the
  // app's slot.
  function submenuBefore() {
    if (position === "right") return true
    if (position === "left") return false
    if (!dockWindow || !dockWindow.screen || !slot) return rtl
    var at = dockWindow.origin()
    var center = slot.mapToItem(dockWindow.contentItem, slot.width / 2, slot.height / 2)
    var menuLeft = at.x + center.x - menuWidth / 2
    var subW = Math.max(Style.space(140), Math.ceil(submenu.widestOf(false))) + submenu.padding * 2
    if (rtl) return menuLeft - subW + overlap >= gap
    return menuLeft + menuWidth + subW - overlap > dockWindow.screen.width - gap
  }

  // Places the menu inward of the dock, centered on the clicked slot, letting
  // SlideX/SlideY keep it within screen bounds (matching PopupCard.qml).
  // Computed only on anchoring so closing never snaps a fading popup to (0, 0)
  // or shifts its gravity during fade-out.
  function updateAnchor() {
    var win = popup.dockWindow
    var target = popup.slot
    if (!win || !target || !win.contentShown || (!win.menuItem && !win.settingsMenu)) return
    popup.syncLatch()

    var center = target.mapToItem(win.contentItem, target.width / 2, target.height / 2)
    var maxX = Math.max(0, win.width - 1)
    var maxY = Math.max(0, win.height - 1)
    var ax = 0
    if (popup.position === "left") {
      ax = Math.min(maxX, Math.round(win.bodyX + win.bodyWidth + popup.gap))
    } else if (popup.position === "right") {
      ax = Math.max(0, Math.round(win.bodyX - popup.gap))
    } else if (!popup.latchedSettings) {
      ax = Math.max(0, Math.min(maxX, Math.round(center.x)))
    } else if (popup.latchedSubmenuBefore) {
      ax = Math.round(center.x + popup.menuWidth / 2)
    } else {
      ax = Math.round(center.x - popup.menuWidth / 2)
    }

    var ay = popup.position === "top"
      ? Math.min(maxY, Math.round(win.bodyY + win.bodyHeight + popup.gap))
      : popup.position === "bottom"
      ? Math.max(0, Math.round(win.bodyY - popup.gap))
      : Math.max(0, Math.min(maxY, Math.round(center.y)))

    // qmllint disable unresolved-type
    popup.anchor.edges = popup.position === "left" ? Edges.Right
      : popup.position === "right" ? Edges.Left
      : popup.latchedSettings ? ((popup.position === "top" ? Edges.Bottom : Edges.Top) | Edges.Left)
      : (popup.position === "top" ? Edges.Bottom : Edges.Top)
    popup.anchor.gravity = popup.position === "left" ? Edges.Right
      : popup.position === "right" ? Edges.Left
      : popup.latchedSettings ? ((popup.position === "top" ? Edges.Bottom : Edges.Top) | (popup.latchedSubmenuBefore ? Edges.Left : Edges.Right))
      : (popup.position === "top" ? Edges.Bottom : Edges.Top)
    popup.anchor.rect.x = ax
    popup.anchor.rect.y = ay
    // qmllint enable unresolved-type
  }

  visible: open
  color: "transparent"
  implicitWidth: Math.max(1, menuWidth + (latchedSettings ? Math.max(0, submenuReserve - overlap) : 0))
  implicitHeight: Math.max(1, menuHeight)

  Binding { target: popup.contentItem; property: "LayoutMirroring.enabled"; value: popup.rtl }
  Binding { target: popup.contentItem; property: "LayoutMirroring.childrenInherit"; value: true }

  anchor {
    window: popup.dockWindow
    rect.width: 1
    rect.height: 1
    adjustment: PopupAdjustment.SlideX | PopupAdjustment.SlideY

    onAnchoring: popup.updateAnchor()
  }

  // Keep transparent space beside the menu click-through so outside clicks
  // dismiss immediately while both the menu and open submenu share one grabbed
  // surface.
  mask: Region {
    item: menu.visible ? menu : null

    Region { item: submenu.visible ? submenu : null }
  }

  // Activate the grab once the popup surface has revealed at the dock's scale
  // so pointer events route cleanly and outside clicks dismiss immediately.
  HyprlandFocusGrab {
    active: popup.visible && popup.revealed
    windows: popup.dockWindow ? [popup, popup.dockWindow] : [popup]
    onCleared: if (popup.dockWindow) popup.dockWindow.closeMenu()
  }

  BorderSurface {
    id: menu

    x: popup.menuX
    y: 0
    width: popup.menuWidth
    height: popup.menuHeight
    opacity: popup.revealed ? 1 : 0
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
        visible: popup.latchedSettings
        text: Commons.I18n.t("dock.position")
        submenu: true
        submenuBefore: popup.latchedSubmenuBefore
        highlighted: popup.openSubmenu === "position"
        onHoveredChanged: if (hovered) popup.openSubmenu = "position"
        onTriggered: popup.openSubmenu = "position"
      }

      PopupMenuRow {
        id: layoutRow
        visible: popup.latchedSettings
        text: Commons.I18n.t("dock.layout")
        submenu: true
        submenuBefore: popup.latchedSubmenuBefore
        highlighted: popup.openSubmenu === "layout"
        onHoveredChanged: if (hovered) popup.openSubmenu = "layout"
        onTriggered: popup.openSubmenu = "layout"
      }

      PopupMenuRow {
        id: visibilityRow
        visible: popup.latchedSettings
        text: Commons.I18n.t("dock.visibility")
        submenu: true
        submenuBefore: popup.latchedSubmenuBefore
        highlighted: popup.openSubmenu === "visibility"
        onHoveredChanged: if (hovered) popup.openSubmenu = "visibility"
        onTriggered: popup.openSubmenu = "visibility"
      }

      PopupMenuRow {
        id: backgroundRow
        visible: popup.latchedSettings
        text: Commons.I18n.t("dock.background")
        submenu: true
        submenuBefore: popup.latchedSubmenuBefore
        highlighted: popup.openSubmenu === "background"
        onHoveredChanged: if (hovered) popup.openSubmenu = "background"
        onTriggered: popup.openSubmenu = "background"
      }

      PopupMenuRow {
        visible: popup.hasEntry && popup.running
        text: Commons.I18n.t("dock.newWindow")
        onTriggered: {
          popup.dock.launch(popup.item)
          popup.dockWindow.closeMenu()
        }
      }

      PopupMenuRow {
        visible: popup.hasEntry
        text: popup.item && popup.item.pinned ? Commons.I18n.t("dock.removeFromDock") : Commons.I18n.t("dock.keepInDock")
        onTriggered: {
          popup.dock.setPinned(popup.item.key, !popup.item.pinned)
          popup.dockWindow.closeMenu()
        }
      }

      PopupMenuRow {
        visible: popup.running
        text: Commons.I18n.t("dock.quit")
        onTriggered: {
          popup.dock.quit(popup.item)
          popup.dockWindow.closeMenu()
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

    visible: popup.submenuVisible
    opacity: popup.revealed ? 1 : 0
    width: Math.max(Style.space(140), Math.ceil(widestOf(true))) + padding * 2
    height: Math.ceil(submenuColumn.implicitHeight) + padding * 2
    x: popup.latchedSubmenuBefore ? menu.x - width + popup.overlap : menu.x + menu.width - popup.overlap
    y: popup.activeSubmenuRow
      ? Math.max(0, Math.min(menu.height - height, Math.round(menuColumn.y + popup.activeSubmenuRow.y - contentTopInset)))
      : 0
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
          visible: popup.openSubmenu === "position" && modelData[0] !== popup.dockWindow.barEdge
          text: modelData[1]
          checked: popup.position === modelData[0]
          onTriggered: {
            if (modelData[0] !== popup.position) popup.dockWindow.moveTo(modelData[0])
            popup.dockWindow.closeMenu()
          }
        }
      }

      Repeater {
        model: [["dwindle", Commons.I18n.t("dock.layoutTiling")], ["floating", Commons.I18n.t("dock.layoutFloating")], ["scrolling", Commons.I18n.t("dock.layoutScrolling")]]

        delegate: PopupMenuRow {
          required property var modelData

          visible: popup.openSubmenu === "layout"
          text: modelData[1]
          // The layout of the workspace being looked at, which picking one
          // switches along with the default.
          checked: !!popup.dock && (popup.dock.modes[popup.dockWindow.workspaceId] || "dwindle") === modelData[0]
          onTriggered: {
            popup.dockWindow.setLayout(modelData[0])
            popup.dockWindow.closeMenu()
          }
        }
      }

      Repeater {
        model: [["always", Commons.I18n.t("dock.visibilityAlways")], ["first-app", Commons.I18n.t("dock.visibilityFirstApp")], ["hidden", Commons.I18n.t("dock.visibilityHidden")]]

        delegate: PopupMenuRow {
          required property var modelData

          visible: popup.openSubmenu === "visibility"
          text: modelData[1]
          checked: !!popup.dock && popup.dock.visibility === modelData[0]
          onTriggered: {
            Util.execDetached("omarchy-dock visibility " + modelData[0])
            popup.dockWindow.closeMenu()
          }
        }
      }

      Repeater {
        model: [["auto", Commons.I18n.t("dock.backgroundAuto")], ["glassy", Commons.I18n.t("dock.backgroundGlassy")], ["none", Commons.I18n.t("dock.backgroundClear")]]

        delegate: PopupMenuRow {
          required property var modelData

          visible: popup.openSubmenu === "background"
          text: modelData[1]
          checked: !!popup.dock && popup.dock.background === modelData[0]
          onTriggered: {
            Util.execDetached("omarchy-dock background " + modelData[0])
            popup.dockWindow.closeMenu()
          }
        }
      }
    }
  }
}
