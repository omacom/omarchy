import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons

// Pieces standing on the desktop, under every window, as shell.json's
// desktop.widgets lists them: a clock, the date, what is playing, or a picture,
// each { id, position, offset, size, color, font, format, image }. They are only
// looked at, so the desktop gets every click.
Item {
  id: root

  property var shell: null
  property var manifest: null

  readonly property var widgets: Array.isArray(shell?.shellConfig?.desktop?.widgets) ? shell.shellConfig.desktop.widgets.filter(Util.isPlainObject) : []
  readonly property var media: widgets.some(function(widget) { return widget.id === "playing" }) ? shell.firstPartyServiceFor("omarchy.media") : null

  readonly property var region: Qt.locale(Commons.I18n.formatLocale)

  WallClock { id: clock }

  function words(widget) {
    if (widget.id === "clock") return clock.date.toLocaleTimeString(region, widget.format || region.timeFormat(Locale.ShortFormat))
    if (widget.id === "date") return clock.date.toLocaleDateString(region, widget.format || Commons.I18n.t("clock.dayMonthFormat"))
    if (widget.id !== "playing" || !media?.activePlayer?.isPlaying) return ""
    return [media.title, media.artist].filter(Boolean).join("\n")
  }

  Variants {
    model: root.widgets.length > 0 ? Quickshell.screens : []

    PanelWindow {
      id: panel

      required property var modelData

      screen: modelData
      color: "transparent"
      exclusionMode: ExclusionMode.Normal
      exclusiveZone: 0
      anchors { top: true; bottom: true; left: true; right: true }
      WlrLayershell.namespace: "omarchy-desktop-widgets"
      WlrLayershell.layer: WlrLayer.Bottom
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      mask: Region {}

      Repeater {
        model: root.widgets

        Item {
          id: piece

          required property var modelData
          readonly property string at: String(modelData.position || "center")
          readonly property real across: Style.space(Number(modelData.offset?.[0]) || 0)
          readonly property real down: Style.space(Number(modelData.offset?.[1]) || 0)
          readonly property real size: Style.space(modelData.size || (modelData.id === "clock" ? 96 : modelData.id === "picture" ? 200 : 24))
          readonly property bool onLeft: at.endsWith("left")
          readonly property bool onRight: at.endsWith("right")

          // The offset is counted inward from the edge or corner it hangs from.
          x: across * (onRight ? -1 : 1) + (onLeft ? 0 : onRight ? panel.width - width : Math.round((panel.width - width) / 2))
          y: down * (at.startsWith("bottom") ? -1 : 1) + (at.startsWith("top") ? 0 : at.startsWith("bottom") ? panel.height - height : Math.round((panel.height - height) / 2))
          width: modelData.id === "picture" ? picture.width : label.width
          height: modelData.id === "picture" ? picture.height : label.height

          FontLoader { id: face; source: Style.themeFontUrl(Commons.Color.shellValues["fonts.folder"], piece.modelData.font || "") }

          Text {
            id: label
            visible: piece.modelData.id !== "picture"
            textFormat: Text.PlainText
            text: root.words(piece.modelData)
            horizontalAlignment: piece.onLeft ? Text.AlignLeft : piece.onRight ? Text.AlignRight : Text.AlignHCenter
            color: piece.modelData.color || Commons.Color.foreground
            font.family: face.status === FontLoader.Ready ? face.font.family : Style.font.family
            font.styleName: face.status === FontLoader.Ready ? face.font.styleName : ""
            font.pixelSize: piece.size
          }

          Image {
            id: picture
            visible: piece.modelData.id === "picture"
            source: visible && piece.modelData.image ? "file://" + Commons.Color.currentThemePath + "/" + piece.modelData.image : ""
            height: piece.size
            width: implicitHeight > 0 ? piece.size * implicitWidth / implicitHeight : 0
            mipmap: true
          }
        }
      }
    }
  }
}
