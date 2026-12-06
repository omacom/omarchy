// Omarchy Voice Effect · Eclipse Halo
//
// A hollow ring of glowing light floating in the lower-right with a drifting
// two-tone corona and rising motes. It breathes while listening, sends a comet
// with sparks around the rim while thinking, and ripples organically while
// speaking.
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

  readonly property int haloSize: Style.space(250)
  readonly property int ringRadius: Style.space(44)
  readonly property int wordsWidth: Style.space(400)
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
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    width: Math.min(parent.width, Style.space(740))
    height: Style.space(300)
    transformOrigin: Item.BottomRight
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
      peak: 0.78
      anchors.centerIn: glow
      width: glow.width * 1.25
      height: glow.height * 1.25
    }

    Mist {
      id: wordsMist
      tint: effect.mist
      peak: 0.82
      readonly property real wide: Math.max(kicker.width, effect.hasCaption ? captionText.contentWidth : 0)
      readonly property real tall: kicker.height + (effect.hasCaption ? Style.space(8) + captionText.contentHeight : 0)
      anchors.right: kicker.right
      anchors.rightMargin: -Style.space(110)
      anchors.verticalCenter: glow.verticalCenter
      width: wide + Style.space(250)
      height: tall + Style.space(150)
    }

    // ── Ring ───────────────────────────────────────────────────────────────
    Canvas {
      id: glow
      anchors.right: parent.right
      anchors.bottom: parent.bottom
      anchors.rightMargin: Style.space(6)
      anchors.bottomMargin: Style.space(6)
      width: effect.haloSize
      height: effect.haloSize

      readonly property real hair: Math.max(1, Style.spaceReal(1.2))

      function dot(ctx, x, y, radius) {
        ctx.beginPath()
        ctx.arc(x, y, radius, 0, 2 * Math.PI)
        ctx.fill()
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
        var energy = R * 0.4 + L * (0.6 + 0.2 * breath) + T * 0.7 + S * (0.82 + 0.18 * syllable)
        var c = w / 2
        var r0 = effect.ringRadius
        var full = 2 * Math.PI

        // Soft mist inside the ring so it reads as hollow even over a bright window.
        ctx.globalCompositeOperation = "source-over"
        var moon = ctx.createRadialGradient(c, c, 0, c, c, r0 * 1.1)
        moon.addColorStop(0.0, Util.alpha(h.mist, 0.5))
        moon.addColorStop(0.75, Util.alpha(h.mist, 0.42))
        moon.addColorStop(1.0, Util.alpha(h.mist, 0.0))
        ctx.fillStyle = moon
        ctx.fillRect(c - r0 * 1.1, c - r0 * 1.1, r0 * 2.2, r0 * 2.2)
        ctx.globalCompositeOperation = h.lightBlend

        // Corona: dark inside the ring, brightest at the rim, thinning outward.
        var inner = r0 * 0.62
        var outer = Math.min(c, r0 * (2.3 + 0.35 * energy))
        var at = (r0 - inner) / (outer - inner)
        var corona = ctx.createRadialGradient(c, c, inner, c, c, outer)
        corona.addColorStop(0.0, Util.alpha(h.phaseColor, 0.0))
        corona.addColorStop(at * 0.6, Util.alpha(h.phaseColor, 0.1 * energy))
        corona.addColorStop(at, Util.alpha(h.phaseColor, 0.62 * energy))
        corona.addColorStop(at + (1 - at) * 0.18, Util.alpha(h.phaseColor, 0.36 * energy))
        corona.addColorStop(at + (1 - at) * 0.45, Util.alpha(h.glowCool, 0.15 * energy))
        corona.addColorStop(at + (1 - at) * 0.75, Util.alpha(h.glowCool, 0.04 * energy))
        corona.addColorStop(1.0, Util.alpha(h.glowCool, 0.0))
        ctx.fillStyle = corona
        ctx.fillRect(0, 0, w, ht)

        // Two drifting plumes, cool and warm, on opposite sides of the corona.
        var streamers = [[h.glowWarm, turn], [h.glowCool, turn + Math.PI]]
        for (var s = 0; s < 2; s++) {
          var sx = c + r0 * 0.95 * Math.cos(streamers[s][1])
          var sy = c + r0 * 0.95 * Math.sin(streamers[s][1])
          var plume = ctx.createRadialGradient(sx, sy, 0, sx, sy, r0 * 1.35)
          plume.addColorStop(0.0, Util.alpha(streamers[s][0], 0.46 * energy))
          plume.addColorStop(0.4, Util.alpha(streamers[s][0], 0.2 * energy))
          plume.addColorStop(0.75, Util.alpha(streamers[s][0], 0.05 * energy))
          plume.addColorStop(1.0, Util.alpha(streamers[s][0], 0.0))
          ctx.fillStyle = plume
          ctx.fillRect(sx - r0 * 1.35, sy - r0 * 1.35, r0 * 2.7, r0 * 2.7)
        }

        // The ring and its echo: together at rest, parting into ripples when speaking.
        ctx.lineJoin = "round"
        ctx.lineCap = "round"
        var sweep = turn
        var across = ctx.createLinearGradient(
          c - r0 * Math.cos(sweep), c - r0 * Math.sin(sweep),
          c + r0 * Math.cos(sweep), c + r0 * Math.sin(sweep)
        )
        across.addColorStop(0.0, Util.alpha(h.glowCool, 1.0))
        across.addColorStop(0.5, Util.alpha(h.glowCore, 1.0))
        across.addColorStop(1.0, Util.alpha(h.glowWarm, 1.0))
        var points = 120
        for (var ring = 1; ring >= 0; ring--) {
          ctx.beginPath()
          for (var k = 0; k <= points; k++) {
            var a = k / points * full
            var quiet = 0.012 * Math.sin(3 * a + turn * 2 + ring)
            var calm = 0.05 * (breath - 0.5) + 0.014 * Math.sin(2 * a - turn * 3 + ring * 1.4)
            var hum = 0.018 * Math.sin(5 * a - turn * 6 + ring * 2.0)
            var voice = (0.12 * Math.sin(3 * a + turn * 8 + ring * 1.7)
              + 0.075 * Math.sin(5 * a - turn * 13 + ring * 0.9)
              + 0.045 * Math.sin(9 * a + turn * 19 + ring * 2.6)) * syllable * (1.0 - 0.3 * ring)
            var rr = r0 * (1.0 + R * quiet + L * calm + T * hum + S * voice) + ring * glow.hair * (1.5 + 3.0 * S)
            if (k === 0) ctx.moveTo(c + rr * Math.cos(a), c + rr * Math.sin(a))
            else ctx.lineTo(c + rr * Math.cos(a), c + rr * Math.sin(a))
          }
          ctx.closePath()
          ctx.strokeStyle = across
          var sleeves = ring === 0 ? [[18, 0.09], [9, 0.2], [4, 0.45], [1.6, 1.0]] : [[7, 0.12], [1.3, 0.6]]
          for (var i = 0; i < sleeves.length; i++) {
            ctx.lineWidth = glow.hair * sleeves[i][0]
            ctx.globalAlpha = sleeves[i][1] * (0.5 + 0.5 * energy)
            ctx.stroke()
          }
        }

        // Thinking: a comet running the rim with sparks trailing behind it.
        if (T > 0.01) {
          var lead = turn * 6 - Math.PI / 2
          var segments = 16
          ctx.strokeStyle = Util.alpha(h.glowCore, 1.0)
          for (var g = 0; g < segments; g++) {
            var from = lead - 2.1 * (1 - g / segments)
            var to = lead - 2.1 * (1 - (g + 1) / segments)
            var f = (g + 1) / segments
            ctx.beginPath()
            ctx.arc(c, c, r0, from, to + 0.02, false)
            ctx.lineWidth = glow.hair * (1.0 + 3.2 * f)
            ctx.globalAlpha = T * f * f
            ctx.stroke()
          }
          var hx = c + r0 * Math.cos(lead)
          var hy = c + r0 * Math.sin(lead)
          var flare = r0 * 0.62
          var star = ctx.createRadialGradient(hx, hy, 0, hx, hy, flare)
          star.addColorStop(0.0, Util.alpha(h.glowCore, 1.0))
          star.addColorStop(0.14, Util.alpha(h.glowCore, 0.7))
          star.addColorStop(0.4, Util.alpha(h.phaseColor, 0.26))
          star.addColorStop(0.75, Util.alpha(h.glowCool, 0.05))
          star.addColorStop(1.0, Util.alpha(h.glowCool, 0.0))
          ctx.globalAlpha = T
          ctx.fillStyle = star
          ctx.fillRect(hx - flare, hy - flare, 2 * flare, 2 * flare)
          for (var e = 1; e <= 7; e++) {
            var ea = lead - 0.3 - e * 0.25
            var er = r0 + glow.hair * e * (1.6 + 1.2 * Math.sin(e * 2.1 + turn * 8))
            ctx.fillStyle = e % 2 ? h.glowCore : h.glowWarm
            ctx.globalAlpha = T * (1 - e / 8) * 0.9
            glow.dot(ctx, c + er * Math.cos(ea), c + er * Math.sin(ea), glow.hair * (2.0 - e * 0.18))
          }
        }

        // Motes leaving the ring on slow independent laps.
        var specks = [h.glowCool, h.glowCore, h.glowWarm]
        for (var m = 0; m < 12; m++) {
          var lap = (h.clock * (1 + m % 3) + m * 0.137) % 1
          var ma = m * 2.399 + turn * (m % 2 ? 1 : -1)
          var md = r0 * (1.22 + 1.1 * lap)
          var mx = c + md * Math.cos(ma)
          var my = c + md * Math.sin(ma)
          var lit = Math.sin(Math.PI * lap) * (0.3 + 0.6 * energy)
          var size = glow.hair * (0.9 + (m % 3) * 0.45)
          ctx.fillStyle = specks[m % 3]
          ctx.globalAlpha = lit * 0.16
          glow.dot(ctx, mx, my, size * 3.2)
          ctx.globalAlpha = lit
          glow.dot(ctx, mx, my, size)
        }
      }
    }

    // ── Phase and background tasks ─────────────────────────────────────────
    Row {
      id: kicker
      readonly property real pairHeight: height + Style.space(8) + captionText.contentHeight
      anchors.right: glow.left
      anchors.rightMargin: -Style.space(28)
      y: Math.round(glow.y + (glow.height - (effect.hasCaption ? pairHeight : height)) / 2)
      spacing: Style.space(10)

      Behavior on y {
        enabled: effect.opened
        NumberAnimation {
          duration: Style.duration(200)
          easing.type: Easing.Bezier
          easing.bezierCurve: Style.easeOut
        }
      }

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
    }

    // ── Stop ───────────────────────────────────────────────────────────────
    Item {
      id: stopHitArea
      anchors.horizontalCenter: glow.horizontalCenter
      anchors.verticalCenter: glow.verticalCenter
      anchors.horizontalCenterOffset: Math.round((effect.ringRadius + Style.space(34)) * 0.707)
      anchors.verticalCenterOffset: -Math.round((effect.ringRadius + Style.space(34)) * 0.707)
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

    // ── Words ──────────────────────────────────────────────────────────────
    Text {
      id: captionText
      textFormat: Text.PlainText
      anchors.right: kicker.right
      anchors.top: kicker.bottom
      anchors.topMargin: Style.space(8)
      width: Math.min(effect.wordsWidth, stage.width - glow.width)
      horizontalAlignment: Text.AlignRight
      wrapMode: Text.Wrap
      maximumLineCount: 4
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
