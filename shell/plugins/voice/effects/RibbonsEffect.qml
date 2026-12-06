// Omarchy Voice Effect · Harmonic Ribbons
//
// Four ribbons of light hung in open air above the bottom edge, pinched to
// nothing at both ends so they start and stop nowhere. They lie together as
// one slow-breathing thread while listening, plait into a braid while
// thinking, and open into vocal peaks while speaking.
import QtQuick
import Quickshell
import qs.Commons
import qs.Commons as Commons
import qs.plugins.voice.effects

Item {
  id: effect

  property var hud: null
  readonly property Item stopHitArea: stopHitArea

  readonly property bool opened: hud ? hud.opened : false
  readonly property bool hasCaption: hud ? hud.hasCaption : false
  readonly property bool captionIsReply: hud ? hud.captionIsReply : false
  readonly property int bgTasks: hud ? hud.bgTasks : 0
  readonly property string label: hud ? hud.label : ""
  readonly property string taskTag: hud ? hud.taskTag : ""
  readonly property string caption: hud ? hud.caption : ""
  readonly property color phaseColor: hud ? hud.phaseColor : Commons.Color.accent
  readonly property color ink: hud ? hud.ink : Commons.Color.popups.text
  readonly property color mist: hud ? hud.mist : Commons.Color.background

  readonly property int ribbonWidth: Style.space(560)
  readonly property int ribbonHeight: Style.space(180)
  readonly property int wordsWidth: Style.space(520)
  readonly property int stopSize: Style.space(22)
  readonly property real tracking: Style.spaceReal(1.6)

  Connections {
    target: effect.hud
    function onRepaintRequested() {
      glow.requestPaint()
    }
  }

  Item {
    id: stage
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.bottom: parent.bottom
    width: Math.min(parent.width, Style.space(780))
    height: Style.space(400)
    transformOrigin: Item.Bottom
    opacity: effect.opened ? 1 : 0
    scale: effect.opened ? 1.0 : 0.97

    Behavior on opacity {
      NumberAnimation {
        duration: effect.opened ? Style.duration(220) : Style.duration(140)
        easing.type: Easing.OutCubic
      }
    }

    Behavior on scale {
      NumberAnimation {
        duration: effect.opened ? Style.duration(220) : Style.duration(140)
        easing.type: Easing.Bezier
        easing.bezierCurve: Style.easeOut
      }
    }

    // ── Mist ───────────────────────────────────────────────────────────────
    Mist {
      tint: effect.mist
      peak: 0.8
      anchors.centerIn: glow
      width: glow.width * 1.25
      height: glow.height * 1.9
    }

    Mist {
      tint: effect.mist
      peak: 0.6
      anchors.centerIn: kicker
      width: kicker.width + Style.space(150)
      height: kicker.height + Style.space(70)
    }

    Mist {
      tint: effect.mist
      peak: 0.8
      anchors.centerIn: captionText
      width: captionText.contentWidth + Style.space(240)
      height: captionText.contentHeight + Style.space(150)
      opacity: captionText.opacity
    }

    // ── Ribbons ────────────────────────────────────────────────────────────
    Canvas {
      id: glow
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.bottom: parent.bottom
      anchors.bottomMargin: Style.space(112)
      width: Math.min(effect.ribbonWidth, stage.width - Style.space(24))
      height: effect.ribbonHeight

      readonly property real stride: Math.max(3, Style.space(4))
      readonly property real hair: Math.max(1, Style.spaceReal(1.2))

      function taper(u) {
        var s = Math.sin(Math.PI * Math.max(0.0, Math.min(1.0, u)))
        return s * s
      }

      onPaint: {
        var h = effect.hud
        if (!h) return
        var ctx = getContext("2d")
        ctx.reset()
        ctx.clearRect(0, 0, width, height)
        var w = width
        var ht = height
        var turn = h.turn
        var L = h.listening
        var T = h.thinking
        var S = h.speaking
        var R = h.resting
        var breath = 0.5 + 0.5 * Math.sin(turn * 4)
        // Speech comes in stressed and unstressed syllables, not a steady hum.
        var syllable = 0.72 + 0.28 * Math.sin(turn * 11) * Math.sin(turn * 3 + 1.0)
        var energy = R * 0.4 + L * (0.6 + 0.2 * breath) + T * 0.7 + S * (0.82 + 0.18 * syllable)
        ctx.globalCompositeOperation = h.lightBlend
        var mid = ht / 2
        var full = 2 * Math.PI

        // The air around the ribbons, lit by them.
        ctx.save()
        ctx.translate(w / 2, mid)
        ctx.scale(1, 0.8 * ht / w)
        var air = ctx.createRadialGradient(0, 0, 0, 0, 0, w / 2)
        air.addColorStop(0.0, Util.alpha(h.phaseColor, 0.4 * energy))
        air.addColorStop(0.3, Util.alpha(h.phaseColor, 0.24 * energy))
        air.addColorStop(0.6, Util.alpha(h.glowCool, 0.1 * energy))
        air.addColorStop(0.85, Util.alpha(h.glowWarm, 0.02 * energy))
        air.addColorStop(1.0, Util.alpha(h.glowWarm, 0.0))
        ctx.fillStyle = air
        ctx.fillRect(-w / 2, -w / 2, w, w)
        ctx.restore()

        // Three ribbons of colour and a core of the brightest light, widest first.
        var tones = [h.glowCool, h.glowWarm, h.phaseColor, h.glowCore]
        var share = [1.0, 0.84, 0.66, 0.4]
        ctx.lineJoin = "round"
        ctx.lineCap = "round"
        for (var r = 0; r < 4; r++) {
          var tone = tones[r]
          var stress = 0.74 + 0.26 * Math.sin(turn * (9 + r) + r * 1.7)
          var ys = []
          for (var x = 0; x <= w; x += glow.stride) {
            var u = x / w
            var still = 0.06 * Math.sin(u * full + r * 1.3)
            var calm = (0.16 + 0.1 * breath) * Math.sin(u * full * 1.25 + turn * 2 + r * 0.7)
              + 0.05 * Math.sin(u * full * 3 - turn * 3 + r * 1.9)
            var braid = r < 3
              ? 0.52 * Math.sin(u * full * 2 - turn * 6 + r * full / 3)
              : 0.18 * Math.sin(u * full * 4 - turn * 12)
            var voice = share[r] * (0.7 * Math.sin(u * full * (1.5 + r * 0.5) + turn * (7 + 2 * r) + r)
              + 0.3 * Math.sin(u * full * (4 + r) - turn * (13 + r) + r * 2.0)) * stress * syllable
            ys.push(mid + mid * 0.94 * glow.taper(u) * (R * still + L * calm + T * braid + S * voice))
          }

          var along = ctx.createLinearGradient(0, 0, w, 0)
          along.addColorStop(0.0, Util.alpha(tone, 0.0))
          along.addColorStop(0.16, Util.alpha(tone, 0.6))
          along.addColorStop(0.5, Util.alpha(Qt.lighter(tone, 1.15), 1.0))
          along.addColorStop(0.84, Util.alpha(tone, 0.6))
          along.addColorStop(1.0, Util.alpha(tone, 0.0))

          // Body.
          ctx.beginPath()
          ctx.moveTo(0, mid)
          for (var p = 0; p < ys.length; p++) ctx.lineTo(p * glow.stride, ys[p])
          ctx.lineTo(w, mid)
          ctx.closePath()
          ctx.fillStyle = along
          ctx.globalAlpha = r < 3 ? 0.12 + 0.12 * S + 0.06 * T : 0.0
          if (ctx.globalAlpha > 0) ctx.fill()

          // Sleeve and filament.
          ctx.beginPath()
          ctx.moveTo(0, ys[0])
          for (var q = 1; q < ys.length; q++) ctx.lineTo(q * glow.stride, ys[q])
          ctx.strokeStyle = along
          var sleeves = r < 3 ? [[16, 0.09], [7, 0.22], [2, 0.95]] : [[9, 0.14], [4, 0.36], [1.6, 1.0]]
          for (var i = 0; i < sleeves.length; i++) {
            ctx.lineWidth = glow.hair * sleeves[i][0]
            ctx.globalAlpha = sleeves[i][1] * (0.55 + 0.45 * energy)
            ctx.stroke()
          }
        }
      }
    }

    // ── Phase, background tasks, stop ──────────────────────────────────────
    Row {
      id: kicker
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.bottom: glow.top
      anchors.bottomMargin: -Style.space(8)
      spacing: Style.space(10)

      Text {
        id: phaseLabel
        textFormat: Text.PlainText
        anchors.verticalCenter: parent.verticalCenter
        text: effect.label
        font.family: Style.font.family
        font.pixelSize: Style.font.bodySmall
        font.bold: true
        font.capitalization: Font.AllUppercase
        font.letterSpacing: effect.tracking
        color: effect.ink
        style: Text.Outline
        styleColor: Util.alpha(effect.mist, 0.5)
      }

      Text {
        id: taskText
        textFormat: Text.PlainText
        property string shown: ""
        readonly property string wanted: effect.taskTag
        onWantedChanged: if (wanted !== "") shown = wanted
        Component.onCompleted: shown = wanted
        anchors.verticalCenter: parent.verticalCenter
        text: shown
        font.family: Style.font.family
        font.pixelSize: Style.font.bodySmall
        color: effect.hud ? effect.hud.blend(effect.phaseColor, effect.ink, 0.4) : effect.phaseColor
        style: Text.Outline
        styleColor: Util.alpha(effect.mist, 0.5)
        opacity: effect.bgTasks > 0 ? 1 : 0
        visible: opacity > 0

        Behavior on opacity {
          NumberAnimation {
            duration: effect.bgTasks > 0 ? Style.duration(180) : Style.duration(90)
            easing.type: Easing.OutCubic
          }
        }
      }

      Item {
        id: stopHitArea
        anchors.verticalCenter: parent.verticalCenter
        width: effect.stopSize
        height: effect.stopSize

        Rectangle {
          anchors.fill: parent
          radius: width / 2
          color: Util.alpha(effect.ink, 0.14)
          opacity: stopMouse.containsMouse ? 1 : 0
        }

        Text {
          textFormat: Text.PlainText
          anchors.centerIn: parent
          text: "×"
          font.family: Style.font.family
          font.pixelSize: Style.font.title
          color: stopMouse.containsMouse ? effect.ink : Util.alpha(effect.ink, 0.62)
          style: Text.Outline
          styleColor: Util.alpha(effect.mist, 0.4)
        }

        MouseArea {
          id: stopMouse
          anchors.fill: parent
          hoverEnabled: true
          cursorShape: Qt.PointingHandCursor
          onClicked: Quickshell.execDetached(["omarchy-voice", "stop"])
        }
      }
    }

    // ── Words ──────────────────────────────────────────────────────────────
    Text {
      id: captionText
      textFormat: Text.PlainText
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.top: glow.bottom
      anchors.topMargin: -Style.space(4)
      width: Math.min(effect.wordsWidth, stage.width - Style.space(48))
      horizontalAlignment: Text.AlignHCenter
      wrapMode: Text.Wrap
      maximumLineCount: 3
      elide: Text.ElideRight
      text: effect.caption
      font.family: Style.font.family
      font.pixelSize: Style.font.heading
      lineHeight: 1.25
      color: effect.captionIsReply ? effect.ink : Util.alpha(effect.ink, 0.82)
      style: Text.Outline
      styleColor: Util.alpha(effect.mist, 0.55)
      opacity: effect.hasCaption ? 1 : 0

      Behavior on opacity {
        NumberAnimation {
          duration: effect.hasCaption ? Style.duration(200) : Style.duration(90)
          easing.type: Easing.OutCubic
        }
      }
    }
  }
}
