import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Single row in the Omarchy menu ListView: supports glyphs, app icons,
// Alt/Ctrl modifier stand-ins, subtitle detail lines, submenu chevrons,
// and hover uninstall buttons for app rows.
BorderSurface {
  id: row

  required property int index
  required property string itemId
  required property string kind
  required property string icon
  required property string iconFont
  required property string appIcon
  required property string appId
  required property string label
  required property string target
  required property string detail
  required property string path
  required property string action
  required property int childCount
  required property bool disabled

  property bool cursorActive: false
  property int selectedIndex: 0
  property int heldModifiers: 0
  property bool deleteConfirmOpen: false
  property var appLibrary: null
  property var menuHost: null
  property int cornerRadius: Style.cornerRadius
  property color foreground: Commons.Color.menu.text
  property color selectedBackground: Commons.Color.menu.selectedBackground
  property color selectedText: Commons.Color.menu.selectedText
  property var selectedBorderSpec: Border.none()
  property real rowReservedBorderLeft: 0
  property real rowReservedBorderRight: 0
  property string fontFamily: Style.font.menuFamily

  signal pointerSelect(int rowIndex, Item rowItem, var mouse)
  signal rowClicked(int rowIndex, int modifiers, point globalPos)
  signal deleteRequested()

  readonly property bool hasCursor: row.cursorActive && row.index === row.selectedIndex
  readonly property bool isApp: row.kind === "app"
  readonly property bool hasIcon: row.icon.length > 0 || row.isApp
  readonly property bool snapshotRow: row.menuHost ? row.menuHost.isSnapshotRow(row.itemId) : false
  // The entry standing in for this row while Alt or Ctrl is held.
  readonly property var altVariant: (row.heldModifiers & (Qt.AltModifier | Qt.ControlModifier)) && row.kind === "action" && row.menuHost
    ? row.menuHost.heldVariantFor(row.itemId) : null

  width: ListView.view ? ListView.view.width : 0
  height: row.menuHost ? row.menuHost.rowHeightForDetail(row.itemId, row.detail) : Style.space(50)
  // Faded: the row is here to say the software is already
  // installed, not to be picked.
  opacity: row.disabled ? 0.4 : 1
  radius: row.cornerRadius
  color: row.hasCursor ? row.selectedBackground : "transparent"
  fillGradient: row.hasCursor ? Commons.Color.menu.selectedBackgroundGradient : null
  borderSpec: row.hasCursor ? row.selectedBorderSpec : Border.none()

  CornerRectangle {
    visible: false
    width: Style.space(4)
    height: parent.height - Style.space(18)
    radius: Math.min(row.cornerRadius, Style.space(4))
    color: row.selectedBackground
    anchors.left: parent.left
    anchors.leftMargin: row.rowReservedBorderLeft + Style.space(8)
    anchors.verticalCenter: parent.verticalCenter
  }

  Text {
    id: iconText
    textFormat: Text.PlainText
    visible: row.hasIcon && !row.isApp
    readonly property string glyphFont: row.altVariant ? row.altVariant.iconFont : row.iconFont
    text: row.altVariant ? row.altVariant.icon : row.icon
    color: row.hasCursor ? row.selectedText : row.foreground
    font.family: glyphFont.length > 0 ? glyphFont : row.fontFamily
    font.pixelSize: Style.font.iconLarge
    width: Style.space(36)
    horizontalAlignment: Text.AlignHCenter
    verticalAlignment: Text.AlignVCenter
    anchors.left: parent.left
    anchors.leftMargin: row.rowReservedBorderLeft + Style.space(8)
    y: contentColumn.y + labelText.y + (labelText.height - height) / 2

    // Nerd Font icons overhang their advance to the right, so centre
    // the ink instead, measured large as OpticalGlyph does.
    TextMetrics {
      id: iconMetrics
      font.family: iconText.font.family
      font.pixelSize: iconText.font.pixelSize * 100
      text: iconText.text
    }
    transform: Translate {
      x: Math.round((iconMetrics.advanceWidth / 2 - (iconMetrics.tightBoundingRect.x + iconMetrics.tightBoundingRect.width / 2)) / 100)
    }
  }

  Image {
    id: appIconImage
    visible: row.isApp
    width: Style.font.iconLarge
    height: Style.font.iconLarge
    fillMode: Image.PreserveAspectFit
    // Decode at physical pixels — a logical-size decode leaves
    // PNG icons upscaled and blurry on HiDPI displays.
    sourceSize.width: width * Screen.devicePixelRatio
    sourceSize.height: height * Screen.devicePixelRatio
    source: row.isApp && row.appLibrary ? row.appLibrary.iconSource(row.appIcon) : ""
    asynchronous: true
    anchors.left: parent.left
    anchors.leftMargin: row.rowReservedBorderLeft + Style.space(8) + (Style.space(36) - width) / 2
    y: contentColumn.y + labelText.y + (labelText.height - height) / 2
  }

  HoverHandler { id: rowHover }

  Column {
    id: contentColumn
    anchors.left: row.hasIcon ? iconText.right : parent.left
    anchors.leftMargin: row.hasIcon ? Style.space(6) : row.rowReservedBorderLeft + Style.space(18)
    anchors.right: row.isApp ? uninstallButton.left : (row.snapshotRow ? parent.right : trail.left)
    anchors.rightMargin: row.snapshotRow ? row.rowReservedBorderRight + Style.space(8) : Style.space(6)
    anchors.verticalCenter: parent.verticalCenter
    spacing: Style.space(3)

    Text {
      id: labelText
      textFormat: Text.PlainText
      width: parent.width
      text: row.altVariant && row.menuHost ? row.menuHost.labelFor(row.altVariant) : row.label
      color: row.hasCursor ? row.selectedText : row.foreground
      font.family: row.fontFamily
      font.pixelSize: Style.font.heading
      font.weight: Font.Medium
      elide: Text.ElideRight
    }

    Text {
      textFormat: Text.PlainText
      width: parent.width
      // A parent path's separator points along the reading direction.
      text: Commons.I18n.rightToLeft && row.kind !== "dmenu" ? row.detail.replace(/ › /g, " ‹ ") : row.detail
      visible: row.menuHost ? row.menuHost.showsDetail(row.itemId, row.detail) : false
      color: row.hasCursor ? row.selectedText : row.foreground
      opacity: row.snapshotRow ? 0.85 : 0.52
      font.family: row.fontFamily
      font.pixelSize: Style.font.bodySmall
      // The end of a path says which Off or Install this is, so
      // a long one loses its start.
      elide: row.kind === "dmenu" || row.snapshotRow ? Text.ElideRight : Text.ElideLeft
    }
  }

  Row {
    id: trail
    width: Style.space(14)
    anchors.right: parent.right
    anchors.rightMargin: row.rowReservedBorderRight + Style.space(8)
    y: contentColumn.y + labelText.y + (labelText.height - height) / 2
    spacing: 0

    Text {
      textFormat: Text.PlainText
      visible: false
      text: row.childCount
      color: row.foreground
      opacity: 0.45
      font.family: row.fontFamily
      font.pixelSize: Style.font.body
      anchors.verticalCenter: parent.verticalCenter
    }

    Text {
      textFormat: Text.PlainText
      text: row.kind === "menu" || row.kind === "link" ? (Commons.I18n.rightToLeft ? "‹" : "›") : ""
      color: row.hasCursor ? row.selectedText : row.foreground
      opacity: row.kind === "menu" || row.kind === "link" ? 0.36 : 0
      font.family: row.fontFamily
      font.pixelSize: Style.font.heading
      font.weight: Font.Normal
      anchors.verticalCenter: parent.verticalCenter
    }
  }

  MouseArea {
    id: mouseArea
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: row.disabled ? Qt.ArrowCursor : Qt.PointingHandCursor
    onEntered: row.pointerSelect(row.index, row, {
      x: mouseArea.mouseX,
      y: mouseArea.mouseY
    })
    onPositionChanged: function(mouse) {
      row.pointerSelect(row.index, row, mouse)
    }
    onClicked: function(mouse) {
      if (row.disabled) return
      row.rowClicked(row.index, mouse.modifiers, mouseArea.mapToItem(null, mouse.x, mouse.y))
    }
  }

  PanelActionButton {
    id: uninstallButton
    visible: row.isApp && !row.disabled && row.hasCursor && rowHover.hovered && !row.deleteConfirmOpen
    anchors.right: parent.right
    anchors.rightMargin: row.rowReservedBorderRight + Style.space(8)
    anchors.verticalCenter: parent.verticalCenter
    iconText: "󰆴"
    tooltipText: Commons.I18n.t("common.uninstall")
    foreground: Util.alpha(row.selectedText, 0.55)
    hoverColor: Commons.Color.urgent
    fontFamily: row.fontFamily
    onClicked: row.deleteRequested()
  }
}
