import QtQuick
import QtQuick.Shapes

// The Omarchy wordmark from logo.svg, shaded into five horizontal bands from
// the theme's accent to match the shutdown icon (omarchy-theme-logo-colors).
// Two thirds of the SVG's size puts its 15-unit pixels on a 10px grid (81x19),
// about the 800px width of Plymouth's logo.png.
//
// With the optional Omarchy.Ttfx module (native/ttfx-qml) installed, TTFX plays
// the wordmark instead (AnimatedLogo.qml). Without the module, or with an
// effect it can't start, the shape shows.
Item {
  id: logo

  property color color
  // For TTFX: what the logo is drawn on, error glitch color, and splash phase.
  property color background: "black"
  property color errorColor: "#ff4057"
  property string phase: "splash"
  property bool failed: false
  readonly property bool ttfxReady: animated.status === Loader.Ready && !!animated.item && animated.item.ready
  signal reverseFinished()

  width: 810
  height: 190

  readonly property string wordmarkPath: "M720 120h-15v15h-14.998v14.999l-60.002.001v15.002l90-.002v.002h.002l-.002 89.998h-15v15h-13v15h-17v-89.998h-45v90l-45-.002v-89.998h-14.998v-30h14.998v-15.002h-14.998v-30.001h14.998v-75h15v-14.997h15v-15.002h105.002zm-90-.001h45v-74.997h-45z M105 30.002h15v14.997h15v180.001h-15v15h-15v15.002h-75v-15.002h-15v-15h-15v-180.001h15v-14.997h15v-15.002h75zm-60 194.998h45v-179.998h-45z M300 15h60v15h15v14.999h15v180.001h-15v15h-15v15h-15l-.004-209.998h-44.994v-.002h-.002v210.002h-45v-210h-44.998v179.997h-.002v30.003h-15v-15.002h-15v-15h-14.998v-180.001h14.998v-14.999h15v-15h60v-15h45z M555 225h-15v15h-15v15h-15v-105.001l-44.998.001v105.002h-45.002v-105.002h-15v-30.001h15v-75h15.002v-14.997h15v-15.002h105zm-89.998-105.001h44.998v-74.997h-44.998z M885 75h-15v15h-15v15h-15v-59.998h-45v179.998h45v-59.998h15v14.997h15v15.001h15v30h-15v15h-15v15.002l-105-.002v-210.001h14.998v-14.997h15.002v-15.002h105z M960 119.999h45v-104.999h15v15h15v14.999h15v75.001h15v15h-15v90h-15v15h-15v15h-15v-105h-45v105.002l-45-.002v-105h-30v-15h15v-15.001h15v-75h15v-14.997h15v-15.002h15z M1125 119.999h45v-104.999h15v15h15v15h15v180h-15v15h-15v15.002l-75-.002v-15h-15v-15h-15v-45.001h15v-14.997-.002h30v60h45v-75h-90v-105.001h15v-14.997h15v-15.002h15z"

  // Same five-step lightness and saturation curve as omarchy-theme-logo-colors,
  // mapped onto the wordmark's 19-row pixel grid (rows 0..4, 5..6, 7..10, 11..13, 14..18).
  readonly property var bands: {
    const h = color.hslHue < 0 ? 0 : color.hslHue
    const l = color.hslLightness
    const s = color.hslSaturation
    const mid = Math.max(0.45, Math.min(0.72, l))
    const l0 = Math.min(0.92, mid + (1 - mid) * 0.62)
    const l1 = Math.min(0.84, mid + (1 - mid) * 0.30)
    const l3 = Math.max(0.28, mid * 0.66)
    const l4 = Math.max(0.18, mid * 0.38)
    return [
      { start: 0, end: 5, color: Qt.hsla(h, s, l0, 1) },
      { start: 5, end: 7, color: Qt.hsla(h, s, l1, 1) },
      { start: 7, end: 11, color: Qt.hsla(h, s, mid, 1) },
      { start: 11, end: 14, color: Qt.hsla(h, s * 0.65, l3, 1) },
      { start: 14, end: 19, color: Qt.hsla(h, s * 0.50, l4, 1) }
    ]
  }

  Loader {
    id: animated
    anchors.centerIn: parent
    // TTFX's grid: 162 by 20 cells, each 0.51 as wide as it is tall.
    width: parent.width
    height: Math.round(parent.width * 20 / (162 * 0.51))
    Component.onCompleted: setSource("AnimatedLogo.qml", { host: logo })
  }

  Item {
    anchors.fill: parent
    visible: !(animated.status === Loader.Ready && animated.item.ready)

    Repeater {
      model: logo.bands

      Item {
        required property var modelData

        x: 0
        y: logo.height * modelData.start / 19
        width: logo.width
        height: logo.height * modelData.end / 19 - y
        clip: true

        Shape {
          y: -parent.y
          width: logo.width
          height: logo.height

          ShapePath {
            fillColor: modelData.color
            strokeColor: "transparent"
            fillRule: ShapePath.OddEvenFill
            scale: Qt.size(logo.width / 1215, logo.height / 285)

            PathSvg {
              path: logo.wordmarkPath
            }
          }
        }
      }
    }
  }
}
