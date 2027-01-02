// What every built-in effect shares: its place in the lower-right corner, the
// mist behind it, growing in and fading out, the × to stop, and the click
// that opens Omi's menu. An effect says how big it is and draws itself.
import QtQuick
import Quickshell
import qs.Commons
import qs.Commons as Commons
import qs.plugins.voice.effects

Item {
  id: effect

  property var hud: null
  property int naturalWidth: 104
  property int naturalHeight: 104
  // How dense the mist is, and how far it reaches past the effect.
  property real mistPeak: 0.72
  property real mistWidth: 1.15
  property real mistHeight: 1.15
  // The middle of the ×, in the effect's own pixels.
  property point stopAt: Qt.point(naturalWidth - 16, -6)
  // function(ctx, hud, width, height)
  property var draw: null
  readonly property Item stopHitArea: stop
  readonly property Item openHitArea: stage

  readonly property real presence: hud ? hud.presence : 0
  readonly property color ink: hud ? hud.ink : Commons.Color.popups.text
  readonly property color mist: hud ? hud.mist : Commons.Color.background
  readonly property real stageScale: 0.96 + 0.04 * effect.presence

  readonly property real zoom: hud && hud.size > 0 ? hud.size / naturalWidth : 1
  readonly property real hair: Math.max(0.8, px(0.85))

  function px(n) {
    return Style.spaceReal(1) * n * zoom
  }

  function dot(ctx, x, y, radius) {
    ctx.beginPath()
    ctx.arc(x, y, radius, 0, 2 * Math.PI)
    ctx.fill()
  }

  Connections {
    target: effect.hud
    function onRepaintRequested() {
      glow.requestPaint()
    }
  }

  Item {
    id: stage
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    anchors.rightMargin: Style.space(12)
    anchors.bottomMargin: Style.space(10)
    width: Math.round(effect.px(effect.naturalWidth))
    height: Math.round(effect.px(effect.naturalHeight))
    opacity: effect.presence
    scale: effect.stageScale

    Mist {
      tint: effect.mist
      peak: effect.mistPeak
      anchors.centerIn: glow
      width: glow.width * effect.mistWidth
      height: glow.height * effect.mistHeight
    }

    Canvas {
      id: glow
      anchors.fill: parent
      onPaint: {
        if (!effect.hud || !effect.draw) return
        var ctx = getContext("2d")
        ctx.reset()
        ctx.clearRect(0, 0, width, height)
        effect.draw(ctx, effect.hud, width, height)
      }
    }

    MouseArea {
      anchors.fill: parent
      acceptedButtons: Qt.LeftButton | Qt.RightButton
      cursorShape: Qt.PointingHandCursor
      onClicked: if (effect.hud) effect.hud.toggleMenu()
    }

    // Shown across from the × while the voice is muted.
    Rectangle {
      visible: !!effect.hud && effect.hud.muted
      x: Math.round(effect.px(effect.naturalWidth - effect.stopAt.x) - width / 2)
      y: Math.min(stage.height - height, Math.round(effect.px(effect.naturalHeight - effect.stopAt.y) - height / 2))
      width: Commons.Style.space(18)
      height: Commons.Style.space(18)
      radius: width / 2
      color: Commons.Color.popups.background
      border.color: Commons.Color.accent
      border.width: Math.max(1, Commons.Style.spacing.hairline)

      Text {
        anchors.centerIn: parent
        textFormat: Text.PlainText
        text: "\udb81\udf5f"
        font.family: Commons.Style.font.family
        font.pixelSize: Commons.Style.font.caption
        color: Commons.Color.accent
      }
    }

    // Seen once it is pointed at.
    Item {
      id: stop
      x: Math.round(effect.px(effect.stopAt.x) - width / 2)
      y: Math.round(effect.px(effect.stopAt.y) - height / 2)
      width: Style.space(20)
      height: Style.space(20)
      opacity: stopMouse.containsMouse ? 1 : 0

      Rectangle {
        anchors.fill: parent
        radius: width / 2
        color: Util.alpha(effect.ink, 0.14)
      }

      Text {
        textFormat: Text.PlainText
        anchors.centerIn: parent
        text: "×"
        font.family: Style.font.family
        font.pixelSize: Style.font.body
        color: effect.ink
        style: Text.Outline
        styleColor: Util.alpha(effect.mist, 0.4)
      }

      MouseArea {
        id: stopMouse
        anchors.fill: parent
        scale: 1 / effect.stageScale
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: Quickshell.execDetached(["omarchy-voice", "stop"])
      }
    }
  }
}
