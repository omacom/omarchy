import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "ReachModel.js" as Model

// Reach: one keyboard and mouse across the machines on this desk. A switch, and
// the machines in the order they sit: drag one to move it, or away to leave it
// out. The order is written with `reach arrange`, and Reach hands it to the others.
Column {
  id: root

  property bool opened: false
  // Where the panel's cursor is: "" | "reach" (the switch) | "desk" (the machines)
  property string cursorSection: ""
  property color foreground
  property color dim
  property color urgent
  property string fontFamily

  property bool installed: false
  property bool running: false
  property string me: ""
  property var screens: []
  property var peers: []
  property var connected: []
  property string error: ""
  property int tileIndex: 0
  property int _desired: -1
  // Turned on here, so the switch stays put even with nobody close by.
  property bool _kept: false

  readonly property bool active: _desired === -1 ? running : _desired === 1
  readonly property bool busy: controlProc.running
  readonly property var tiles: Model.tiles(screens, me, peers, connected)
  readonly property int rowCount: tiles.filter(tile => !tile.loose).length
  // Turned off, Reach can't tell who's close by, so the switch is always there.
  readonly property bool offered: installed && (!active || tiles.length > 1 || _kept)
  readonly property bool arranging: offered && active && me !== ""

  signal hovered(string section)

  spacing: Style.space(8)

  onOpenedChanged: {
    _kept = false
    error = ""
    if (opened) refresh()
  }
  onTilesChanged: tileIndex = Math.max(0, Math.min(tileIndex, tiles.length - 1))

  // Installed and running come from systemd: the state file stays behind when
  // Reach is turned off, and is gone after a reboot.
  function refresh() {
    if (!unitProc.running) unitProc.running = true
  }

  function applyStatus(raw) {
    var status = Model.parseStatus(raw)
    if (!status.ok) return
    me = status.me
    if (JSON.stringify(status.screens) !== JSON.stringify(screens)) screens = status.screens
    if (JSON.stringify(status.connected) !== JSON.stringify(connected)) connected = status.connected
    if (JSON.stringify(status.peers) !== JSON.stringify(peers)) peers = status.peers
    // Something else may have started it.
    if (!running) refresh()
  }

  function toggle() {
    if (busy || !installed) return
    var on = !active
    _kept = true
    run(["systemctl", "--user", on ? "enable" : "disable", "--now", "reach.service"], on ? 1 : 0)
  }

  function arrange(row) {
    if (!arranging || busy || JSON.stringify(row) === JSON.stringify(screens)) return
    // Draw the new row right away; Reach's state file confirms it.
    screens = row
    run(["reach", "arrange"].concat(row), -1)
  }

  function moveTo(name, index) { arrange(Model.moveTo(screens, me, name, index)) }
  function leaveOut(name) { arrange(Model.remove(screens, me, name)) }

  function run(command, desired) {
    error = ""
    _desired = desired
    controlProc.command = command
    controlProc.running = true
  }

  // ---- keyboard ----

  function moveCursor(dx) { tileIndex = Math.max(0, Math.min(tiles.length - 1, tileIndex + dx)) }

  function activateCursor() {
    var tile = tiles[tileIndex]
    if (cursorSection === "reach") toggle()
    else if (tile && tile.loose) moveTo(tile.name, rowCount)
  }

  function nudgeCursor(dx) {
    var tile = tiles[tileIndex]
    if (busy || !tile || tile.loose) return
    arrange(Model.nudge(screens, me, tile.name, dx))
    // Keep the cursor on the machine that moved.
    tileIndex = Math.max(0, tiles.findIndex(other => other.name === tile.name))
  }

  function leaveOutCursor() {
    var tile = tiles[tileIndex]
    if (tile && !tile.self && !tile.loose) leaveOut(tile.name)
  }

  // Reach keeps this current: the row, who's connected, and who's close by.
  FileView {
    id: statusFile
    path: root.opened ? Quickshell.env("XDG_RUNTIME_DIR") + "/reach.json" : ""
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.applyStatus(text())
  }

  Process {
    id: unitProc
    command: ["systemctl", "--user", "show", "--property=LoadState", "--property=ActiveState", "reach.service"]
    stdout: StdioCollector { id: unitOut; waitForEnd: true }
    onExited: {
      var state = Model.parseUnitState(unitOut.text)
      root.installed = state.installed
      root.running = state.running
      if (!root.busy) root._desired = -1
    }
  }

  Process {
    id: controlProc
    stderr: StdioCollector { id: controlErr; waitForEnd: true }
    onExited: function(exitCode) {
      if (exitCode !== 0) {
        root._desired = -1
        root.error = String(controlErr.text || "").replace(/\s+/g, " ").trim() || Commons.I18n.t("reach.commandFailed")
        statusFile.reload()
      }
      root.refresh()
    }
  }

  CursorSurface {
    width: parent.width
    implicitHeight: Style.space(38)
    foreground: root.foreground
    hasCursor: root.cursorSection === "reach"

    RowLayout {
      anchors.fill: parent
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(8)
      spacing: Style.space(8)

      Text {
        textFormat: Text.PlainText
        text: "󰍽"
        color: root.active ? Commons.Color.accent : root.dim
        font.family: root.fontFamily
        font.pixelSize: Style.font.icon
        horizontalAlignment: Text.AlignHCenter
        Layout.preferredWidth: Style.space(16)
      }

      Text {
        textFormat: Text.PlainText
        text: Commons.I18n.t("reach.switch")
        color: root.foreground
        font.family: root.fontFamily
        font.pixelSize: Style.font.body
        elide: Text.ElideRight
        Layout.fillWidth: true
      }

      ToggleSwitch {
        checked: root.active
        busy: root.busy
        interactive: false
        foreground: root.foreground
      }
    }

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onEntered: root.hovered("reach")
      onClicked: root.toggle()
    }
  }

  Item {
    id: desk
    readonly property real gap: Style.space(8)
    readonly property real inset: Style.space(10)
    readonly property real tileHeight: Style.space(62)
    readonly property int lines: Model.slot(root.tiles.length - 1, root.rowCount, root.tiles.length).line + 1

    function tileWidth(columns) { return (width - inset * 2 - gap * (columns - 1)) / columns }

    visible: root.arranging && root.tiles.length > 1
    width: parent.width
    height: lines * (tileHeight + gap) - gap
    z: 1

    // The desk's left and right, which a right-to-left language doesn't turn around.
    LayoutMirroring.enabled: false
    LayoutMirroring.childrenInherit: true

    Repeater {
      model: root.tiles

      Item {
        id: tile
        required property var modelData
        required property int index
        readonly property var slot: Model.slot(index, root.rowCount, root.tiles.length)
        readonly property bool picked: root.cursorSection === "desk" && root.tileIndex === index
        property bool dragging: false
        // Dragged far enough off the desk to be left out.
        readonly property bool leaving: !modelData.self && Math.abs(dragY) > height * 0.7
        property real dragX: 0
        property real dragY: 0

        width: desk.tileWidth(slot.columns)
        height: desk.tileHeight
        x: desk.inset + slot.column * (width + desk.gap) + dragX
        y: slot.line * (height + desk.gap) + dragY
        z: dragging ? 1 : 0

        // The fill is translucent; back it with the panel's surface.
        Rectangle {
          visible: !tile.modelData.loose
          anchors.fill: parent
          radius: face.radius
          color: Commons.Color.popups.background
        }

        Rectangle {
          id: face
          visible: !tile.modelData.loose
          anchors.fill: parent
          radius: Style.cornerRadius > 0 ? Style.space(4) : 0
          color: tile.modelData.self
            ? Style.selectedFillFor(root.foreground, Commons.Color.accent)
            : Style.hoverFillFor(root.foreground, Commons.Color.accent)
          border.width: tile.picked || tile.dragging ? 2 : 1
          border.color: tile.leaving ? root.urgent : tile.picked || tile.dragging || tile.modelData.self ? Commons.Color.accent : root.dim
        }

        Shape {
          visible: tile.modelData.loose
          anchors.fill: parent

          ShapePath {
            strokeColor: tile.picked ? Commons.Color.accent : root.dim
            strokeWidth: tile.picked ? 2 : 1
            strokeStyle: ShapePath.DashLine
            dashPattern: [4, 4]
            fillColor: "transparent"
            PathRectangle { x: 1; y: 1; width: tile.width - 2; height: tile.height - 2; radius: face.radius }
          }
        }

        Column {
          anchors.centerIn: parent
          width: parent.width - Style.space(10)
          spacing: Style.space(2)

          TileText {
            text: (tile.modelData.loose ? "+ " : "") + tile.modelData.name
            color: tile.modelData.loose && !tile.picked || tile.modelData.online === false ? root.dim : root.foreground
            font.pixelSize: Style.font.bodySmall
            font.bold: tile.modelData.self
          }

          TileText {
            visible: text !== ""
            text: tile.leaving ? Commons.I18n.t("reach.remove")
              : tile.modelData.self ? Commons.I18n.t("reach.thisMachine")
              : tile.modelData.loose ? ""
              : tile.modelData.online === false ? Commons.I18n.t("reach.offline")
              : !tile.modelData.connected ? Commons.I18n.t("reach.notConnected") : ""
            color: tile.leaving ? root.urgent : root.dim
            font.pixelSize: Style.font.caption
          }
        }

        MouseArea {
          id: mouse
          readonly property bool movable: !tile.modelData.loose && !root.busy && root.rowCount > 1
          property point start
          anchors.fill: parent
          hoverEnabled: true
          preventStealing: true
          cursorShape: tile.modelData.loose ? Qt.PointingHandCursor : !movable ? Qt.ArrowCursor : pressed ? Qt.ClosedHandCursor : Qt.OpenHandCursor
          onEntered: {
            root.tileIndex = tile.index
            root.hovered("desk")
          }
          onPressed: function(event) { start = mapToItem(desk, event.x, event.y) }
          onPositionChanged: function(event) {
            if (!pressed || !movable) return
            var now = mapToItem(desk, event.x, event.y)
            if (!tile.dragging && Math.hypot(now.x - start.x, now.y - start.y) < Style.space(4)) return
            tile.dragging = true
            tile.dragX = now.x - start.x
            tile.dragY = now.y - start.y
          }
          onReleased: {
            var name = tile.modelData.name
            var left = tile.leaving
            var index = Model.dropIndex(tile.index, tile.x + tile.width / 2, root.rowCount, desk.inset, tile.width + desk.gap)
            var moved = tile.dragging
            drop()
            if (left) root.leaveOut(name)
            else if (moved) root.moveTo(name, index)
          }
          onCanceled: drop()
          function drop() {
            tile.dragging = false
            tile.dragX = 0
            tile.dragY = 0
          }
          onClicked: if (tile.modelData.loose) root.moveTo(tile.modelData.name, root.rowCount)
        }

        PanelActionButton {
          id: removeButton
          property bool hot: false
          visible: !tile.modelData.self && !tile.modelData.loose && !tile.dragging && (mouse.containsMouse || hot || tile.picked)
          anchors.top: parent.top
          anchors.right: parent.right
          anchors.margins: Style.space(2)
          size: Style.space(18)
          fontSize: Style.font.caption
          iconText: "×"
          tooltipText: Commons.I18n.t("reach.remove")
          foreground: root.foreground
          hoverColor: root.urgent
          fontFamily: root.fontFamily
          enabled: !root.busy
          onHovered: function(on) { hot = on }
          onClicked: root.leaveOut(tile.modelData.name)
        }
      }
    }
  }

  Text {
    visible: root.arranging || root.error !== ""
    textFormat: Text.PlainText
    width: parent.width
    horizontalAlignment: Text.AlignHCenter
    wrapMode: Text.WordWrap
    bottomPadding: Style.space(4)
    text: root.error !== "" ? root.error
      : root.tiles.length < 2 ? Commons.I18n.t("reach.nobodyNearby")
      : root.rowCount < 2 ? Commons.I18n.t("reach.addHint") : Commons.I18n.t("reach.hint")
    color: root.error !== "" ? root.urgent : root.dim
    font.family: root.fontFamily
    font.pixelSize: Style.font.caption
  }

  component TileText: Text {
    textFormat: Text.PlainText
    width: parent.width
    horizontalAlignment: Text.AlignHCenter
    font.family: root.fontFamily
    elide: Text.ElideRight
  }
}
