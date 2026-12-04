import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "DesktopGrid.js" as Grid

PanelWindow {
  id: win

  required property var desktop
  readonly property string output: screen ? screen.name : ""
  readonly property int iconSize: Style.space(desktop.config.iconSize || 40)
  readonly property int gap: Style.space(desktop.config.spacing ?? 8)
  readonly property int margin: Style.spacing.sm
  readonly property int tileW: Math.max(iconSize + Style.space(12), Math.ceil(fontMetrics.averageCharacterWidth * 13))
  readonly property int tileH: Math.ceil(iconSize + Style.space(8) + fontMetrics.height * 2)
  readonly property int columns: Math.max(1, Math.floor((width - 2 * margin + gap) / (tileW + gap)))
  readonly property int fullRows: Math.max(1, Math.floor((height - 2 * margin + gap) / (tileH + gap)))
  readonly property bool needsPager: desktop.items.length > columns * fullRows
  readonly property int pagedRows: Math.max(1, Math.floor((height - 2 * margin - pager.height) / (tileH + gap)))
  readonly property int rows: needsPager ? pagedRows : fullRows
  readonly property var slots: Grid.slots(desktop.items, desktop.directoryPositions, output, columns, rows)
  readonly property int pages: Math.max(1, Math.ceil(slots.length / (columns * rows)))

  readonly property var pageItems: {
    const visibleItems = []
    for (let i = 0; i < slots.length; i++) {
      if (slotPage(slots[i]) === page) visibleItems.push({ entry: desktop.items[i], index: i, cell: cellOnPage(slots[i]) })
    }
    return visibleItems
  }

  property int page: 0
  property string selected: ""
  property string hoveredName: ""
  property bool pointerDown: false
  property string editing: ""
  property string menuFor: ""
  property var pendingDrop: null
  property string dropFolder: ""
  property int menuIndex: -1
  property string errorText: ""

  anchors { top: true; bottom: true; left: true; right: true }
  color: "transparent"
  exclusionMode: ExclusionMode.Normal
  exclusiveZone: 0
  WlrLayershell.namespace: "omarchy-desktop-icons"
  WlrLayershell.layer: WlrLayer.Bottom
  WlrLayershell.keyboardFocus: selected || pendingDrop ? WlrKeyboardFocus.OnDemand : WlrKeyboardFocus.None

  // Keep the background's mouse gestures and input to other surfaces. Only
  // mapped tiles, the active menu and the overflow buttons accept input here.
  mask: Region {
    id: inputMask
    Region { item: win.desktop.draggingIcon ? keys : null }
    Region { item: menu.visible ? menu : null }
    Region { item: pager.visible ? pager : null }
    Region { item: feedback.visible ? feedback : null }
  }

  FontMetrics { id: fontMetrics; font.family: Style.font.family; font.pixelSize: Style.font.body }

  function cellOnPage(slot) { return slot % (rows * columns) }
  function slotPage(slot) { return Math.floor(slot / (rows * columns)) }
  function choose(name) {
    selected = name
    menuFor = ""
    pendingDrop = null
    if (editing !== name) editing = ""
    errorText = ""
    if (name) keys.forceActiveFocus()
  }
  function changePage(next) {
    page = Math.max(0, Math.min(pages - 1, next))
    choose("")
  }
  onPagesChanged: if (page >= pages) changePage(pages - 1)

  function open(name) {
    menuFor = ""
    editing = ""
    const entry = desktop.items.find(item => item.name === name)
    if (entry && entry.kind === "launcher" && !entry.trusted) {
      errorText = Commons.I18n.t("desktopIcons.untrusted")
      return
    }
    selected = ""
    desktop.run(output, "open", name)
  }
  function showMenu(name, x, y, keyboard) {
    choose(name)
    positionMenu(x, y)
    menuIndex = keyboard ? 0 : -1
    menuFor = name
  }
  function positionMenu(x, y) {
    menu.x = Math.max(0, Math.min(width - menu.width, x))
    menu.y = Math.max(0, Math.min(height - menu.height, y))
  }

  function finishTransfer(operation) {
    const request = pendingDrop
    pendingDrop = null
    if (operation) desktop.transfer(output, request, operation)
  }

  function targetAt(x, y) {
    for (let i = 0; i < tiles.count; i++) {
      const tile = tiles.itemAt(i)
      if (tile && x >= tile.x && x < tile.x + tile.width && y >= tile.y && y < tile.y + tile.height)
        return tile.entry.kind === "folder" ? tile.name : ""
    }
    return ""
  }

  // This item outlives the source delegate. A file manager can move the file
  // (and thereby remove its tile) before the native drag loop returns.
  Item {
    id: outgoing
    property var preview: null
    Drag.dragType: Drag.Automatic
    Drag.supportedActions: Qt.CopyAction | Qt.MoveAction
    Drag.proposedAction: Qt.MoveAction
    Drag.imageSource: preview ? preview.url : ""
    Drag.onDragFinished: {
      // On Wayland the receiving surface can get its drop after dragFinished.
      // Keep the source name and hotspot until that drop or the next drag.
      win.desktop.draggingIcon = false
      win.pointerDown = false
      preview = null
    }
  }

  function startFileDrag(tile, hotspot) {
    const uri = Util.fileUrl(desktop.directory + "/" + tile.name)
    // Identify this native drag from its offered formats without reading from
    // our own Wayland data pipe while the receiving surface handles the drop.
    const format = "application/x-omarchy-desktop-icon-" + Date.now().toString(36) + "-" + Math.random().toString(36).slice(2)
    desktop.dragItem = { name: tile.name, directory: desktop.directory, hotspot, format }
    desktop.draggingIcon = true
    outgoing.Drag.hotSpot = hotspot
    outgoing.Drag.mimeData = {"text/uri-list": uri + "\r\n", [format]: "1"}
    outgoing.Drag.active = true
  }

  DropArea {
    id: surfaceDrop
    anchors.fill: parent
    keys: ["text/uri-list"]
    onEntered: drag => {
      if (win.desktop.acceptDesktopDrop(drag) && !win.desktop.draggingIcon)
        win.dropFolder = win.targetAt(drag.x, drag.y)
    }
    onPositionChanged: drag => {
      if (win.desktop.acceptDesktopDrop(drag) && !win.desktop.draggingIcon)
        win.dropFolder = win.targetAt(drag.x, drag.y)
    }
    onExited: win.dropFolder = ""
    onDropped: drop => {
      const target = win.targetAt(drop.x, drop.y)
      win.dropFolder = ""
      win.desktop.desktopDrop(win.output, target, surfaceDrop.mapToGlobal(drop.x, drop.y), drop)
    }
  }
  function rename(name) {
    if (!name) return
    choose(name)
    editing = name
  }
  function drop(index, x, y) {
    const col = Math.max(0, Math.min(columns - 1, Math.round((x - margin) / (tileW + gap))))
    const row = Math.max(0, Math.min(rows - 1, Math.round((y - margin) / (tileH + gap))))
    const slot = page * columns * rows + col * rows + row
    if (slot === slots[index]) return
    const other = slots.indexOf(slot)
    // Keep every other file in its current cell when the drop leaves a gap.
    desktop.move(output, desktop.items.map((item, i) => {
      const next = i === index ? slot : (i === other ? slots[index] : slots[i])
      return Grid.position(item.name, output, next, columns, rows)
    }))
  }

  Connections {
    target: win.desktop
    function onInternalDrop(screenName, name, position, hotspot) {
      if (win.output !== screenName) return
      const index = win.desktop.items.findIndex(item => item.name === name)
      const point = keys.mapFromGlobal(position.x, position.y)
      if (index >= 0) win.drop(index, point.x - hotspot.x, point.y - hotspot.y)
    }
    function onChooseTransfer(screenName, request, position) {
      if (win.output !== screenName) return
      win.choose("")
      const point = keys.mapFromGlobal(position.x, position.y)
      if (!request.target) {
        request.grid = {
          columns: win.columns, fullRows: win.fullRows, pagedRows: win.pagedRows, page: win.page,
          stepX: win.tileW + win.gap, stepY: win.tileH + win.gap,
          x: point.x - win.margin - win.tileW / 2, y: point.y - win.margin - win.tileH / 2,
          before: win.desktop.items.map((item, i) => Grid.position(item.name, win.output, win.slots[i], win.columns, win.rows))
        }
      }
      win.pendingDrop = request
      win.menuIndex = 0
      win.positionMenu(point.x, point.y)
      keys.forceActiveFocus()
    }
    function onDirectoryChanged() { win.page = 0; win.choose("") }
    function onRenamed(oldName, newName) {
      if (win.selected === oldName) win.selected = newName
      if (win.editing === oldName) win.editing = ""
    }
    function onFailed(outputName, message) {
      if (outputName === win.output) win.errorText = message
    }
    function onItemsChanged() {
      if (!win.desktop.items.some(item => item.name === win.selected)) {
        win.selected = ""
        win.menuFor = ""
        win.editing = ""
      }
    }
  }

  FocusScope {
    id: keys
    anchors.fill: parent
    focus: true
    Keys.onPressed: event => {
      if (win.editing || (event.modifiers & (Qt.ControlModifier | Qt.AltModifier | Qt.MetaModifier))) return
      const index = win.desktop.items.findIndex(item => item.name === win.selected)
      if (win.menuFor || win.pendingDrop) {
        if (event.key === Qt.Key_Escape) win.choose("")
        else if (event.key === Qt.Key_Up || event.key === Qt.Key_Down)
          win.menuIndex = (win.menuIndex + (event.key === Qt.Key_Down ? 1 : 2) + 3) % 3
        else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter)
          (win.pendingDrop ? [copyRow, moveRow, cancelRow] : [openRow, renameRow, revealRow])[Math.max(0, win.menuIndex)].triggered()
        else return
      } else if (index >= 0 && (event.key === Qt.Key_Menu ||
                 (event.key === Qt.Key_F10 && event.modifiers & Qt.ShiftModifier))) {
        const tile = tiles.itemAt(win.pageItems.findIndex(row => row.index === index))
        if (!tile) return
        win.showMenu(win.selected, tile.x + tile.width / 2, tile.y + tile.height / 2, true)
      } else if (event.key === Qt.Key_Escape) win.choose("")
      else if (event.key === Qt.Key_PageDown) win.changePage(win.page + 1)
      else if (event.key === Qt.Key_PageUp) win.changePage(win.page - 1)
      else if (index >= 0 && (event.key === Qt.Key_Return || event.key === Qt.Key_Enter)) win.open(win.selected)
      else if (index >= 0 && event.key === Qt.Key_F2) win.rename(win.selected)
      else {
        const offsets = { [Qt.Key_Up]: -1, [Qt.Key_Down]: 1, [Qt.Key_Left]: -win.rows, [Qt.Key_Right]: win.rows }
        const offset = offsets[event.key]
        if (offset === undefined) return
        const occupied = win.slots.slice().sort((a, b) => a - b)
        const target = index < 0 ? occupied[0] : win.slots[index] + offset
        const slot = offset > 0 ? occupied.find(s => s >= target) : occupied.reverse().find(s => s <= target)
        if (slot !== undefined) {
          win.page = win.slotPage(slot)
          win.choose(win.desktop.items[win.slots.indexOf(slot)].name)
        }
      }
      event.accepted = true
    }

    Repeater {
      id: tiles
      model: win.pageItems
      onItemAdded: (index, item) => inputMask.regions.push(item.hitRegion)
      onItemRemoved: Qt.callLater(win.updateInput)
      delegate: Item {
        id: tile
        required property var modelData
        readonly property var entry: modelData.entry
        readonly property string name: entry.name
        readonly property int cell: modelData.cell
        readonly property bool editing: win.editing === name
        readonly property Region hitRegion: Region { item: tile.visible ? tile : null }
        property point pressedAt: Qt.point(0, 0)
        property bool dragging: false
        width: win.tileW
        height: win.tileH
        x: win.margin + Math.floor(cell / win.rows) * (width + win.gap)
        y: win.margin + (cell % win.rows) * (height + win.gap)
        z: dragging || editing ? 2 : 0
        Accessible.role: Accessible.Button
        Accessible.name: entry.label
        Accessible.onPressAction: win.open(name)

        Rectangle {
          anchors.fill: parent
          radius: Style.cornerRadius
          visible: mouse.containsMouse || win.selected === tile.name || win.dropFolder === tile.name
          color: win.selected === tile.name ? Util.alpha(Commons.Color.background, 0.75) : Util.alpha(Commons.Color.background, 0.45)
          border.width: win.selected === tile.name || win.dropFolder === tile.name ? 1 : 0
          border.color: Commons.Color.accent
        }
        Image {
          anchors.top: parent.top
          anchors.topMargin: Style.space(2)
          anchors.horizontalCenter: parent.horizontalCenter
          width: win.iconSize
          height: width
          sourceSize: Qt.size(width * win.screen.devicePixelRatio, height * win.screen.devicePixelRatio)
          fillMode: Image.PreserveAspectFit
          asynchronous: true
          source: win.desktop.shell && win.desktop.shell.appLibrary
            ? win.desktop.shell.appLibrary.iconSource(tile.entry.icon)
            : Quickshell.iconPath(tile.entry.icon)
        }
        Text {
          id: label
          visible: !tile.editing
          anchors { left: parent.left; right: parent.right; bottom: parent.bottom; margins: Style.space(2) }
          height: Math.ceil(fontMetrics.height * 2)
          text: tile.entry.label
          textFormat: Text.PlainText
          font: fontMetrics.font
          horizontalAlignment: Text.AlignHCenter
          wrapMode: Text.Wrap
          elide: Text.ElideRight
          maximumLineCount: 2
          color: Commons.Color.foreground
          style: Text.Outline
          styleColor: Commons.Color.background
        }
        MouseArea {
          id: mouse
          anchors.fill: parent
          enabled: !tile.editing
          acceptedButtons: Qt.LeftButton | Qt.RightButton
          hoverEnabled: true
          onEntered: win.hoveredName = tile.name
          onExited: if (win.hoveredName === tile.name) win.hoveredName = ""
          cursorShape: tile.dragging ? Qt.ClosedHandCursor : Qt.ArrowCursor
          onPressed: event => {
            win.pointerDown = true
            win.choose(tile.name)
            tile.pressedAt = Qt.point(event.x, event.y)
            if (event.button === Qt.RightButton) {
              win.showMenu(tile.name, tile.x + event.x, tile.y + event.y, false)
            } else {
              outgoing.preview = null
              tile.grabToImage(result => { if (mouse.pressed) outgoing.preview = result })
            }
          }
          onPositionChanged: event => {
            if (!(pressedButtons & Qt.LeftButton) || tile.dragging) return
            const dx = event.x - tile.pressedAt.x, dy = event.y - tile.pressedAt.y
            if (Math.abs(dx) + Math.abs(dy) < Qt.styleHints.startDragDistance) return
            tile.dragging = true
            win.startFileDrag(tile, tile.pressedAt)
          }
          onReleased: { win.pointerDown = false; tile.dragging = false }
          onCanceled: { win.pointerDown = false; tile.dragging = false }
          onDoubleClicked: event => { if (event.button === Qt.LeftButton) win.open(tile.name) }
        }
        PanelToolTip {
          visible: mouse.containsMouse && label.truncated && !tile.dragging && !tile.editing && !win.menuFor
          text: tile.entry.label
        }
        TextField {
          id: nameField
          visible: tile.editing
          width: parent.width
          anchors.bottom: parent.bottom
          font.pixelSize: Style.font.body
          verticalPadding: Style.space(3)
          onVisibleChanged: if (visible) {
            text = tile.entry.kind === "launcher" ? tile.name.replace(/\.desktop$/i, "") : tile.name
            forceActiveFocus()
            selectAll()
          }
          onAccepted: {
            if (text.length) win.desktop.run(win.output, "rename", tile.name, text)
          }
          Keys.onEscapePressed: { win.editing = ""; keys.forceActiveFocus() }
        }
      }
    }
  }

  function updateInput() { inputMask.changed() }

  BorderSurface {
    id: menu
    visible: win.menuFor !== "" || win.pendingDrop !== null
    width: Math.max(Style.space(150), openRow.contentWidth, renameRow.contentWidth, revealRow.contentWidth, copyRow.contentWidth, moveRow.contentWidth, cancelRow.contentWidth) + contentLeftInset + contentRightInset
    height: menuRows.height + contentTopInset + contentBottomInset
    padding: Style.spacing.xs
    color: Commons.Color.popups.background
    radius: Style.cornerRadius
    borderSpec: Border.surfaceSpec("popups", "border", Commons.Color.popups.border, Style.normalBorderWidth)
    Column {
      id: menuRows
      x: menu.contentLeftInset
      y: menu.contentTopInset
      width: menu.width - menu.contentLeftInset - menu.contentRightInset
      PopupMenuRow { id: openRow; visible: !win.pendingDrop; highlighted: win.menuIndex === 0; text: Commons.I18n.t("common.open"); onTriggered: win.open(win.menuFor) }
      PopupMenuRow { id: renameRow; visible: !win.pendingDrop; highlighted: win.menuIndex === 1; text: Commons.I18n.t("desktopIcons.rename"); onTriggered: win.rename(win.menuFor) }
      PopupMenuRow {
        id: revealRow
        visible: !win.pendingDrop
        highlighted: win.menuIndex === 2
        text: Commons.I18n.t("desktopIcons.reveal")
        onTriggered: { win.desktop.run(win.output, "reveal", win.menuFor); win.choose("") }
      }
      PopupMenuRow { id: copyRow; visible: !!win.pendingDrop; highlighted: win.menuIndex === 0; text: Commons.I18n.t("desktopIcons.copyHere"); onTriggered: win.finishTransfer("copy") }
      PopupMenuRow { id: moveRow; visible: !!win.pendingDrop; highlighted: win.menuIndex === 1; text: Commons.I18n.t("desktopIcons.moveHere"); onTriggered: win.finishTransfer("move") }
      PopupMenuRow { id: cancelRow; visible: !!win.pendingDrop; highlighted: win.menuIndex === 2; text: Commons.I18n.t("common.cancel"); onTriggered: win.finishTransfer("") }
    }
  }

  HyprlandFocusGrab {
    // Give the wallpaper and applications their first click when the pointer leaves a tile.
    active: !!win.pendingDrop || (!win.desktop.draggingIcon && win.selected !== "" && (win.pointerDown || win.hoveredName === win.selected || win.editing !== "" || win.menuFor !== ""))
    windows: [win]
    onCleared: {
      win.pendingDrop = null
      win.selected = ""
      win.menuFor = ""
      win.editing = ""
    }
  }

  Rectangle {
    id: feedback
    visible: !!win.errorText
    anchors { bottom: parent.bottom; horizontalCenter: parent.horizontalCenter; bottomMargin: win.margin }
    width: Math.min(win.width, feedbackText.implicitWidth + Style.space(24))
    height: feedbackText.implicitHeight + Style.space(12)
    radius: Style.cornerRadius
    color: Commons.Color.popups.background
    Text {
      id: feedbackText
      anchors.centerIn: parent
      text: win.errorText
      textFormat: Text.PlainText
      color: Commons.Color.foreground
      font: fontMetrics.font
    }
    MouseArea { anchors.fill: parent; onClicked: win.errorText = "" }
  }

  Row {
    id: pager
    visible: win.pages > 1
    anchors { bottom: parent.bottom; right: parent.right; margins: win.margin }
    spacing: Style.spacing.xs
    Button { text: "‹"; enabled: win.page > 0; onClicked: win.changePage(win.page - 1) }
    Button { text: (win.page + 1) + " / " + win.pages; enabled: false }
    Button { text: "›"; enabled: win.page + 1 < win.pages; onClicked: win.changePage(win.page + 1) }
  }
}
