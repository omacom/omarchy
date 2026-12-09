// Omarchy Voice Effect · Eclipse Halo
//
// A ring of characters spinning in the lower-right corner, an ASCII torus
// shaded by the light it catches. It turns slowly at rest, brightens and
// quickens with the user's voice while listening, spins fast while thinking,
// and swells with the syllables while speaking.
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

    // ── Torus ──────────────────────────────────────────────────────────────
    // A spinning ring drawn in characters, as terminals drew 3D before
    // pixels: every point of a torus is projected into a character grid, the
    // nearest one wins each cell, and the light it catches picks how dense its
    // character is. Rows run from the theme's ink at the top to its accent at
    // the bottom.
    Canvas {
      id: glow
      anchors.right: parent.right
      anchors.bottom: parent.bottom
      width: effect.haloSize
      height: effect.haloSize

      readonly property string ramp: ".,-~:;=!*#$@"
      readonly property int cols: 30
      readonly property int rows: 17
      // Angles accumulate between frames, so a phase that spins faster speeds
      // the ring up instead of jumping it to a new position.
      property real spinA: 1.0
      property real spinB: 0.4
      property real lastPaint: 0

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

        var now = Date.now()
        var dt = glow.lastPaint > 0 ? Math.min(0.1, (now - glow.lastPaint) / 1000) : 0
        glow.lastPaint = now
        if (h.animate) {
          var speed = R * 0.35 + L * (0.6 + 2.4 * V) + T * 2.6 + S * (1.1 + 0.6 * syllable)
          glow.spinA += dt * speed
          glow.spinB += dt * speed * 0.55
        }

        var cols = glow.cols
        var rows = glow.rows
        var cell = width / cols
        var line = height / rows
        var px = Math.max(5, Math.round(cell / 0.6))
        ctx.font = "bold " + px + "px \"" + Style.font.family + "\""
        ctx.textBaseline = "top"

        var cosA = Math.cos(glow.spinA), sinA = Math.sin(glow.spinA)
        var cosB = Math.cos(glow.spinB), sinB = Math.sin(glow.spinB)
        var tube = 1.0
        var ring = 2.0
        var far = 5.0
        var swell = 1.0 + 0.06 * V + 0.04 * S * syllable
        // About 0.78 of the classic fit, so no angle of the spin runs off the grid.
        var scale = cols * far * 3 / (8 * (tube + ring)) * 0.78 * swell
        // Characters are taller than wide: squash rows so the ring stays round.
        var squash = cell / line
        var lift = 0.22 * V + 0.1 * S * syllable - 0.08 * R

        var depth = new Array(cols * rows)
        var shade = new Array(cols * rows)
        for (var t = 0; t < 2 * Math.PI; t += 0.14) {
          var ct = Math.cos(t), st = Math.sin(t)
          var cx = ring + tube * ct
          var cy = tube * st
          for (var p = 0; p < 2 * Math.PI; p += 0.045) {
            var cp = Math.cos(p), sp = Math.sin(p)
            var x = cx * (cosB * cp + sinA * sinB * sp) - cy * cosA * sinB
            var y = cx * (sinB * cp - sinA * cosB * sp) + cy * cosA * cosB
            var ooz = 1 / (far + cosA * cx * sp + cy * sinA)
            var col = Math.floor(cols / 2 + scale * ooz * x)
            var row = Math.floor(rows / 2 - scale * ooz * y * squash)
            if (col < 0 || col >= cols || row < 0 || row >= rows) continue
            var lum = cp * ct * sinB - cosA * ct * sp - sinA * st + cosB * (cosA * st - ct * sinA * sp)
            var at = row * cols + col
            if (lum > 0 && !(depth[at] >= ooz)) {
              depth[at] = ooz
              shade[at] = lum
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
              var k = Math.max(0, Math.min(ramp.length - 1, Math.floor((s / 1.42 + lift) * ramp.length)))
              text += ramp.charAt(k)
            }
          }
          if (!any) continue
          var down = r / (rows - 1)
          ctx.fillStyle = h.blend(top, bottom, down)
          ctx.globalAlpha = 0.6 + 0.25 * (1 - R) + 0.15 * Math.max(V, S * syllable)
          ctx.fillText(text, 0, r * line)
        }
      }
    }

    // ── Phase and background tasks ─────────────────────────────────────────
    Row {
      id: kicker
      readonly property real pairHeight: height + Style.space(5) + captionText.contentHeight
      anchors.right: glow.left
      anchors.rightMargin: -Style.space(12)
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
      width: Math.min(effect.wordsWidth, stage.width - glow.width)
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
