import QtQuick
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import "../panels/elsewhen/Model.js" as Elsewhen
import "../panels/elsewhen/Sun.js" as Sun

Item {
  id: root

  required property date now
  required property var here
  required property var shades

  // QML knows the local UTC offset but not the name of the system zone.
  // A zone change reaches the shell through the same resync as the clock.
  property string zone: ""
  Process {
    id: lookup
    command: ["readlink", "-f", "/etc/localtime"]
    running: true
    stdout: StdioCollector {
      onStreamFinished: root.zone = text.trim().replace(/^\/usr\/share\/zoneinfo\//, "")
    }
  }
  Connections {
    target: ClockSync
    function onResyncRequested() { lookup.running = true }
  }

  // Prefer the city picked in Elsewhen while it is still on this zone.
  // zone.tab names more individual cities than zone1970.tab. Some older
  // names such as Israel are hard links whose target only tzdata.zi knows.
  FileView { id: cities; path: "/usr/share/zoneinfo/zone.tab" }
  FileView { id: links; path: "/usr/share/zoneinfo/tzdata.zi"; preload: false }
  function placeIn(id) {
    const chosen = Elsewhen.resolveHere(here, "", id)
    return chosen?.lat !== undefined ? chosen : Elsewhen.zoneTabCoords(cities.text(), id)
  }
  readonly property var place: {
    if (!zone) return null
    const city = placeIn(zone)
    if (city) return city
    const link = links.text().split("\n").find(line => line.startsWith("L ") && line.endsWith(" " + zone))
    return link ? placeIn(link.split(" ")[1]) : null
  }

  // Use the day's noon offset even before a daylight saving change that morning.
  readonly property double noon: new Date(now.getFullYear(), now.getMonth(), now.getDate(), 12).getTime()
  readonly property var sun: place ? Sun.sunTimes(place.lat, place.lon, noon, -new Date(noon).getTimezoneOffset()) : null
  readonly property var spans: Sun.litSpans(sun)
  readonly property real progress: (now.getHours() * 60 + now.getMinutes()) / 1440

  readonly property Component strip: Component {
    Item {
      id: piece
      required property var modelData
      readonly property int size: Style.space(modelData.size || 20)
      readonly property point place: Util.placed(modelData, width, height, parent)
      readonly property color ink: Util.standout([].concat(modelData.color || Commons.Color.foreground), root.shades, piece, parent)
      readonly property bool normal: root.sun?.kind === "normal"

      visible: root.sun !== null
      LayoutMirroring.enabled: false
      LayoutMirroring.childrenInherit: true
      x: place.x
      y: place.y
      width: Math.max(size * 12, 2 * Math.max(rise.width, set.width) + 2 * size)
      height: rise.height + size

      function time(ms) {
        const date = new Date(Math.round(ms / 60000) * 60000)
        return modelData.format ? date.toLocaleTimeString(Qt.locale(Commons.I18n.formatLocale), modelData.format)
                                : date.toLocaleTimeString(Qt.locale(), Locale.ShortFormat)
      }

      FontLoader { id: face; source: Style.themeFontUrl(Commons.Color.shellValues["fonts.folder"], piece.modelData.font || "") }

      Text {
        id: rise
        textFormat: Text.PlainText
        text: piece.normal ? "↑ " + piece.time(root.sun.riseMs)
          : "☀ " + Commons.I18n.t("elsewhen.hoursShort").arg(Commons.I18n.formatNumber(root.sun?.kind === "midnightSun" ? 24 : 0))
        font.pixelSize: piece.size
        font.family: face.status === FontLoader.Ready ? face.font.family : Style.font.family
        font.styleName: face.status === FontLoader.Ready ? face.font.styleName : ""
        color: piece.ink
      }
      Text {
        anchors.horizontalCenter: parent.horizontalCenter
        visible: piece.normal
        text: "☀"
        font: rise.font
        color: piece.ink
      }
      Text {
        id: set
        anchors.right: parent.right
        textFormat: Text.PlainText
        text: piece.normal ? "↓ " + piece.time(root.sun.setMs) : ""
        font: rise.font
        color: piece.ink
      }

      Rectangle {
        width: parent.width
        height: Math.max(2, Math.round(piece.size * 0.18))
        y: rise.height + Math.round(piece.size * 0.45)
        radius: height / 2
        color: Util.alpha(piece.ink, piece.ink.a * 0.2)
        Repeater {
          model: root.spans
          Rectangle {
            required property var modelData
            x: parent.width * modelData.x0
            width: parent.width * (modelData.x1 - modelData.x0)
            height: parent.height
            radius: parent.radius
            color: Util.alpha(piece.ink, piece.ink.a * 0.8)
          }
        }
        Rectangle {
          x: parent.width * root.progress - width / 2
          anchors.verticalCenter: parent.verticalCenter
          width: Math.round(piece.size * 0.55)
          height: width
          radius: width / 2
          color: piece.ink
        }
      }
    }
  }
}
