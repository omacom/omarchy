// Omarchy Voice Effect · Harmonic Ribbons
//
// Four subtle ribbons of light floating in the lower-right corner, pinched to
// nothing at both ends so they start and stop nowhere. They lie together as
// one slow-breathing thread while listening, plait into a braid while
// thinking, and open into quiet vocal peaks while speaking.
import QtQuick
import Quickshell
import qs.Commons
import qs.Commons as Commons
import qs.plugins.voice.effects

Item {
  id: effect

  property var hud: null
  readonly property Item stopHitArea: stopHitAreaItem

  readonly property bool opened: hud ? hud.opened : false
  readonly property real presence: hud ? hud.presence : 0
  readonly property bool hasCaption: hud ? hud.hasCaption : false
  readonly property bool captionIsReply: hud ? hud.captionIsReply : false
  readonly property int bgTasks: hud ? hud.bgTasks : 0
  readonly property string label: hud ? hud.label : ""
  readonly property string taskTag: hud ? hud.taskTag : ""
  readonly property string caption: hud ? hud.caption : ""
  readonly property color phaseColor: hud ? hud.phaseColor : Commons.Color.accent
  readonly property color ink: hud ? hud.ink : Commons.Color.popups.text
  readonly property color mist: hud ? hud.mist : Commons.Color.background

  readonly property int ribbonWidth: Style.space(220)
  readonly property int ribbonHeight: Style.space(62)
  readonly property int wordsWidth: Style.space(300)
  readonly property int stopSize: Style.space(20)
  readonly property real tracking: Style.spaceReal(1.2)
  readonly property real stageScale: 0.96 + 0.04 * effect.presence
  readonly property real captionLift: effect.hasCaption ? (captionText.contentHeight + Style.space(6)) : 0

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
    anchors.rightMargin: Style.space(18)
    anchors.bottomMargin: Style.space(14)
    width: Math.min(parent.width - Style.space(36), Style.space(340))
    height: Style.space(210)
    // Subtle grow-and-fade from the ribbons center, driven by the HUD's presence.
    opacity: effect.presence
    transform: Scale {
      origin.x: glow.x + glow.width / 2
      origin.y: glow.y + glow.height / 2
      xScale: effect.stageScale
      yScale: effect.stageScale
    }

    // ── Mist ───────────────────────────────────────────────────────────────
    Mist {
      tint: effect.mist
      peak: 0.7
      anchors.centerIn: glow
      width: glow.width * 1.25
      height: glow.height * 1.9
    }

    Mist {
      tint: effect.mist
      peak: 0.58
      anchors.centerIn: kicker
      width: kicker.width + Style.space(80)
      height: kicker.height + Style.space(40)
    }

    Mist {
      tint: effect.mist
      peak: 0.78
      anchors.centerIn: captionText
      width: captionText.contentWidth + Style.space(110)
      height: captionText.contentHeight + Style.space(76)
      opacity: captionText.opacity
    }

    // ── Ribbons ────────────────────────────────────────────────────────────
    Canvas {
      id: glow
      anchors.right: parent.right
      anchors.bottom: parent.bottom
      anchors.bottomMargin: Math.round(effect.captionLift)
      width: Math.min(effect.ribbonWidth, stage.width)
      height: effect.ribbonHeight

      Behavior on anchors.bottomMargin {
        enabled: effect.opened
        NumberAnimation {
          duration: Style.duration(200)
          easing.type: Easing.Bezier
          easing.bezierCurve: Style.easeOut
        }
      }

      readonly property real stride: Math.max(2, Style.space(3))
      readonly property real hair: Math.max(0.8, Style.spaceReal(0.9))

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
        var syllable = 0.72 + 0.28 * Math.sin(turn * 11) * Math.sin(turn * 3 + 1.0)
        // The user's voice while listening: the ribbons carry it as a wave, newest
        // at the middle and travelling out to both ends as it fades.
        var V = L * h.voiceLevel
        var energy = R * 0.38 + L * (0.55 + 0.18 * breath) + T * 0.68 + S * (0.78 + 0.18 * syllable) + 0.2 * V
        ctx.globalCompositeOperation = h.lightBlend
        var mid = ht / 2
        var full = 2 * Math.PI

        // Soft air around the ribbons, tightly contained.
        ctx.save()
        ctx.translate(w / 2, mid)
        ctx.scale(1, 0.72 * ht / w)
        var air = ctx.createRadialGradient(0, 0, 0, 0, 0, w / 2)
        air.addColorStop(0.0, Util.alpha(h.phaseColor, 0.34 * energy))
        air.addColorStop(0.35, Util.alpha(h.phaseColor, 0.18 * energy))
        air.addColorStop(0.68, Util.alpha(h.glowCool, 0.07 * energy))
        air.addColorStop(1.0, Util.alpha(h.glowWarm, 0.0))
        ctx.fillStyle = air
        ctx.fillRect(-w / 2, -w / 2, w, w)
        ctx.restore()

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
            var calm = (0.14 + 0.09 * breath) * Math.sin(u * full * 1.25 + turn * 2 + r * 0.7)
              + 0.05 * Math.sin(u * full * 3 - turn * 3 + r * 1.9)
            var braid = r < 3
              ? 0.48 * Math.sin(u * full * 2 - turn * 6 + r * full / 3)
              : 0.16 * Math.sin(u * full * 4 - turn * 12)
            var voice = share[r] * (0.68 * Math.sin(u * full * (1.5 + r * 0.5) + turn * (7 + 2 * r) + r)
              + 0.28 * Math.sin(u * full * (4 + r) - turn * (13 + r) + r * 2.0)) * stress * syllable
            ys.push(mid + mid * 0.9 * glow.taper(u) * (R * still + L * calm + T * braid + S * voice))
          }

          var along = ctx.createLinearGradient(0, 0, w, 0)
          along.addColorStop(0.0, Util.alpha(tone, 0.0))
          along.addColorStop(0.18, Util.alpha(tone, 0.58))
          along.addColorStop(0.5, Util.alpha(Qt.lighter(tone, 1.15), 1.0))
          along.addColorStop(0.82, Util.alpha(tone, 0.58))
          along.addColorStop(1.0, Util.alpha(tone, 0.0))

          ctx.beginPath()
          ctx.moveTo(0, mid)
          for (var p = 0; p < ys.length; p++) ctx.lineTo(p * glow.stride, ys[p])
          ctx.lineTo(w, mid)
          ctx.closePath()
          ctx.fillStyle = along
          ctx.globalAlpha = r < 3 ? 0.1 + 0.1 * S + 0.05 * T : 0.0
          if (ctx.globalAlpha > 0) ctx.fill()

          ctx.beginPath()
          ctx.moveTo(0, ys[0])
          for (var q = 1; q < ys.length; q++) ctx.lineTo(q * glow.stride, ys[q])
          ctx.strokeStyle = along
          var sleeves = r < 3 ? [[10, 0.08], [4.5, 0.2], [1.4, 0.92]] : [[6, 0.12], [2.6, 0.34], [1.1, 1.0]]
          for (var i = 0; i < sleeves.length; i++) {
            ctx.lineWidth = glow.hair * sleeves[i][0]
            ctx.globalAlpha = sleeves[i][1] * (0.55 + 0.45 * energy)
            ctx.stroke()
          }
        }

        // Listening: a row of bars along the middle meters the user's voice,
        // the newest sound at the centre travelling out to both ends as it
        // fades. Unlike speaking, which moves the ribbons, the bars carry it.
        if (L > 0.01) {
          var bars = 21
          var gap = w / (bars + 1)
          ctx.lineCap = "round"
          ctx.lineWidth = glow.hair * 1.8
          for (var b = 0; b < bars; b++) {
            var bx = gap * (b + 1)
            var fromMiddle = Math.abs(b - (bars - 1) / 2) / ((bars - 1) / 2)
            var heard = h.voiceAt(fromMiddle)
            var half = glow.hair * 0.4 + mid * 0.62 * heard * glow.taper(bx / w)
            ctx.strokeStyle = heard > 0.45 ? h.glowCore : h.phaseColor
            // At rest the bars are barely there; only speech draws them out.
            ctx.globalAlpha = L * (0.08 + 0.92 * Math.min(1, heard * 1.6))
            ctx.beginPath()
            ctx.moveTo(bx, mid - half)
            ctx.lineTo(bx, mid + half)
            ctx.stroke()
          }
        }
      }
    }

    // ── Phase, background tasks, stop ──────────────────────────────────────
    Row {
      id: kicker
      anchors.right: glow.right
      anchors.rightMargin: Style.space(6)
      anchors.bottom: glow.top
      anchors.bottomMargin: -Style.space(4)
      spacing: Style.space(8)

      Text {
        id: phaseLabel
        textFormat: Text.PlainText
        anchors.verticalCenter: parent.verticalCenter
        text: effect.label
        font.family: Style.font.family
        font.pixelSize: Style.font.caption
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
        width: Math.min(implicitWidth, effect.wordsWidth)
        elide: Text.ElideRight
        font.family: Style.font.family
        font.pixelSize: Style.font.caption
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
        id: stopHitAreaItem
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
          font.pixelSize: Style.font.body
          color: stopMouse.containsMouse ? effect.ink : Util.alpha(effect.ink, 0.6)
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

    // ── Words ──────────────────────────────────────────────────────────────
    Text {
      id: captionText
      textFormat: Text.PlainText
      anchors.right: parent.right
      anchors.rightMargin: Style.space(6)
      anchors.bottom: parent.bottom
      anchors.bottomMargin: Style.space(4)
      width: Math.min(effect.wordsWidth, stage.width - Style.space(12))
      horizontalAlignment: Text.AlignRight
      wrapMode: Text.Wrap
      maximumLineCount: 6
      elide: Text.ElideRight
      text: effect.caption
      font.family: Style.font.family
      font.pixelSize: Style.font.body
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
