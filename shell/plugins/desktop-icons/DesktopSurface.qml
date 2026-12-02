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
  readonly property int rows: needsPager ? Math.max(1, Math.floor((height - 2 * margin - pager.height) / (tileH + gap))) : fullRows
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
  property int menuIndex: -1
  property string errorText: ""

  anchors { top: true; bottom: true; left: true; right: true }
  color: "transparent"
  exclusionMode: ExclusionMode.Normal
  exclusiveZone: 0
  WlrLayershell.namespace: "omarchy-desktop-icons"
  WlrLayershell.layer: WlrLayer.Bottom
  WlrLayershell.keyboardFocus: selected ? WlrKeyboardFocus.OnDemand : WlrKeyboardFocus.None

  // Keep the background's mouse gestures and input to other surfaces. Only
  // mapped tiles, the active menu and the overflow buttons accept input here.
  mask: Region {
    id: inputMask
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
    menu.x = Math.max(0, Math.min(width - menu.width, x))
    menu.y = Math.max(0, Math.min(height - menu.height, y))
    menuIndex = keyboard ? 0 : -1
    menuFor = name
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
      if (win.menuFor) {
        if (event.key === Qt.Key_Escape) win.menuFor = ""
        else if (event.key === Qt.Key_Up || event.key === Qt.Key_Down)
          win.menuIndex = (win.menuIndex + (event.key === Qt.Key_Down ? 1 : 2) + 3) % 3
        else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter)
          [openRow, renameRow, revealRow][Math.max(0, win.menuIndex)].triggered()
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
        property point delta: Qt.point(0, 0)
        property bool dragging: false
        width: win.tileW
        height: win.tileH
        x: win.margin + Math.floor(cell / win.rows) * (width + win.gap) + delta.x
        y: win.margin + (cell % win.rows) * (height + win.gap) + delta.y
        z: dragging || editing ? 2 : 0
        Accessible.role: Accessible.Button
        Accessible.name: entry.label
        Accessible.onPressAction: win.open(name)

        Rectangle {
          anchors.fill: parent
          radius: Style.cornerRadius
          visible: mouse.containsMouse || win.selected === tile.name
          color: win.selected === tile.name ? Util.alpha(Commons.Color.background, 0.75) : Util.alpha(Commons.Color.background, 0.45)
          border.width: win.selected === tile.name ? 1 : 0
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
            tile.pressedAt = mouse.mapToItem(keys, event.x, event.y)
            if (event.button === Qt.RightButton) {
              win.showMenu(tile.name, tile.pressedAt.x, tile.pressedAt.y, false)
            }
          }
          onPositionChanged: event => {
            if (!(pressedButtons & Qt.LeftButton)) return
            const point = mouse.mapToItem(keys, event.x, event.y)
            const dx = point.x - tile.pressedAt.x, dy = point.y - tile.pressedAt.y
            if (Math.abs(dx) + Math.abs(dy) >= Qt.styleHints.startDragDistance) tile.dragging = true
            if (tile.dragging) tile.delta = Qt.point(dx, dy)
          }
          onReleased: {
            const moved = tile.dragging, x = tile.x, y = tile.y
            tile.dragging = false
            tile.delta = Qt.point(0, 0)
            win.pointerDown = false
            if (moved) win.drop(tile.modelData.index, x, y)
          }
          onCanceled: { win.pointerDown = false; tile.dragging = false; tile.delta = Qt.point(0, 0) }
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
    visible: win.menuFor !== ""
    width: Math.max(Style.space(150), openRow.contentWidth, renameRow.contentWidth, revealRow.contentWidth) + contentLeftInset + contentRightInset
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
      PopupMenuRow { id: openRow; highlighted: win.menuIndex === 0; text: Commons.I18n.t("common.open"); onTriggered: win.open(win.menuFor) }
      PopupMenuRow { id: renameRow; highlighted: win.menuIndex === 1; text: Commons.I18n.t("desktopIcons.rename"); onTriggered: win.rename(win.menuFor) }
      PopupMenuRow {
        id: revealRow
        highlighted: win.menuIndex === 2
        text: Commons.I18n.t("desktopIcons.reveal")
        onTriggered: { win.desktop.run(win.output, "reveal", win.menuFor); win.choose("") }
      }
    }
  }

  HyprlandFocusGrab {
    // Give the wallpaper and applications their first click when the pointer leaves a tile.
    active: win.selected !== "" && (win.pointerDown || win.hoveredName === win.selected || win.editing !== "" || win.menuFor !== "")
    windows: [win]
    onCleared: {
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
