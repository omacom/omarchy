import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import Quickshell.Services.SystemTray
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "TrayModel.js" as TrayModel

BarWidget {
  id: root
  moduleName: "omarchy.tray"

  property bool expanded: false
  property bool freeDrawerOpen: false
  readonly property real freeDrawerSceneX: freeDrawerCard.x
  readonly property real freeDrawerSceneY: freeDrawerCard.y
  readonly property real freeDrawerWidth: freeDrawerCard.width
  readonly property real freeDrawerHeight: freeDrawerCard.height
  property bool managePopupOpen: false
  property bool trayMenuOpen: false
  property var activeTrayItem: null
  property var activeTrayAnchor: null
  readonly property color foreground: bar ? bar.foreground : Commons.Color.foreground
  readonly property color barForeground: bar ? bar.barForeground : Commons.Color.foreground
  readonly property color urgent: bar ? bar.urgent : Commons.Color.bar.active
  readonly property string fontFamily: bar ? bar.fontFamily : Style.font.family
  readonly property var pinnedIds: settings.pinned instanceof Array ? settings.pinned : []
  readonly property var hiddenIds: settings.hidden instanceof Array ? settings.hidden : []
  readonly property var drawerList: freeBarMode && Array.isArray(bar.freeTrayDrawer) ? bar.freeTrayDrawer : []
  readonly property var pinnedItems: bucket("pinned")
  readonly property var drawerItems: bucket("drawer")
  readonly property var allItems: bucket("all")
  readonly property int drawerCount: drawerItems.length
  readonly property int trayItemExtent: Style.bar.iconSlot
  readonly property int trayItemGap: 0
  readonly property int trayJoinGap: 0
  // Bar widgets dragged into the tray section sit in the drawer after the
  // app icons. The bar draws them into sectionHost, and outlines it while a
  // widget is dragged, as it does the center box.
  property Item sectionHost: freeBarMode ? freeDrawerSectionArea : inlineSectionHost
  property Item inlineSectionHost: null
  readonly property var sectionShown: freeBarMode ? null : (trayContent.item ? trayContent.item.sectionShown : null)
  readonly property int sectionCount: bar && bar.layoutConfig && Array.isArray(bar.layoutConfig.tray) ? bar.layoutConfig.tray.length : 0
  readonly property real sectionExtent: sectionHost ? (vertical ? sectionHost.implicitHeight : sectionHost.implicitWidth) : 0
  readonly property bool freeBarMode: !!root.bar && root.bar.freeLayout === true
    && (!root.QsWindow.window || root.QsWindow.window.useFreeLayout !== false)
  readonly property bool hasDrawer: freeBarMode || allItems.length > 0 || sectionCount > 0 || barDragging
  readonly property int drawerExtent: drawerCount * trayItemExtent + Math.max(0, drawerCount - 1) * trayItemGap + sectionExtent
  // A widget being dragged along the bar opens the drawer, to show where it
  // can go, and so does any panel open from the tray or the tray section.
  readonly property bool barDragging: !!bar && bar.traySectionDragActive === true
  readonly property bool holdOpen: trayMenuOpen || managePopupOpen || barDragging || (!!bar && bar.traySectionPopoutOpen === true)
  // The mark under the bar sits under the icon whose menu is open.
  readonly property Item openPanelIndicatorItem: trayMenuOpen ? activeTrayAnchor : null
  // Expand briskly on hover and collapse slightly faster so the drawer stays crisp.
  readonly property int expandDuration: 200
  readonly property int collapseDuration: 135
  readonly property bool drawerOpen: !freeBarMode && (expanded || holdOpen)
  property real revealProgress: 0
  readonly property real revealExtent: drawerExtent * revealProgress
  // The pinned icons sit against the tray's fixed edge with the chevron past
  // them. Opening, the drawer grows the tray between the two and pushes the
  // chevron out of the way, while the pointer that opened it stays over the
  // drawer. A centered tray keeps the end-fixed arrangement.
  readonly property bool fixedAtStart: fixedEdge === "start"
  // The edge the tray section's widgets grow from: the one the pinned icons
  // keep to, beside which the section opens.
  readonly property string sectionEdge: fixedAtStart ? "start" : "end"

  // Submenu drill-down state. QsMenuEntry.display() renders a *platform* menu,
  // which Quickshell refuses unless the shell root sets `//@ pragma
  // UseQApplication` - omarchy's shell.qml does not, so every submenu click was
  // a silent no-op ("Cannot display PlatformMenuEntry as quickshell was not
  // started in QApplication mode" in the shell log) and apps whose whole UI is
  // submenus, e.g. radiotray-ng's station list, were unusable. QsMenuEntry
  // inherits QsMenuHandle, so a child entry can feed a nested QsMenuOpener and
  // render inside this popup instead of going through the platform. Each level
  // keeps its own live opener: a child entry is owned by its parent opener's
  // model, so collapsing the stack to a single opener would destroy the very
  // entry being displayed (submenu turns up empty).
  property var submenuStack: []
  readonly property int submenuDepth: submenuStack.length
  readonly property string currentTitle: submenuDepth > 0 ? submenuStack[submenuDepth - 1].title : ""
  readonly property var currentChildren: submenuDepth > 0
    ? submenuStack[submenuDepth - 1].opener.children
    : trayMenuOpener.children

  // Changing level rebuilds the row delegates synchronously, so the next
  // row lands under a cursor that hasn't moved. Submenu clicks used to be
  // silent no-ops, which trained users to click them twice, and that second
  // click would now fire whatever entry took the spot. Ignore row clicks for
  // a beat after each level change; a deliberate follow-up click is slower.
  property bool menuLevelSettling: false

  Component {
    id: submenuOpenerComponent
    QsMenuOpener {}
  }

  Timer {
    id: menuLevelSettleTimer
    interval: 250
    onTriggered: root.menuLevelSettling = false
  }

  function settleMenuLevel() {
    menuLevelSettling = true
    menuLevelSettleTimer.restart()
  }

  function resetTrayMenu() {
    menuLevelSettling = false
    menuLevelSettleTimer.stop()
    // Flickable keeps its offset across a model swap whenever the new content
    // is still tall enough to hold it, so a menu dismissed while scrolled
    // would otherwise reopen part-way down with its first entries off screen.
    trayMenuFlick.contentY = 0
    // Clear the reactive stack before tearing anything down, so no binding can
    // read a partially-destroyed opener while this runs. Then destroy deepest
    // first: an inner opener's menu entry is owned by its parent's children
    // model, so destroying a parent first would invalidate an entry a still-
    // live child opener references.
    var openers = submenuStack
    submenuStack = []
    for (var i = openers.length - 1; i >= 0; i--) openers[i].opener.destroy()
  }

  function enterSubmenu(entry, title) {
    var opener = submenuOpenerComponent.createObject(root, { menu: entry })
    if (!opener) return
    var stack = submenuStack.slice()
    stack.push({ opener: opener, title: title })
    submenuStack = stack
    settleMenuLevel()
  }

  function leaveSubmenu() {
    if (submenuStack.length === 0) return
    var stack = submenuStack.slice()
    var top = stack.pop()
    submenuStack = stack
    top.opener.destroy()
    settleMenuLevel()
  }

  function close() {
    managePopupOpen = false
    trayMenuOpen = false
  }

  function openTrayMenu(item, anchorItem, mouse) {
    if (!item) return

    // Apps that draw their own context menu (Windows apps under Wine) publish
    // no D-Bus menu, and Quickshell can only show D-Bus menus. Ask the app
    // for its menu instead.
    if (!item.hasMenu) {
      Util.execArgv(["omarchy-tray-context-menu", item.id])
      return
    }

    if (!item.menu) {
      var point = anchorItem.QsWindow.contentItem.mapFromItem(anchorItem, mouse.x, mouse.y)
      item.display(anchorItem.QsWindow.window, point.x, point.y)
      return
    }

    // Reset before switching items: trayMenuOpener.menu binds to
    // activeTrayItem.menu, so assigning a new item invalidates the old root's
    // children immediately, before any nested opener referencing them would
    // otherwise get torn down.
    resetTrayMenu()
    activeTrayItem = item
    activeTrayAnchor = anchorItem
    trayMenuOpen = true
  }

  function trayIconSource(icon) {
    // Quickshell already resolves the tray icon into a ready-to-use image://
    // URL, including a "?path=" fallback search dir for apps that ship their
    // tray icon outside a standard theme (e.g. Steam's flat public/ dir). Hand
    // it straight to IconImage; guessing a theme sub-directory here only broke
    // apps whose layout didn't match the guess.
    return String(icon || "")
  }

  // Symbolic icons ship a fixed fill (light or dark) that the host is meant
  // to recolor to its foreground; detect them by the freedesktop "-symbolic"
  // name suffix so they can be tinted instead of rendered as-is.
  function iconIsSymbolic(icon) {
    var name = String(icon || "").split("?")[0]
    return name.slice(-9) === "-symbolic"
  }

  function trayTooltip(item) {
    return item.tooltipTitle || item.title || item.id || ""
  }

  function classifyItem(item) {
    var iid = String(item.id || "")
    if (hiddenIds.indexOf(iid) !== -1) return "hidden"
    if (freeBarMode) return drawerList.indexOf(iid) === -1 ? "pinned" : "drawer"
    if (pinnedIds.indexOf(iid) !== -1) return "pinned"
    return "drawer"
  }

  function ownedByOmarchy(item) {
    var layout = root.bar && root.bar.layoutConfig ? root.bar.layoutConfig : null
    return TrayModel.ownedByOmarchy(item, layout)
  }

  function bucket(category) {
    if (freeBarMode && category === "pinned") return []
    var values = SystemTray.items.values
    var result = []
    for (var i = 0; i < values.length; i++) {
      var item = values[i]
      if (item.status === Status.Passive) continue
      if (ownedByOmarchy(item)) continue
      if (category === "all" || classifyItem(item) === category) result.push(item)
    }
    if (freeBarMode && category === "drawer" && result.length > 1) {
      result.sort(function(a, b) {
        var ia = drawerList.indexOf(String(a && a.id || ""))
        var ib = drawerList.indexOf(String(b && b.id || ""))
        return (ia === -1 ? 9999 : ia) - (ib === -1 ? 9999 : ib)
      })
    }
    return result
  }

  function persistTrayState(pinned, hidden) {
    if (!root.bar || !root.bar.shell || typeof root.bar.shell.updateEntryInline !== "function") return
    var id = root.moduleName || "omarchy.tray"
    root.bar.shell.updateEntryInline(id, { id: id, pinned: pinned, hidden: hidden })
  }

  function togglePin(iid) {
    if (freeBarMode) {
      root.bar.setFreeTrayPinned(iid, classifyItem({ id: iid }) !== "pinned")
      return
    }
    var p = pinnedIds.slice(), h = hiddenIds.slice()
    var idx = p.indexOf(iid)
    if (idx !== -1) p.splice(idx, 1)
    else {
      p.push(iid)
      var hi = h.indexOf(iid)
      if (hi !== -1) h.splice(hi, 1)
    }
    persistTrayState(p, h)
  }

  function toggleHide(iid) {
    var p = pinnedIds.slice(), h = hiddenIds.slice()
    var idx = h.indexOf(iid)
    if (idx !== -1) h.splice(idx, 1)
    else {
      h.push(iid)
      var pi = p.indexOf(iid)
      if (pi !== -1) p.splice(pi, 1)
    }
    persistTrayState(p, h)
  }

  visible: pinnedItems.length > 0 || hasDrawer
  clip: false
  implicitWidth: root.vertical ? root.barSize : trayContent.implicitWidth
  implicitHeight: root.vertical ? trayContent.implicitHeight : root.barSize

  Component.onCompleted: revealProgress = drawerOpen ? 1 : 0

  onDrawerOpenChanged: {
    revealAnimation.stop()
    var target = drawerOpen ? 1 : 0
    var duration = Style.duration(drawerOpen ? expandDuration : collapseDuration)
    if (duration <= 0) {
      revealProgress = target
      return
    }
    revealAnimation.to = target
    revealAnimation.duration = duration
    revealAnimation.start()
  }

  NumberAnimation {
    id: revealAnimation
    target: root
    property: "revealProgress"
    easing.type: Easing.Bezier
    easing.bezierCurve: Style.easeOut
  }

  // The section from `start`, `length` long along the bar, as far as the
  // drawer's clip from `clipStart`, `clipLength` long, shows it
  // (TrayModel.shownSpan).
  function shownSection(clipStart, clipLength, start, length) {
    var span = TrayModel.shownSpan(clipStart, clipLength, start, length)
    if (!span) return null
    return vertical
      ? { x: 0, y: span.start, width: barSize, height: span.length }
      : { x: span.start, y: 0, width: span.length, height: barSize }
  }

  Loader {
    id: trayContent
    anchors.fill: parent
    sourceComponent: root.vertical ? verticalTray : horizontalTray
  }

  Component {
    id: horizontalTray

    Item {
      id: horizontalTrayRoot

      readonly property int chevronWidth: root.hasDrawer ? expandIcon.implicitWidth : 0
      readonly property var sectionShown: root.shownSection(drawerArea.x + trayClip.x, trayClip.width, drawerArea.x + trayClip.x + drawerContent.x + section.x, section.width)

      implicitWidth: pinnedRow.implicitWidth + chevronWidth + root.revealExtent
      implicitHeight: root.barSize

      Item {
        id: drawerArea
        x: root.fixedAtStart ? pinnedRow.implicitWidth : 0
        width: horizontalTrayRoot.chevronWidth + root.revealExtent
        height: root.barSize
        visible: root.hasDrawer

        HoverHandler {
          enabled: !root.freeBarMode
          onHoveredChanged: root.expanded = hovered
        }

        BarIconButton {
          id: expandIcon
          bar: root.bar
          width: implicitWidth
          height: implicitHeight
          x: root.fixedAtStart ? root.revealExtent : 0
          text: root.freeBarMode ? "" : (root.fixedAtStart ? "\uf054" : "\uf053")
          iconComponent: root.freeBarMode ? iconsTrayComponent : null
          active: root.freeBarMode && root.freeDrawerOpen
          tooltipText: root.freeBarMode ? Commons.I18n.t("tray.iconsTray") : ""
          onPressed: function(button) {
            if (button === Qt.RightButton) root.managePopupOpen = !root.managePopupOpen
            else if (root.freeBarMode) root.freeDrawerOpen = !root.freeDrawerOpen
            else if (button === Qt.LeftButton) root.managePopupOpen = !root.managePopupOpen
          }
        }

        // The icons and the tray section travel out with the chevron from
        // beside the pinned icons, the section nearest them.
        Item {
          id: trayClip
          x: root.fixedAtStart ? 0 : expandIcon.width
          anchors.verticalCenter: parent.verticalCenter
          width: root.revealExtent
          height: root.barSize
          clip: true

          Item {
            id: drawerContent
            x: root.fixedAtStart ? root.revealExtent - root.drawerExtent : 0
            width: root.drawerExtent
            height: root.barSize

            Row {
              id: trayIcons
              x: root.fixedAtStart ? root.sectionExtent : 0
              anchors.verticalCenter: parent.verticalCenter
              spacing: root.trayItemGap
              layer.enabled: true

              Repeater {
                model: root.drawerItems
                TrayItem {}
              }
            }

            // Placed by hand: a Row leaves a child with no width where it
            // was, and an empty section has none.
            SectionArea {
              id: section
              x: root.fixedAtStart ? 0 : trayIcons.width
              anchors.verticalCenter: parent.verticalCenter
            }
          }
        }
      }

      Row {
        id: pinnedRow
        x: root.fixedAtStart ? 0 : drawerArea.width
        anchors.verticalCenter: parent.verticalCenter
        spacing: root.trayItemGap
        leftPadding: !root.fixedAtStart && root.pinnedItems.length > 0 && root.allItems.length > 0 ? root.trayJoinGap : 0
        rightPadding: root.fixedAtStart && root.pinnedItems.length > 0 && root.allItems.length > 0 ? root.trayJoinGap : 0
        Repeater {
          model: root.pinnedItems
          TrayItem {}
        }
      }
    }
  }

  Component {
    id: verticalTray

    Item {
      id: verticalTrayRoot

      readonly property int chevronHeight: root.hasDrawer ? expandIcon.implicitHeight : 0
      readonly property var sectionShown: root.shownSection(drawerArea.y + trayClip.y, trayClip.height, drawerArea.y + trayClip.y + drawerContent.y + section.y, section.height)

      implicitWidth: root.barSize
      implicitHeight: pinnedCol.implicitHeight + chevronHeight + root.revealExtent

      Item {
        id: drawerArea
        y: root.fixedAtStart ? pinnedCol.implicitHeight : 0
        width: root.barSize
        height: verticalTrayRoot.chevronHeight + root.revealExtent
        visible: root.hasDrawer

        HoverHandler {
          enabled: !root.freeBarMode
          onHoveredChanged: root.expanded = hovered
        }

        BarIconButton {
          id: expandIcon
          bar: root.bar
          width: implicitWidth
          height: implicitHeight
          y: root.fixedAtStart ? root.revealExtent : 0
          text: root.freeBarMode ? "" : (root.fixedAtStart ? "\uf054" : "\uf053")
          iconComponent: root.freeBarMode ? iconsTrayComponent : null
          active: root.freeBarMode && root.freeDrawerOpen
          tooltipText: root.freeBarMode ? Commons.I18n.t("tray.iconsTray") : ""
          textRotation: root.freeBarMode ? 0 : 90
          onPressed: function(button) {
            if (button === Qt.RightButton) root.managePopupOpen = !root.managePopupOpen
            else if (root.freeBarMode) root.freeDrawerOpen = !root.freeDrawerOpen
            else if (button === Qt.LeftButton) root.managePopupOpen = !root.managePopupOpen
          }
        }

        // The icons and the tray section travel out with the chevron from
        // beside the pinned icons, the section nearest them.
        Item {
          id: trayClip
          y: root.fixedAtStart ? 0 : expandIcon.height
          anchors.horizontalCenter: parent.horizontalCenter
          width: root.barSize
          height: root.revealExtent
          clip: true

          Item {
            id: drawerContent
            y: root.fixedAtStart ? root.revealExtent - root.drawerExtent : 0
            width: root.barSize
            height: root.drawerExtent

            Column {
              id: trayIcons
              y: root.fixedAtStart ? root.sectionExtent : 0
              anchors.horizontalCenter: parent.horizontalCenter
              spacing: root.trayItemGap
              layer.enabled: true

              Repeater {
                model: root.drawerItems
                TrayItem {}
              }
            }

            // Placed by hand: a Column leaves a child with no height where it
            // was, and an empty section has none.
            SectionArea {
              id: section
              y: root.fixedAtStart ? 0 : trayIcons.height
              anchors.horizontalCenter: parent.horizontalCenter
            }
          }
        }
      }

      Column {
        id: pinnedCol
        y: root.fixedAtStart ? 0 : drawerArea.height
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: root.trayItemGap
        topPadding: !root.fixedAtStart && root.pinnedItems.length > 0 && root.allItems.length > 0 ? root.trayJoinGap : 0
        bottomPadding: root.fixedAtStart && root.pinnedItems.length > 0 && root.allItems.length > 0 ? root.trayJoinGap : 0
        Repeater {
          model: root.pinnedItems
          TrayItem {}
        }
      }
    }
  }

  Component {
    id: iconsTrayComponent

    Item {
      id: trayIconCanvas
      width: 16
      height: 16
      implicitWidth: 16
      implicitHeight: 16

      readonly property color tileColor: root.freeDrawerOpen ? root.urgent : root.barForeground

      Rectangle {
        x: 0
        y: 0
        width: 6.6
        height: 6.6
        radius: 2.0
        antialiasing: true
        color: trayIconCanvas.tileColor
      }

      Rectangle {
        x: 9.4
        y: 0
        width: 6.6
        height: 6.6
        radius: 2.0
        antialiasing: true
        color: trayIconCanvas.tileColor
      }

      Rectangle {
        x: 0
        y: 9.4
        width: 6.6
        height: 6.6
        radius: 2.0
        antialiasing: true
        color: trayIconCanvas.tileColor
      }

      Rectangle {
        x: 9.4
        y: 9.4
        width: 6.6
        height: 6.6
        radius: root.freeDrawerOpen ? 2.0 : 3.3
        antialiasing: true
        color: root.freeDrawerOpen ? trayIconCanvas.tileColor : "transparent"
        border.width: root.freeDrawerOpen ? 0 : 1.7
        border.color: trayIconCanvas.tileColor
      }
    }
  }

  PanelWindow {
    id: freeDrawerPopup

    readonly property bool trayPopoutActive: !!root.bar && root.bar.traySectionPopoutOpen === true
    readonly property bool open: root.freeBarMode && (root.freeDrawerOpen || root.barDragging || trayPopoutActive)
    readonly property bool takesInput: root.freeBarMode && root.freeDrawerOpen && !trayPopoutActive && !root.trayMenuOpen && !root.managePopupOpen
    property bool focusPrimed: false
    readonly property var anchorWindow: root.QsWindow ? root.QsWindow.window : null
    readonly property var popupScreen: anchorWindow ? anchorWindow.screen : null
    readonly property int pad: Style.space(6)
    readonly property real barThickness: !root.bar ? 0
      : (typeof root.bar.barSizeFor === "function" && popupScreen ? root.bar.barSizeFor(popupScreen.name) : root.bar.barSize)
    readonly property int cardW: Math.max(Style.space(36), Math.ceil(freeDrawerRow.implicitWidth) + pad * 2 + Border.left(freeDrawerCard.borderSpec) + Border.right(freeDrawerCard.borderSpec))
    readonly property int cardH: Math.max(Style.bar.iconSlot, Math.ceil(freeDrawerRow.implicitHeight) + pad * 2 + Border.top(freeDrawerCard.borderSpec) + Border.bottom(freeDrawerCard.borderSpec))

    onTrayPopoutActiveChanged: if (trayPopoutActive) root.freeDrawerOpen = false

    Timer {
      id: freeDrawerFocusPrimeTimer
      interval: 75
      onTriggered: if (freeDrawerPopup.takesInput) freeDrawerPopup.focusPrimed = true
    }

    onTakesInputChanged: {
      freeDrawerFocusPrimeTimer.stop()
      focusPrimed = false
      if (takesInput) {
        if (backingWindowVisible) freeDrawerFocusPrimeTimer.restart()
        Qt.callLater(function() {
          if (freeDrawerPopup.takesInput) freeDrawerKeyCatcher.forceActiveFocus()
        })
      }
    }
    onBackingWindowVisibleChanged: {
      if (takesInput && backingWindowVisible) freeDrawerFocusPrimeTimer.restart()
    }

    TransformWatcher {
      id: freeDrawerWatcher
      a: freeDrawerPopup.visible && freeDrawerPopup.anchorWindow ? freeDrawerPopup.anchorWindow.contentItem : null
      b: freeDrawerPopup.visible ? root : null
    }

    readonly property point cardOrigin: {
      const _ = freeDrawerWatcher.transform
      var win = freeDrawerPopup.anchorWindow
      if (!win || !win.contentItem || !root.bar) return Qt.point(Style.gapsOut, Style.gapsOut)
      var margin = Style.gapsOut
      var pw = cardW
      var ph = cardH
      var barT = barThickness
      var areaW = freeDrawerPopup.width > 0 ? freeDrawerPopup.width : (popupScreen ? popupScreen.width : win.width)
      var areaH = freeDrawerPopup.height > 0 ? freeDrawerPopup.height : (popupScreen ? popupScreen.height : win.height)
      var x = win.contentItem.mapFromItem(root, root.width / 2 - pw / 2, 0).x
      var y = barT + margin
      if (root.bar.position === "bottom") {
        y = areaH - barT - ph - margin
      } else if (root.bar.position === "left") {
        x = barT + margin
        y = win.contentItem.mapFromItem(root, 0, root.height / 2 - ph / 2).y
      } else if (root.bar.position === "right") {
        x = areaW - barT - pw - margin
        y = win.contentItem.mapFromItem(root, 0, root.height / 2 - ph / 2).y
      }
      x = Math.max(margin, Math.min(x, areaW - pw - margin))
      y = Math.max(margin, Math.min(y, areaH - ph - margin))
      return Qt.point(Math.round(x), Math.round(y))
    }

    screen: popupScreen
    visible: open || freeDrawerCard.opacity > 0
    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.namespace: "omarchy-tray-drawer"
    WlrLayershell.layer: takesInput ? WlrLayer.Overlay : WlrLayer.Top
    WlrLayershell.keyboardFocus: takesInput
      ? (focusPrimed ? WlrKeyboardFocus.OnDemand : WlrKeyboardFocus.Exclusive)
      : WlrKeyboardFocus.None
    anchors {
      top: true
      bottom: true
      left: true
      right: true
    }
    mask: Region {
      item: freeDrawerPopup.takesInput ? null : freeDrawerCard
      width: freeDrawerPopup.width
      height: freeDrawerPopup.height
    }

    Item {
      id: freeDrawerKeyCatcher
      focus: freeDrawerPopup.takesInput
      Keys.onEscapePressed: root.freeDrawerOpen = false
    }

    MouseArea {
      id: freeDrawerDismissArea
      anchors.fill: parent
      enabled: freeDrawerPopup.takesInput && !root.barDragging
      acceptedButtons: Qt.AllButtons

      function inBarRegion(px, py) {
        var pos = root.bar ? root.bar.position : "top"
        var t = freeDrawerPopup.barThickness + Style.gapsOut
        if (pos === "bottom") return py >= freeDrawerPopup.height - t
        if (pos === "left") return px <= t
        if (pos === "right") return px >= freeDrawerPopup.width - t
        return py <= t
      }

      onPressed: function(mouse) {
        var bx = mouse.x
        var by = mouse.y
        var onBar = inBarRegion(bx, by)
        root.freeDrawerOpen = false
        if (onBar && (mouse.button === Qt.LeftButton || mouse.button === Qt.RightButton || mouse.button === Qt.MiddleButton)) {
          var win = freeDrawerPopup.anchorWindow
          if (win && win.contentItem && root.bar && root.bar.clickTargets) {
            var targets = root.bar.clickTargets
            for (var i = targets.length - 1; i >= 0; i--) {
              var target = targets[i]
              if (!target || !target.triggerPress || target.visible === false || target.opacity === 0 || !target.mapToItem) continue
              if (target === expandIcon) continue
              if (root.bar.targetBelongsToWindow && !root.bar.targetBelongsToWindow(target, win)) continue
              if (Util.itemContainsPoint(target, win.contentItem, bx, by)) {
                target.triggerPress(mouse.button)
                break
              }
            }
          }
        }
        mouse.accepted = true
      }
    }

    BorderSurface {
      id: freeDrawerCard
      x: freeDrawerPopup.cardOrigin.x
      y: freeDrawerPopup.cardOrigin.y
      width: freeDrawerPopup.cardW
      height: freeDrawerPopup.cardH
      color: Commons.Color.popups.background
      borderSpec: Border.localOrSurfaceSpec("popups", "border", Commons.Color.popups.border, Commons.Color.popups.border, Math.max(1, Style.space(2)))
      padding: freeDrawerPopup.pad
      radius: Style.cornerRadius

      property real shown: freeDrawerPopup.open ? 1 : 0
      Behavior on shown {
        id: freeDrawerShowing
        NumberAnimation {
          duration: Style.duration(freeDrawerShowing.targetValue > 0 ? 180 : 120)
          easing.type: Easing.Bezier
          easing.bezierCurve: Style.easeOut
        }
      }
      opacity: shown
      scale: 0.97 + 0.03 * shown
      transformOrigin: !root.bar || root.bar.position === "top" ? Item.Top
        : root.bar.position === "bottom" ? Item.Bottom
        : root.bar.position === "left" ? Item.Left : Item.Right

      MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.AllButtons
      }

      Row {
        id: freeDrawerRow
        x: freeDrawerCard.contentLeftInset
        y: freeDrawerCard.contentTopInset
        spacing: 0

        Item {
          id: freeDrawerSectionArea
          anchors.verticalCenter: parent.verticalCenter
          implicitWidth: childrenRect.width
          implicitHeight: childrenRect.height
        }

        Row {
          id: freeDrawerTrayIcons
          visible: root.freeBarMode && root.drawerItems.length > 0
          anchors.verticalCenter: parent.verticalCenter
          spacing: root.trayItemGap
          Repeater {
            model: root.freeBarMode ? root.drawerItems : []
            TrayItem { iconTint: root.foreground }
          }
        }

        Text {
          visible: root.freeBarMode && root.sectionCount === 0 && root.drawerItems.length === 0
          anchors.verticalCenter: parent.verticalCenter
          padding: Style.space(6)
          textFormat: Text.PlainText
          text: Commons.I18n.t("tray.empty")
          color: Qt.darker(root.foreground, 1.5)
          font.family: root.fontFamily
          font.pixelSize: Style.font.bodySmall
          font.italic: true
        }
      }
    }
  }

  PopupCard {
    id: managePopup
    anchorItem: root
    owner: root
    bar: root.bar
    open: root.managePopupOpen
    onVisibleChanged: if (!visible) manageFlick.contentY = 0
    contentWidth: managePopup.fittedContentWidth(Style.space(300))
    contentHeight: managePopup.fittedContentHeight(
      manageHeader.implicitHeight + (root.allItems.length > 0 ? manageColumn.spacing + manageListColumn.implicitHeight : 0),
      Style.space(420)
    )

    Column {
      id: manageColumn
      anchors.fill: parent
      spacing: Style.space(8)

      Column {
        id: manageHeader
        width: parent.width
        spacing: Style.space(8)

        Text {
          text: Commons.I18n.t("tray.title")
          textFormat: Text.PlainText
          color: root.foreground
          font.family: root.fontFamily
          font.pixelSize: Style.font.body
          font.bold: true
        }

        Text {
          text: Commons.I18n.t("tray.help")
          textFormat: Text.PlainText
          color: Qt.darker(root.foreground, 1.4)
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
          wrapMode: Text.WordWrap
          width: parent.width
        }

        Text {
          visible: root.allItems.length === 0
          text: Commons.I18n.t("tray.empty")
          textFormat: Text.PlainText
          color: Qt.darker(root.foreground, 1.5)
          font.family: root.fontFamily
          font.pixelSize: Style.font.bodySmall
          font.italic: true
        }
      }

      Flickable {
        id: manageFlick
        visible: root.allItems.length > 0
        width: manageColumn.width
        height: Math.max(0, manageColumn.height - manageHeader.height - manageColumn.spacing)
        contentWidth: width
        contentHeight: manageListColumn.implicitHeight
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        flickableDirection: Flickable.VerticalFlick
        interactive: contentHeight > height

        ScrollBar.vertical: ScrollBar {
          id: manageScrollBar
          policy: ScrollBar.AsNeeded
        }

        WheelScroll {
          flickable: manageFlick
          stepHeight: 28 + manageListColumn.spacing
        }

        Column {
          id: manageListColumn
          width: manageFlick.width - (manageFlick.interactive ? manageScrollBar.width + Style.space(4) : 0)
          spacing: Style.space(8)

          Repeater {
            model: root.allItems
            delegate: Item {
              id: rowRoot
              required property var modelData
              required property int index
              width: manageListColumn.width
              implicitHeight: 28

              readonly property string itemId: String(modelData.id || "")
              readonly property string displayName: {
                var t = String(modelData.title || "").trim()
                if (t) return t
                var tt = String(modelData.tooltipTitle || "").trim()
                if (tt) return tt
                var id = String(modelData.id || "")
                var slash = id.lastIndexOf("/")
                return slash !== -1 ? id.substring(slash + 1) : (id || Commons.I18n.t("tray.unknown"))
              }
              readonly property bool isPinned: root.classifyItem(modelData) === "pinned"
              readonly property bool isHidden: root.hiddenIds.indexOf(itemId) !== -1

              TrayIcon {
                id: rowIcon
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                width: 16
                height: 16
                icon: rowRoot.modelData.icon
              }

              Text {
                textFormat: Text.PlainText
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: rowIcon.right
                anchors.leftMargin: Style.space(10)
                anchors.right: rowHideBtn.left
                anchors.rightMargin: Style.space(8)
                text: rowRoot.displayName
                color: root.foreground
                font.family: root.fontFamily
                font.pixelSize: Style.font.bodySmall
                elide: Text.ElideRight
              }

              Button {
                id: rowPinBtn
                anchors.verticalCenter: parent.verticalCenter
                anchors.right: parent.right
                iconText: "\uf08d"
                text: rowRoot.isPinned ? Commons.I18n.t("tray.unpin") : Commons.I18n.t("tray.pin")
                foreground: root.foreground
                horizontalPadding: 8
                verticalPadding: 3
                iconSize: Style.font.bodySmall
                fontSize: Style.font.bodySmall
                onClicked: root.togglePin(rowRoot.itemId)
              }

              Button {
                id: rowHideBtn
                anchors.verticalCenter: parent.verticalCenter
                anchors.right: rowPinBtn.left
                anchors.rightMargin: Style.space(6)
                iconText: "\uf06e"
                text: rowRoot.isHidden ? Commons.I18n.t("tray.show") : Commons.I18n.t("tray.hide")
                foreground: root.foreground
                horizontalPadding: 8
                verticalPadding: 3
                iconSize: Style.font.bodySmall
                fontSize: Style.font.bodySmall
                onClicked: root.toggleHide(rowRoot.itemId)
              }
            }
          }
        }
      }
    }
  }

  QsMenuOpener {
    id: trayMenuOpener
    menu: root.activeTrayItem ? root.activeTrayItem.menu : null
  }

  PopupCard {
    id: trayMenuPopup
    anchorItem: root.activeTrayAnchor || root
    owner: root
    bar: root.bar
    open: root.trayMenuOpen
    // The card fades out over 140ms (visible stays true for that whole time --
    // see PopupCard's own visible: open || card.opacity > 0), so resetting on
    // "open" would swap a live submenu for the root menu mid-fade: a visible
    // flash, and a resize/reposition if the two have different geometry. Wait
    // for the fade to actually finish. Switching to a different tray item
    // still resets immediately, from openTrayMenu() itself.
    onVisibleChanged: if (!visible) root.resetTrayMenu()
    padding: Style.space(8)
    borderColor: Qt.rgba(root.foreground.r, root.foreground.g, root.foreground.b, 0.45)
    contentWidth: trayMenuPopup.fittedContentWidth(Style.space(232))
    contentHeight: trayMenuPopup.fittedContentHeight(menuHeaderHeight + trayMenuColumn.implicitHeight, Style.space(420))

    // Column skips invisible children but keeps reporting their height, so
    // read the header's extent through its own visibility.
    readonly property int menuHeaderHeight: menuHeader.visible ? menuHeader.implicitHeight : 0

    Column {
      id: trayMenuLayout
      anchors.fill: parent
      spacing: 0

      // Header for a drilled-into submenu: names where we are and walks back
      // out. Pinned above the Flickable rather than scrolling with the rows,
      // so the way back stays reachable in a submenu taller than the card.
      // Only present below the root level, so the root menu is unchanged.
      Column {
        id: menuHeader
        visible: root.submenuDepth > 0
        width: trayMenuLayout.width
        spacing: 0

        Item {
          id: menuBackRow
          width: menuHeader.width
          implicitHeight: Style.space(30)

          Rectangle {
            anchors.fill: parent
            radius: Math.max(2, Style.cornerRadius)
            color: backMouse.containsMouse ? Style.hoverFillFor(root.foreground, root.foreground) : "transparent"
          }

          Text {
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            width: Style.space(22)
            horizontalAlignment: Text.AlignHCenter
            textFormat: Text.PlainText
            // Back points against the reading direction.
            text: Commons.I18n.rightToLeft ? "\u203a" : "\u2039"
            color: root.foreground
            font.family: root.fontFamily
            font.pixelSize: Style.font.bodySmall
          }

          Text {
            textFormat: Text.PlainText
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            anchors.leftMargin: Style.space(28)
            anchors.right: parent.right
            anchors.rightMargin: Style.space(10)
            text: root.currentTitle
            color: root.foreground
            font.family: root.fontFamily
            font.pixelSize: Style.font.bodySmall
            elide: Text.ElideRight
          }

          MouseArea {
            id: backMouse
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: {
              if (root.menuLevelSettling) return
              // Reset before the model swap so the parent level shows from
              // the top (same ordering as the row delegate below).
              trayMenuFlick.contentY = 0
              root.leaveSubmenu()
            }
          }
        }

        Item {
          width: menuHeader.width
          implicitHeight: Style.space(11)

          Rectangle {
            anchors.left: parent.left
            anchors.leftMargin: Style.space(10)
            anchors.right: parent.right
            anchors.rightMargin: Style.space(10)
            anchors.verticalCenter: parent.verticalCenter
            height: 1
            color: Commons.Color.popups.border
            opacity: 0.45
          }
        }
      }

      Flickable {
        id: trayMenuFlick
        width: trayMenuLayout.width
        height: trayMenuLayout.height - trayMenuPopup.menuHeaderHeight
        contentWidth: width
        contentHeight: trayMenuColumn.implicitHeight
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        flickableDirection: Flickable.VerticalFlick
        interactive: contentHeight > height

        ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

        WheelScroll {
          flickable: trayMenuFlick
          stepHeight: Style.space(30)
        }

        Column {
          id: trayMenuColumn
          width: trayMenuFlick.width
          spacing: 0

          Repeater {
            model: root.currentChildren

            delegate: Item {
              id: menuRow
              required property var modelData
              required property int index

              readonly property string rowText: String(modelData.text || "")
              readonly property string activeTitle: root.activeTrayItem ? String(root.activeTrayItem.title || root.activeTrayItem.id || "") : ""
              // Both only ever describe the root menu; inside a submenu the first
              // rows are real entries and must not be swallowed.
              readonly property bool atRoot: root.submenuDepth === 0
              readonly property bool rootTitleEntry: atRoot && index === 0 && modelData.hasChildren && rowText.toLowerCase() === activeTitle.toLowerCase()
              readonly property bool leadingSeparator: atRoot && modelData.isSeparator && index <= 1
              readonly property bool hiddenRow: rootTitleEntry || leadingSeparator

              visible: !hiddenRow
              width: trayMenuColumn.width
              implicitHeight: hiddenRow ? 0 : (modelData.isSeparator ? Style.space(11) : Style.space(30))
              opacity: modelData.enabled ? 1.0 : 0.45

              Rectangle {
                visible: menuRow.modelData.isSeparator
                anchors.left: parent.left
                anchors.leftMargin: Style.space(10)
                anchors.right: parent.right
                anchors.rightMargin: Style.space(10)
                anchors.verticalCenter: parent.verticalCenter
                height: 1
                color: Commons.Color.popups.border
                opacity: 0.45
              }

              Rectangle {
                visible: !menuRow.modelData.isSeparator
                anchors.fill: parent
                radius: Math.max(2, Style.cornerRadius)
                color: rowMouse.containsMouse && menuRow.modelData.enabled ? Style.hoverFillFor(root.foreground, root.foreground) : "transparent"
              }

              Text {
                textFormat: Text.PlainText
                visible: !menuRow.modelData.isSeparator && menuRow.modelData.buttonType !== QsMenuButtonType.None
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                width: Style.space(22)
                horizontalAlignment: Text.AlignHCenter
                text: menuRow.modelData.checkState === Qt.Checked ? "\uf00c" : ""
                color: root.foreground
                font.family: root.fontFamily
                font.pixelSize: Style.font.bodySmall
              }

              Image {
                id: menuIcon
                visible: !menuRow.modelData.isSeparator && String(menuRow.modelData.icon || "") !== ""
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                anchors.leftMargin: Style.space(24)
                width: Style.space(16)
                height: Style.space(16)
                fillMode: Image.PreserveAspectFit
                // Decode at physical pixels: IconImage uses the logical size,
                // which leaves PNG icons upscaled and blurry on HiDPI displays.
                sourceSize.width: width * Screen.devicePixelRatio
                sourceSize.height: height * Screen.devicePixelRatio
                source: menuRow.modelData.icon
              }

              Text {
                textFormat: Text.PlainText
                visible: !menuRow.modelData.isSeparator
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                anchors.leftMargin: menuIcon.visible ? Style.space(46) : Style.space(28)
                anchors.right: submenuGlyph.left
                anchors.rightMargin: Style.space(8)
                text: menuRow.rowText
                color: root.foreground
                font.family: root.fontFamily
                font.pixelSize: Style.font.bodySmall
                elide: Text.ElideRight
              }

              Text {
                id: submenuGlyph
                visible: !menuRow.modelData.isSeparator && menuRow.modelData.hasChildren
                anchors.verticalCenter: parent.verticalCenter
                anchors.right: parent.right
                anchors.rightMargin: Style.space(10)
                textFormat: Text.PlainText
                text: Commons.I18n.rightToLeft ? "\u2039" : "\u203a"
                color: root.foreground
                font.family: root.fontFamily
                font.pixelSize: Style.font.bodySmall
              }

              MouseArea {
                id: rowMouse
                anchors.fill: parent
                hoverEnabled: true
                enabled: !menuRow.modelData.isSeparator && menuRow.modelData.enabled
                cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
                onClicked: {
                  if (root.menuLevelSettling) return
                  if (menuRow.modelData.hasChildren) {
                    // Reset scroll BEFORE swapping the model: the swap destroys
                    // this delegate synchronously and ids stop resolving after.
                    trayMenuFlick.contentY = 0
                    root.enterSubmenu(menuRow.modelData, menuRow.rowText)
                  } else {
                    menuRow.modelData.triggered()
                    root.close()
                  }
                }
              }
            }
          }
        }
      }
    }
  }

  // Renders a tray icon, recoloring symbolic icons to the bar foreground so
  // they stay visible on any theme (a raw symbolic icon keeps its baked-in
  // fill and disappears against a matching background).
  component TrayIcon: Item {
    id: trayIconRoot
    required property var icon
    property color tintColor: root.foreground
    readonly property bool symbolic: root.iconIsSymbolic(icon)

    Image {
      id: trayIconImage
      anchors.fill: parent
      fillMode: Image.PreserveAspectFit
      // Decode at physical pixels: IconImage uses the logical size,
      // which leaves PNG icons upscaled and blurry on HiDPI displays.
      sourceSize.width: Math.round(Math.min(width, height) * Screen.devicePixelRatio)
      sourceSize.height: Math.round(Math.min(width, height) * Screen.devicePixelRatio)
      source: root.trayIconSource(trayIconRoot.icon)
      // Kept as a hidden layer so the effect can sample it as a texture.
      visible: !trayIconRoot.symbolic
      layer.enabled: trayIconRoot.symbolic
    }

    // Paint the foreground through the icon's alpha. MultiEffect's colorization
    // keeps the source's lightness, so a dark fill stayed dark on a dark bar.
    Rectangle {
      anchors.fill: trayIconImage
      color: trayIconRoot.tintColor
      visible: trayIconRoot.symbolic
      layer.enabled: trayIconRoot.symbolic
      layer.effect: MultiEffect {
        maskEnabled: true
        maskSource: trayIconImage
        maskThresholdMin: 0.5
        maskSpreadAtMin: 1.0
      }
    }
  }

  component SectionArea: Item {
    id: sectionArea
    implicitWidth: childrenRect.width
    implicitHeight: childrenRect.height

    Component.onCompleted: root.inlineSectionHost = sectionArea
    Component.onDestruction: if (root && root.inlineSectionHost === sectionArea) root.inlineSectionHost = null
  }

  component TrayItem: Item {
    id: trayItemRoot

    required property var modelData
    property color iconTint: root.barForeground

    visible: modelData.status !== Status.Passive
    implicitWidth: visible ? root.trayItemExtent : 0
    implicitHeight: visible ? root.trayItemExtent : 0

    function displayMenu(mouse) {
      root.openTrayMenu(trayItemRoot.modelData, trayItemRoot, mouse)
    }

    TrayIcon {
      x: Math.round((parent.width - width) / 2)
      y: Math.round((parent.height - height) / 2)
      width: Style.bar.iconSize
      height: Style.bar.iconSize
      opacity: mouseArea.draggingOut ? 0.35 : 1.0
      tintColor: trayItemRoot.iconTint
      icon: trayItemRoot.modelData.icon
    }

    MouseArea {
      id: mouseArea
      property real pressedX: 0
      property real pressedY: 0
      property bool draggingOut: false
      property bool suppressClick: false

      anchors.fill: parent
      acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
      hoverEnabled: true
      cursorShape: draggingOut ? Qt.ClosedHandCursor : Qt.PointingHandCursor
      onEntered: if (root.bar) root.bar.showTooltip(trayItemRoot, root.trayTooltip(modelData))
      onExited: if (root.bar) root.bar.hideTooltip(trayItemRoot)
      onPressed: function(mouse) {
        draggingOut = false
        suppressClick = false
        pressedX = mouse.x
        pressedY = mouse.y
        if (mouse.button === Qt.RightButton) {
          trayItemRoot.displayMenu(mouse)
          mouse.accepted = true
        }
      }
      onPositionChanged: function(mouse) {
        if (!root.freeBarMode || !(mouse.buttons & Qt.LeftButton)) return
        if (!draggingOut && Math.abs(mouse.x - pressedX) + Math.abs(mouse.y - pressedY) >= Style.space(4)) {
          draggingOut = true
          if (root.bar) root.bar.hideTooltip(trayItemRoot)
        }
      }
      onReleased: function(mouse) {
        if (!draggingOut) return
        draggingOut = false
        suppressClick = true
        var scenePt = trayItemRoot.mapToItem(null, mouse.x, mouse.y)
        if (scenePt.x < root.freeDrawerSceneX || scenePt.x > root.freeDrawerSceneX + root.freeDrawerWidth
            || scenePt.y < root.freeDrawerSceneY || scenePt.y > root.freeDrawerSceneY + root.freeDrawerHeight) {
          var win = freeDrawerPopup.anchorWindow
          var span = win ? (root.vertical ? win.height : win.width) : 1800
          var barCoord = root.vertical ? scenePt.y : scenePt.x
          var ratio = Math.max(0, Math.min(1, (barCoord - Style.space(8)) / Math.max(1, span - Style.space(16) - Style.bar.iconSlot)))
          if (root.bar && typeof root.bar.moveTrayItemToBar === "function")
            root.bar.moveTrayItemToBar(trayItemRoot.modelData.id, ratio)
        } else if (root.bar && typeof root.bar.reorderTrayDrawerItem === "function") {
          var rowPt = trayItemRoot.mapToItem(freeDrawerTrayIcons, mouse.x, mouse.y)
          var bestTarget = null
          var bestDist = 1e9
          var bestAfter = false
          var kids = freeDrawerTrayIcons.children
          for (var i = 0; i < kids.length; i++) {
            var child = kids[i]
            if (!child || !child.visible || !child.modelData || child === trayItemRoot) continue
            var cx = child.x + child.width / 2
            var dist = Math.abs(rowPt.x - cx)
            if (dist < bestDist) {
              bestDist = dist
              bestTarget = child.modelData.id
              bestAfter = rowPt.x >= cx
            }
          }
          if (bestTarget) root.bar.reorderTrayDrawerItem(trayItemRoot.modelData.id, bestTarget, bestAfter)
        }
        mouse.accepted = true
      }
      onCanceled: {
        draggingOut = false
        suppressClick = false
      }
      onClicked: function(mouse) {
        if (suppressClick) {
          suppressClick = false
          mouse.accepted = true
          return
        }
        if (mouse.button === Qt.RightButton) {
          mouse.accepted = true
        } else if (mouse.button === Qt.MiddleButton) {
          trayItemRoot.modelData.secondaryActivate()
        } else if (trayItemRoot.modelData.onlyMenu) {
          trayItemRoot.displayMenu(mouse)
        } else {
          trayItemRoot.modelData.activate()
        }
      }
      // A double-click's second click lands here, not in onClicked.
      onDoubleClicked: function(mouse) {
        if (mouse.button === Qt.LeftButton && TrayModel.activatesOnDoubleClick(trayItemRoot.modelData))
          trayItemRoot.modelData.activate()
      }
      onWheel: function(wheel) {
        trayItemRoot.modelData.scroll(wheel.angleDelta.y, false)
      }
    }

    readonly property bool tooltipHovered: visible && opacity > 0 && mouseArea.containsMouse
  }
}
