import QtQuick
import qs.Commons
import qs.Commons as Commons

// A clock, the date, weather, music and pictures, each at the place, size and
// font it asks for: { id, position, offset, size, color, font, format, image }.
// Of several colors, it takes the one that stands out from the wallpaper.
Repeater {
  id: root

  property date now: new Date()
  // The clock's format when its entry has none. Empty is the session's locale's,
  // which Setup > Region > Formats sets.
  property string timeFormat: ""
  property string playing: ""
  property string weather: ""
  // The background plugin's small picture of the wallpaper.
  property var shades: null

  readonly property var region: Qt.locale(Commons.I18n.formatLocale)

  function words(widget) {
    var format = widget.format || timeFormat
    if (widget.id === "clock") return format ? now.toLocaleTimeString(region, format) : now.toLocaleTimeString(Qt.locale(), Locale.ShortFormat)
    if (widget.id === "date") return now.toLocaleDateString(region, widget.format || Commons.I18n.t("clock.dayMonthFormat"))
    if (widget.id === "weather") return weather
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
    readonly property point place: Util.placed(modelData, width, height, parent)

    x: place.x
    y: place.y
    width: modelData.id === "picture" ? picture.width : label.width
    height: modelData.id === "picture" ? picture.height : label.height

    FontLoader { id: face; source: Style.themeFontUrl(Commons.Color.shellValues["fonts.folder"], piece.modelData.font || "") }

    Text {
      id: label
      visible: piece.modelData.id !== "picture"
      textFormat: Text.PlainText
      text: root.words(piece.modelData)
      horizontalAlignment: piece.at.endsWith("left") ? Text.AlignLeft : piece.at.endsWith("right") ? Text.AlignRight : Text.AlignHCenter
      color: Util.standout([].concat(piece.modelData.color || Commons.Color.foreground), root.shades, piece, piece.parent)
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
