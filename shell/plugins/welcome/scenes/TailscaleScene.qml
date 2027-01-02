import QtQuick
import qs.Commons
import qs.Commons as Commons

// Tailscale explained visually: This computer inside your Home zone linked
// directly through the home wall to your Phone and Laptop Anywhere — encrypted
// links with lock badges carrying files and terminal access without router setup.
Desk {
  id: root

  property bool connected: true
  property real turn: 0
  property real connectMix: connected ? 1 : 0

  // Under reduced motion, chips park statically at 0.35 and 0.65 along their
  // links so toggling animations off never freezes mid-transition.
  readonly property real phase: Style.reduceMotion ? 0.35 : turn

  Behavior on connectMix {
    NumberAnimation {
      duration: Style.duration(220)
      easing.type: Easing.Bezier
      easing.bezierCurve: Style.easeOut
    }
  }

  readonly property var devices: [
    { glyph: "\u{f108}", caption: Commons.I18n.t("welcome.tailscaleThisComputer"), x: 0.20, y: 0.55, above: false },
    { glyph: "\u{f10b}", caption: Commons.I18n.t("welcome.tailscalePhone"),        x: 0.74, y: 0.30, above: true  },
    { glyph: "\u{f109}", caption: Commons.I18n.t("welcome.tailscaleLaptop"),       x: 0.80, y: 0.74, above: false }
  ]

  // Two links cross straight through the Home wall; the third joins Phone and Laptop.
  readonly property var links: [
    [0, 1],
    [0, 2],
    [1, 2]
  ]

  // Payload chips: file from computer -> phone; terminal from laptop -> computer.
  readonly property var payloads: [
    { from: 0, to: 1, glyph: "\u{f15b}", offset: 0.0, rest: 0.35 },
    { from: 2, to: 0, glyph: "\u{f489}", offset: 0.5, rest: 0.65 }
  ]

  function place(index) {
    return Qt.point(devices[index].x * stage.width, devices[index].y * stage.height)
  }

  function midpoint(edgeIndex) {
    var a = place(links[edgeIndex][0])
    var b = place(links[edgeIndex][1])
    return Qt.point((a.x + b.x) / 2, (a.y + b.y) / 2)
  }

  // Subtle arrival highlight when a payload reaches device `index`.
  function arrival(index) {
    if (!connected || Style.reduceMotion) return 0
    for (var i = 0; i < payloads.length; i++) {
      if (payloads[i].to !== index) continue
      var along = (turn + payloads[i].offset) % 1
      if (along > 0.82) return (along - 0.82) / 0.18
      if (along < 0.12) return 1 - along / 0.12
    }
    return 0
  }

  NumberAnimation on turn {
    from: 0
    to: 1
    duration: Style.duration(3200)
    loops: Animation.Infinite
    running: root.visible && root.connected && !Style.reduceMotion
  }

  // Left-third "Home" hairline zone — encrypted links pass straight through its
  // right wall to show direct access with no port forwarding or router setup.
  Rectangle {
    id: homeZone
    x: Style.space(10)
    y: Style.space(8)
    width: Math.max(Style.space(124), parent.width * 0.34)
    height: parent.height - Style.space(16)
    radius: Style.cornerRadius
    color: Util.alpha(root.foreground, 0.03)
    border.width: Style.spacing.hairline
    border.color: Util.alpha(root.foreground, 0.22)

    Text {
      textFormat: Text.PlainText
      text: Commons.I18n.t("welcome.tailscaleHome")
      color: Util.alpha(root.foreground, 0.48)
      font.family: Style.font.menuFamily
      font.pixelSize: Style.font.caption
      anchors.top: parent.top
      anchors.left: parent.left
      anchors.topMargin: Style.space(7)
      anchors.leftMargin: Style.space(10)
    }
  }

  // Right-side "Anywhere" caption.
  Text {
    textFormat: Text.PlainText
    text: Commons.I18n.t("welcome.tailscaleAnywhere")
    color: Util.alpha(root.foreground, 0.48)
    font.family: Style.font.menuFamily
    font.pixelSize: Style.font.caption
    anchors.top: parent.top
    anchors.right: parent.right
    anchors.topMargin: Style.space(15)
    anchors.rightMargin: Style.space(14)
  }

  // Anti-aliased links crossing cleanly through the Home wall.
  Canvas {
    id: meshCanvas
    anchors.fill: parent

    readonly property real mix: root.connectMix
    onMixChanged: requestPaint()
    onWidthChanged: requestPaint()
    onHeightChanged: requestPaint()

    Connections {
      target: root
      function onAccentChanged() { meshCanvas.requestPaint() }
      function onForegroundChanged() { meshCanvas.requestPaint() }
    }

    onPaint: {
      var ctx = getContext("2d")
      ctx.clearRect(0, 0, width, height)
      if (width <= 0 || height <= 0) return

      function drawEdges() {
        ctx.beginPath()
        for (var i = 0; i < root.links.length; i++) {
          var a = root.place(root.links[i][0])
          var b = root.place(root.links[i][1])
          ctx.moveTo(a.x, a.y)
          ctx.lineTo(b.x, b.y)
        }
        ctx.stroke()
      }

      if (mix < 0.99) {
        ctx.save()
        ctx.strokeStyle = Util.alpha(root.foreground, 0.22 * (1 - mix)).toString()
        ctx.lineWidth = Math.max(1, Style.space(1.25))
        ctx.setLineDash([Style.space(4), Style.space(5)])
        drawEdges()
        ctx.restore()
      }

      if (mix > 0.01) {
        ctx.save()
        ctx.lineCap = "round"
        ctx.strokeStyle = Util.alpha(root.accent, 0.15 * mix).toString()
        ctx.lineWidth = Style.space(4)
        drawEdges()

        ctx.strokeStyle = Util.alpha(root.accent, 0.72 * mix).toString()
        ctx.lineWidth = Math.max(1, Style.space(1.5))
        drawEdges()
        ctx.restore()
      }
    }
  }

  // Small lock badges at the midpoint of each encrypted link.
  Repeater {
    model: root.links.length

    Rectangle {
      required property int index
      readonly property point mid: root.midpoint(index)

      width: Style.space(18)
      height: width
      radius: Style.cornerRadius > 0 ? width / 2 : 0
      x: Math.round(mid.x - width / 2)
      y: Math.round(mid.y - height / 2)
      color: Commons.Color.menu.background
      border.width: Style.spacing.hairline
      border.color: Util.alpha(root.accent, 0.55)
      opacity: root.connectMix
      visible: opacity > 0.01

      Text {
        textFormat: Text.PlainText
        text: "\u{f023}"
        color: root.accent
        font.family: Style.font.menuFamily
        font.pixelSize: Style.space(9)
        anchors.centerIn: parent
      }
    }
  }

  // Payload chips (file -> phone, terminal -> computer), parked under reduced motion.
  Repeater {
    model: root.payloads

    Rectangle {
      required property var modelData
      readonly property point from: root.place(modelData.from)
      readonly property point to: root.place(modelData.to)
      readonly property real along: Style.reduceMotion ? modelData.rest : ((root.phase + modelData.offset) % 1)
      readonly property real travel: Style.reduceMotion ? modelData.rest : (0.14 + along * 0.72)

      visible: root.connected
      width: Style.space(20)
      height: width
      radius: Style.cornerRadius > 0 ? Style.space(4) : 0
      x: Math.round(from.x + (to.x - from.x) * travel - width / 2)
      y: Math.round(from.y + (to.y - from.y) * travel - height / 2)
      color: Commons.Color.menu.background
      border.width: Style.spacing.hairline
      border.color: root.accent
      opacity: Style.reduceMotion ? 0.95 : Math.sin(Math.PI * along)

      Text {
        textFormat: Text.PlainText
        text: modelData.glyph
        color: root.accent
        font.family: Style.font.menuFamily
        font.pixelSize: Style.space(10)
        anchors.centerIn: parent
      }
    }
  }

  // Labelled device tiles (This computer, Phone, Laptop).
  Repeater {
    model: root.devices

    Item {
      required property int index
      required property var modelData
      readonly property real pulse: root.arrival(index)
      readonly property bool isSelf: index === 0
      readonly property point center: root.place(index)

      width: Style.space(46)
      height: Style.space(34)
      x: Math.round(center.x - width / 2)
      y: Math.round(center.y - height / 2)

      Rectangle {
        id: tile
        anchors.fill: parent
        color: Commons.Color.menu.background
        radius: Style.cornerRadius
        border.width: (root.connected || isSelf) ? Math.max(1, Style.space(1.5)) : Style.spacing.hairline
        border.color: root.connected ? root.accent
          : isSelf ? Util.alpha(root.accent, 0.55)
          : Util.alpha(root.foreground, 0.28)

        Behavior on border.color { ColorAnimation { duration: Style.duration(180) } }

        Rectangle {
          anchors.fill: parent
          anchors.margins: tile.border.width
          radius: Math.max(0, tile.radius - 1)
          color: Util.alpha(root.accent, root.connected ? 0.06 + 0.14 * pulse : 0)
        }

        Text {
          textFormat: Text.PlainText
          text: modelData.glyph
          color: root.connected ? root.accent : Util.alpha(root.foreground, isSelf ? 0.72 : 0.45)
          font.family: Style.font.menuFamily
          font.pixelSize: Style.space(16)
          anchors.centerIn: parent
          Behavior on color { ColorAnimation { duration: Style.duration(180) } }
        }
      }

      Text {
        textFormat: Text.PlainText
        text: modelData.caption
        color: root.connected ? Util.alpha(root.foreground, 0.82) : Util.alpha(root.foreground, 0.46)
        font.family: Style.font.menuFamily
        font.pixelSize: Style.font.caption
        anchors.top: modelData.above ? undefined : tile.bottom
        anchors.topMargin: Style.space(4)
        anchors.bottom: modelData.above ? tile.top : undefined
        anchors.bottomMargin: Style.space(4)
        anchors.horizontalCenter: parent.horizontalCenter
        Behavior on color { ColorAnimation { duration: Style.duration(180) } }
      }
    }
  }
}
