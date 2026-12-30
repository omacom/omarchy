// Omarchy Voice Effect · Bars
//
// A row of glossy tubes that stand up from the middle. They swell out from the
// middle with the user's voice while listening, a light runs back and forth
// along them while thinking, and they all dance to Omi's own words while
// speaking.
import QtQuick
import qs.Commons
import qs.plugins.voice.effects

CornerEffect {
  id: effect

  naturalWidth: 128
  naturalHeight: 64
  mistWidth: 1.4
  mistHeight: 1.7

  readonly property int columns: 11
  readonly property real middle: (columns - 1) / 2
  readonly property color white: "white"

  // 0 to 1: how near the running light is, with the tail it leaves behind.
  function scan(h, column) {
    var lit = 0
    for (var k = 0; k < 5; k++) {
      var at = middle * (1 + Math.sin(h.turn * 6 - k * 0.14))
      lit = Math.max(lit, (1 - k / 5) * Math.max(0, 1 - Math.abs(column - at) / 1.4))
    }
    return lit
  }

  draw: function(ctx, h, w, ht) {
    var step = w / columns
    var width = step * 0.56
    var room = (ht - width) / 2 - width
    ctx.lineCap = "round"
    for (var b = 0; b < columns; b++) {
      var side = Math.abs(b - middle) / middle
      // Every turn is a whole number of waves, so the clock can start over unseen.
      var words = Math.abs(Math.sin(h.turn * (23 + 6 * (b % 3)) + b * 1.9)) * (0.7 + 0.3 * Math.sin(h.turn * 9 + b))
      var heard = h.voiceAt(side * 0.6) * (1 - 0.45 * side)
      var light = scan(h, b)
      var half = room * Math.min(1, 0.03 + 0.03 * Math.sin(h.turn * 5 + b * 0.8)
        + h.listening * 0.96 * heard
        + h.thinking * 0.7 * light * light
        + h.speaking * (0.06 + 0.9 * words * (1 - 0.4 * side)))
      var x = step * (b + 0.5)
      var tone = side < 0.5 ? h.blend(h.glowCool, h.phaseColor, side * 2) : h.blend(h.phaseColor, h.glowWarm, side * 2 - 1)

      // Its glow, then the tube: dark at the edges and lit along the middle.
      ctx.globalCompositeOperation = h.lightBlend
      ctx.globalAlpha = 0.2 + 0.25 * h.thinking * light
      ctx.strokeStyle = tone
      ctx.lineWidth = width * 1.75
      ctx.beginPath()
      ctx.moveTo(x, ht / 2 - half)
      ctx.lineTo(x, ht / 2 + half + 0.01)
      ctx.stroke()
      ctx.globalCompositeOperation = "source-over"
      ctx.globalAlpha = 1
      var tube = ctx.createLinearGradient(x - width / 2, 0, x + width / 2, 0)
      tube.addColorStop(0, Qt.darker(tone, 1.35))
      tube.addColorStop(0.36, h.blend(tone, effect.white, 0.4 + 0.5 * h.thinking * light))
      tube.addColorStop(1, Qt.darker(tone, 1.5))
      ctx.fillStyle = tube
      ctx.beginPath()
      ctx.roundedRect(x - width / 2, ht / 2 - half - width / 2, width, 2 * half + width, width / 2, width / 2)
      ctx.fill()
    }
  }
}
