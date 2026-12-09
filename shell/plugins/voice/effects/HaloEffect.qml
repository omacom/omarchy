// Omarchy Voice Effect · Eclipse Halo
//
// A thin ring of characters in the lower-right corner, shaded by a light
// sweeping around it. While listening, the user's voice ripples the rim and
// throws sparks of characters off it; thinking sweeps the light fast, and
// speaking sways the ring with the syllables.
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

  readonly property int haloSize: Style.space(128)
  readonly property int wordsWidth: Style.space(260)
  readonly property int stopSize: Style.space(20)
  readonly property real tracking: Style.spaceReal(1.2)
  readonly property real stageScale: 0.96 + 0.04 * effect.presence

  onOpenedChanged: {
    if (!opened) {
      glow.sparks = []
      glow.sparkDebt = 0
    }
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
    anchors.rightMargin: Style.space(10)
    anchors.bottomMargin: Style.space(8)
    width: Math.min(parent.width - Style.space(20), Style.space(410))
    height: Style.space(148)
    // Subtle grow-and-fade from the ring center, driven by the HUD's presence.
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
      peak: 0.72
      anchors.centerIn: glow
      width: glow.width * 1.15
      height: glow.height * 1.15
    }

    Mist {
      id: wordsMist
      tint: effect.mist
      peak: 0.78
      readonly property real wide: Math.max(kicker.width, effect.hasCaption ? captionText.contentWidth : 0)
      readonly property real tall: kicker.height + (effect.hasCaption ? Style.space(6) + captionText.contentHeight : 0)
      anchors.right: kicker.right
      anchors.rightMargin: -Style.space(52)
      anchors.verticalCenter: glow.verticalCenter
      width: wide + Style.space(120)
      height: tall + Style.space(80)
    }

    // ── Halo ───────────────────────────────────────────────────────────────
    // A thin ring drawn in characters, as terminals drew 3D before pixels:
    // every point of a ring, tilted a little away from the viewer, is
    // projected into a character grid, the nearest one wins each cell, and
    // the light it catches picks how dense its character is. A light sweeps
    // around the rim. While listening, the user's voice ripples the rim as a
    // wave, newest at the top, and throws sparks of characters off it.
    Canvas {
      id: glow
      anchors.right: parent.right
      anchors.bottom: parent.bottom
      width: effect.haloSize
      height: effect.haloSize

      readonly property string ramp: ".,-~:;=!*#$@"
      readonly property string sparkChars: "*+:.'`"
      readonly property int cols: 32
      readonly property int rows: 18
      // Accumulated between frames, so a faster phase speeds the sweep up
      // instead of jumping it to a new place.
      property real sweep: 0
      property real wobble: 0
      property real lastPaint: 0
      property real sparkDebt: 0
      property var sparks: []

      onPaint: {
        var h = effect.hud
        if (!h) return
        var ctx = getContext("2d")
        ctx.reset()
        ctx.clearRect(0, 0, width, height)
        var L = h.listening
        var T = h.thinking
        var S = h.speaking
        var R = h.resting
        var turn = h.turn
        var syllable = 0.72 + 0.28 * Math.sin(turn * 11) * Math.sin(turn * 3 + 1.0)
        // The user's voice while listening, already gated on the room's noise.
        var V = L * h.voiceLevel
        var full = 2 * Math.PI

        var now = Date.now()
        var dt = glow.lastPaint > 0 ? Math.min(0.1, (now - glow.lastPaint) / 1000) : 0
        glow.lastPaint = now
        if (h.animate) {
          glow.sweep += dt * (R * 0.5 + L * (0.9 + 3 * V) + T * 5.5 + S * 1.6)
          glow.wobble += dt * (0.35 + 0.4 * T)
        }

        var cols = glow.cols
        var rows = glow.rows
        var cell = width / cols
        var line = height / rows
        var px = Math.max(5, Math.round(cell / 0.6))
        ctx.font = "bold " + px + "px \"" + Style.font.family + "\""
        ctx.textBaseline = "top"

        var ring = 2.0
        var tube = 0.22
        var far = 6.0
        var maxBulge = 0.9
        var outerRadius = ring + tube + maxBulge
        // Fit the projected silhouette at full mic level, including the near rim.
        var scale = (cols / 2 - 0.5) * Math.sqrt(far * far - outerRadius * outerRadius) / outerRadius
        // Characters are taller than wide: squash rows so the ring stays round.
        var squash = cell / line
        var tilt = 0.34 + 0.1 * Math.sin(glow.wobble)
        var lean = 0.18 * Math.sin(glow.wobble * 0.7 + 1.0)
        var cosA = Math.cos(tilt), sinA = Math.sin(tilt)
        var cosB = Math.cos(lean), sinB = Math.sin(lean)
        var lx = 0.75 * Math.cos(glow.sweep), ly = 0.75 * Math.sin(glow.sweep), lz = -1.0
        var ln = Math.sqrt(lx * lx + ly * ly + lz * lz)
        lx /= ln; ly /= ln; lz /= ln
        var lift = 0.14 * V + 0.06 * S * syllable - 0.06 * R

        var depth = new Array(cols * rows)
        var shade = new Array(cols * rows)
        var cxs = cols / 2
        var cys = rows / 2
        for (var a = 0; a < full; a += 0.03) {
          // Around the rim from the top, 0 there and 1 at the bottom.
          var fromTop = Math.abs(((a - Math.PI / 2) % full + full + Math.PI) % full - Math.PI) / Math.PI
          var heard = L * h.voiceAt(fromTop)
          var bulge = maxBulge * heard * (0.65 + 0.35 * Math.sin(9 * a - turn * 22))
            + S * 0.22 * syllable * Math.sin(3 * a + turn * 8)
          var ca = Math.cos(a), sa = Math.sin(a)
          for (var f = 0; f < full; f += 0.32) {
            var cf = Math.cos(f), sf = Math.sin(f)
            var rr = ring + bulge + tube * cf
            var x = rr * ca, y = rr * sa, z = tube * sf
            var nx = cf * ca, ny = cf * sa, nz = sf
            // Tilt away from the viewer, then lean side to side.
            var y1 = y * cosA - z * sinA, z1 = y * sinA + z * cosA
            var ny1 = ny * cosA - nz * sinA, nz1 = ny * sinA + nz * cosA
            var x2 = x * cosB + z1 * sinB, z2 = -x * sinB + z1 * cosB
            var nx2 = nx * cosB + nz1 * sinB, nz2 = -nx * sinB + nz1 * cosB
            var ooz = 1 / (far + z2)
            var col = Math.floor(cxs + scale * ooz * x2)
            var row = Math.floor(cys - scale * ooz * y1 * squash)
            if (col < 0 || col >= cols || row < 0 || row >= rows) continue
            var at = row * cols + col
            if (!(depth[at] >= ooz)) {
              depth[at] = ooz
              shade[at] = nx2 * lx + ny1 * ly + nz2 * lz
            }
          }
        }

        var top = h.blend(h.ink, h.phaseColor, 0.15)
        var bottom = h.phaseColor
        var ramp = glow.ramp
        for (var r = 0; r < rows; r++) {
          var text = ""
          var any = false
          for (var c = 0; c < cols; c++) {
            var s = shade[r * cols + c]
            if (s === undefined) {
              text += " "
            } else {
              any = true
              var k = Math.floor(Math.max(0, Math.min(0.999, (0.5 + 0.5 * s) * 0.9 + lift)) * ramp.length)
              text += ramp.charAt(k)
            }
          }
          if (!any) continue
          ctx.fillStyle = h.blend(top, bottom, r / (rows - 1))
          ctx.globalAlpha = 0.62 + 0.25 * (1 - R) + 0.13 * Math.max(V, S * syllable)
          ctx.fillText(text, 0, r * line)
        }

        // Sparks: the louder the user speaks, the more characters fly off the
        // rim, outward from where they leave it, fading as they go.
        var sparks = glow.sparks
        if (h.animate && V > 0.05) {
          glow.sparkDebt += dt * 90 * V * V
          var rim = scale / far * (ring + tube) * cell
          while (glow.sparkDebt >= 1 && sparks.length < 48) {
            glow.sparkDebt -= 1
            var sa2 = Math.random() * full
            var speed = (0.6 + 0.8 * Math.random()) * rim * (0.9 + V)
            sparks.push({
              x: width / 2 + rim * Math.cos(sa2),
              y: height / 2 - rim * Math.sin(sa2) * cosA,
              vx: speed * Math.cos(sa2),
              vy: -speed * Math.sin(sa2) * cosA,
              life: 1.0,
              fade: 1.2 + Math.random(),
              ch: glow.sparkChars.charAt(Math.floor(Math.random() * glow.sparkChars.length))
            })
          }
        } else {
          glow.sparkDebt = 0
        }
        var alive = []
        for (var i = 0; i < sparks.length; i++) {
          var sp = sparks[i]
          sp.life -= dt * sp.fade
          if (sp.life <= 0) continue
          sp.x += sp.vx * dt
          sp.y += sp.vy * dt
          if (sp.x < 0 || sp.x > width || sp.y < 0 || sp.y > height) continue
          ctx.fillStyle = sp.life > 0.6 ? h.glowCore : h.phaseColor
          ctx.globalAlpha = sp.life
          ctx.fillText(sp.ch, sp.x, sp.y)
          alive.push(sp)
        }
        glow.sparks = alive
      }
    }

    // ── Phase and background tasks ─────────────────────────────────────────
    Row {
      id: kicker
      readonly property real pairHeight: height + Style.space(5) + captionText.contentHeight
      anchors.right: glow.left
      anchors.rightMargin: Style.space(4)
      y: Math.round(glow.y + (glow.height - (effect.hasCaption ? pairHeight : height)) / 2)
      spacing: Style.space(8)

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
    }

    // ── Stop ───────────────────────────────────────────────────────────────
    Item {
      id: stopHitArea
      anchors.horizontalCenter: glow.horizontalCenter
      anchors.verticalCenter: glow.verticalCenter
      anchors.horizontalCenterOffset: Math.round(effect.haloSize * 0.44)
      anchors.verticalCenterOffset: -Math.round(effect.haloSize * 0.4)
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

    // ── Words ──────────────────────────────────────────────────────────────
    Text {
      id: captionText
      textFormat: Text.PlainText
      anchors.right: kicker.right
      anchors.top: kicker.bottom
      anchors.topMargin: Style.space(5)
      width: Math.min(effect.wordsWidth, stage.width - glow.width - kicker.anchors.rightMargin)
      horizontalAlignment: Text.AlignRight
      wrapMode: Text.Wrap
      maximumLineCount: 3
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
