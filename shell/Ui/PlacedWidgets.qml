import QtQuick
import qs.Commons
import qs.Commons as Commons

// A clock, the date, what is playing and pictures, each at the place, size and
// font it asks for: { id, position, offset, size, color, font, format, image }.
// Of several colors, it takes the one that stands out from the wallpaper.
Repeater {
  id: root

  property date now: new Date()
  // The clock's format when its entry has none. Empty is the session's locale's,
  // which Setup > Region > Formats sets.
  property string timeFormat: ""
  property string playing: ""
  // The background plugin's small picture of the wallpaper.
  property var shades: null

  readonly property var region: Qt.locale(Commons.I18n.formatLocale)

  function words(widget) {
    var format = widget.format || timeFormat
    if (widget.id === "clock") return format ? now.toLocaleTimeString(region, format) : now.toLocaleTimeString(Qt.locale(), Locale.ShortFormat)
    if (widget.id === "date") return now.toLocaleDateString(region, widget.format || Commons.I18n.t("clock.dayMonthFormat"))
    return widget.id === "playing" ? playing : ""
  }

  Item {
    id: piece

    // Where it stands is the theme's drawing, the same in every language.
    LayoutMirroring.enabled: false
    LayoutMirroring.childrenInherit: true

    required property var modelData
    readonly property string at: String(modelData.position || "center")
    readonly property real size: Style.space(modelData.size || (modelData.id === "clock" ? 96 : modelData.id === "picture" ? 200 : 24))
    readonly property real room: modelData.maxWidth || modelData.file
      ? Math.min(Style.space(modelData.maxWidth || 360), Math.max(1, parent.width - 2 * Style.space(modelData.offset?.[0] || 0))) : Infinity
    readonly property point place: Util.placed(modelData, width, height, parent)

    x: place.x
    y: place.y
    width: modelData.id === "picture" ? picture.width : label.width
    height: modelData.id === "picture" ? picture.height : label.height

    FontLoader { id: face; source: Style.themeFontUrl(Commons.Color.shellValues["fonts.folder"], piece.modelData.font || "") }
    FontMetrics {
      id: metrics
      font.family: label.font.family
      font.styleName: label.font.styleName
      font.pixelSize: piece.size
    }

    Text {
      id: label
      visible: piece.modelData.id !== "picture"
      textFormat: Text.PlainText
      text: {
        var words = root.words(piece.modelData)
        // Elide each line of the track and artist separately.
        return piece.modelData.maxWidth ? words.split("\n").map(line => metrics.elidedText(line, Qt.ElideRight, piece.room)).join("\n") : words
      }
      horizontalAlignment: piece.at.endsWith("left") ? Text.AlignLeft : piece.at.endsWith("right") ? Text.AlignRight : Text.AlignHCenter
      color: Util.standout([].concat(piece.modelData.color || Commons.Color.foreground), root.shades, piece, piece.parent)
      font.family: face.status === FontLoader.Ready ? face.font.family : Style.font.family
      font.styleName: face.status === FontLoader.Ready ? face.font.styleName : ""
      font.pixelSize: piece.size
    }

    Image {
      id: picture
      visible: piece.modelData.id === "picture"
      source: !visible ? "" : piece.modelData.file ? Util.fileUrl(piece.modelData.file)
        : piece.modelData.image ? "file://" + Commons.Color.currentThemePath + "/" + piece.modelData.image : ""
      sourceSize.width: piece.modelData.file ? Math.ceil(piece.room * Screen.devicePixelRatio) : -1
      sourceSize.height: piece.modelData.file ? Math.ceil(piece.size * Screen.devicePixelRatio) : -1
      height: implicitWidth > 0 ? Math.min(piece.size, piece.room * implicitHeight / implicitWidth) : piece.size
      width: implicitHeight > 0 ? height * implicitWidth / implicitHeight : 0
      mipmap: true
    }
  }
}
