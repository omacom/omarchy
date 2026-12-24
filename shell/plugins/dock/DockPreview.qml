import QtQuick
import "Interactions.js" as Actions
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BorderSurface {
  id: card
  required property var dock
  required property var slot
  signal dismiss()
  readonly property bool hovered: hover.hovered
  readonly property var app: slot ? slot.modelData : null
  readonly property var entry: app && dock ? dock.entryFor(app) : null
  readonly property string appName: entry ? entry.name : app ? app.key : ""
  readonly property var clients: app ? app.windows : []
  readonly property var player: slot ? slot.player : null
  readonly property bool thumbnails: !!dock && dock.prefs.previews && clients.length > 0
  required property int availableWidth
  required property int availableHeight
  readonly property color ink: Commons.Color.popups.text
  readonly property int unit: Style.space(26)
  readonly property int gutter: Style.space(8)
  readonly property var layout: Actions.previewLayout(clients.length,
      Math.max(Style.space(100), availableWidth - contentLeftInset - contentRightInset),
      Math.max(Style.space(90), availableHeight - contentTopInset - contentBottomInset
               - (unit + stack.spacing) * (player ? 2 : 1)),
      gutter, unit, Style.space(100) / 100)

  function revealActive() {
    if (!thumbnails || !visible) return
    var activeIndex = clients.findIndex(function(c) { return c.toplevel && c.toplevel.activated })
    grid.positionViewAtIndex(Math.max(0, activeIndex), GridView.Beginning)
  }
  onSlotChanged: Qt.callLater(revealActive)
  onVisibleChanged: if (visible) Qt.callLater(revealActive)
  padding: Style.spacing.sm
  width: thumbnails ? layout.width + contentLeftInset + contentRightInset
    : Math.min(availableWidth, Style.space(260), player ? Style.space(260)
               : heading.implicitWidth + contentLeftInset + contentRightInset + Style.space(16))
  height: stack.implicitHeight + contentTopInset + contentBottomInset
  radius: Style.cornerRadius
  color: Commons.Color.popups.background
  borderSpec: Border.surfaceSpec("popups", "border", Commons.Color.popups.border, Style.normalBorderWidth)
  HoverHandler { id: hover }
  component Label: Text {
    color: card.ink
    font.family: Style.font.family
    font.pixelSize: Style.font.bodySmall
    textFormat: Text.PlainText
    elide: Text.ElideRight
    anchors.verticalCenter: parent.verticalCenter
  }
  component Action: Rectangle {
    id: action
    required property string glyph
    signal clicked()
    signal pressed()
    width: card.unit
    height: width
    anchors.verticalCenter: parent.verticalCenter
    color: pointer.containsMouse ? Style.hoverFill : "transparent"
    opacity: enabled ? 1 : 0.35
    radius: Style.cornerRadius
    Label {
      text: action.glyph
      font.pixelSize: Style.font.subtitle
      anchors.horizontalCenter: parent.horizontalCenter
    }
    MouseArea {
      id: pointer
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onPressed: action.pressed()
      onClicked: action.clicked()
    }
  }

  Column {
    id: stack
    x: card.contentLeftInset
    y: card.contentTopInset
    width: parent.width - card.contentLeftInset - card.contentRightInset
    spacing: Style.space(4)
    Item {
      height: card.unit
      width: stack.width
      Label {
        id: heading
        anchors.left: parent.left
        anchors.leftMargin: Style.space(4)
        anchors.right: total.left
        anchors.rightMargin: Style.space(4)
        text: card.appName
        font.bold: true
        font.pixelSize: Style.font.body
        horizontalAlignment: card.thumbnails || card.player ? Text.AlignLeft : Text.AlignHCenter
      }
      Label {
        id: total
        anchors.right: parent.right
        anchors.rightMargin: Style.space(4)
        color: Util.alpha(card.ink, 0.75)
        text: card.thumbnails && card.clients.length > 1 ? Commons.I18n.formatNumber(card.clients.length) : ""
      }
    }
    Item {
      id: viewport
      visible: card.thumbnails
      width: stack.width
      height: card.layout.height
      clip: true

      GridView {
        id: grid
        width: parent.width + card.gutter
        height: parent.height + card.gutter
        cellWidth: card.layout.tileWidth + card.gutter
        cellHeight: card.layout.tileHeight + card.gutter
        model: card.visible && card.thumbnails ? card.clients.length : 0
        cacheBuffer: 0
        boundsBehavior: Flickable.StopAtBounds
        interactive: card.layout.rows > card.layout.visibleRows
        currentIndex: -1
        // Keep the final gutter outside of the clipped area on either side.
        LayoutMirroring.enabled: false
        LayoutMirroring.childrenInherit: false
        WheelScroll { flickable: grid; stepHeight: grid.cellHeight / 3 }

        delegate: Rectangle {
          id: tile
          required property int index
          readonly property var client: card.clients[index] || null
          readonly property var targetWindow: client ? client.toplevel : null
          readonly property bool focused: !!targetWindow && targetWindow.activated
          readonly property bool inView: y + height > grid.contentY && y < grid.contentY + viewport.height
          width: card.layout.tileWidth
          height: card.layout.tileHeight
          radius: Style.cornerRadius
          color: Util.alpha(tile.focused ? Commons.Color.accent : card.ink,
                            hoverTile.hovered ? 0.16 : tile.focused ? 0.12 : 0.055)
          border.width: tile.focused ? Math.max(2, Style.normalBorderWidth) : 1
          border.color: tile.focused ? Commons.Color.accent :
                        hoverTile.hovered ? Util.alpha(card.ink, 0.55) : Util.alpha(card.ink, 0.12)
          HoverHandler { id: hoverTile }

          Item {
            id: frame
            anchors.fill: parent
            anchors.margins: Style.space(5)
            anchors.bottomMargin: card.unit + Style.space(6)
            clip: true
            ScreencopyView {
              id: shot
              captureSource: card.visible && tile.inView && tile.targetWindow ? tile.targetWindow : null
              paintCursor: false
              live: false
              anchors.centerIn: parent
              constraintSize: Qt.size(parent.width, parent.height)
            }
            Image {
              visible: !shot.hasContent
              anchors.centerIn: parent
              width: Math.min(parent.height, Style.space(44))
              height: width
              source: visible && card.app && card.dock ? card.dock.iconFor(card.app) : ""
              fillMode: Image.PreserveAspectFit
            }
          }
          Item {
            id: footer
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.margins: Style.space(4)
            height: card.unit
            LayoutMirroring.enabled: Commons.I18n.rightToLeft
            LayoutMirroring.childrenInherit: true
            Label {
              id: space
              anchors.left: parent.left
              anchors.leftMargin: Style.space(4)
              color: Commons.Color.accent
              text: !tile.client ? "" : tile.client.minimized ? "↓"
                    : "▣ " + Commons.I18n.formatNumber(tile.client.workspaceId)
            }
            Label {
              anchors.left: space.right
              anchors.leftMargin: Style.spacing.sm
              anchors.right: parent.right
              anchors.rightMargin: card.unit + Style.space(2)
              text: tile.targetWindow ? tile.targetWindow.title || card.appName : ""
            }
          }
          MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            property var pressedWindow: null
            onPressed: pressedWindow = tile.targetWindow
            onClicked: {
              if (!pressedWindow || pressedWindow !== tile.targetWindow || !card.dock) return
              card.dock.bringForward(tile.client)
              card.dismiss()
            }
          }
          Action {
            id: closeButton
            anchors.verticalCenter: footer.verticalCenter
            anchors.right: footer.right
            glyph: "×"
            property var pressedWindow: null
            onPressed: pressedWindow = tile.targetWindow
            onClicked: {
              if (!pressedWindow || pressedWindow !== tile.targetWindow) return
              var selected = tile.targetWindow
              card.dismiss()
              selected.close()
            }
          }
        }
      }
      Rectangle {
        visible: grid.interactive
        anchors.right: parent.right
        width: Style.space(3)
        height: parent.height * grid.visibleArea.heightRatio
        y: parent.height * grid.visibleArea.yPosition
        radius: width / 2
        color: Util.alpha(card.ink, 0.6)
      }
    }
    Item {
      width: stack.width
      visible: !!card.player
      height: card.unit
      Label {
        anchors.left: parent.left
        anchors.right: transport.left
        text: card.player ? card.player.trackTitle || card.player.identity : ""
      }
      Row {
        id: transport
        height: parent.height
        anchors.right: parent.right
        LayoutMirroring.enabled: false
        LayoutMirroring.childrenInherit: true
        Action { glyph: "󰒮"; enabled: !!card.player && card.player.canGoPrevious; onClicked: card.player.previous() }
        Action { glyph: card.player && card.player.isPlaying ? "󰏤" : "󰐊"; enabled: !!card.player && card.player.canTogglePlaying; onClicked: card.player.togglePlaying() }
        Action { glyph: "󰒭"; enabled: !!card.player && card.player.canGoNext; onClicked: card.player.next() }
      }
    }
  }
}
