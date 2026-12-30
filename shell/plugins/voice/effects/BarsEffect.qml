// Omarchy Voice Effect · Bars
//
// A row of rounded bars that stand up from the middle: with the user's voice
// while listening, one after the other while thinking, and with Omi's own words
// while speaking. As `squares` they are an old equalizer, filled from the bottom.
import QtQuick
import qs.Commons
import qs.plugins.voice.effects

CornerEffect {
  id: effect

  property bool squares: false

  naturalWidth: 128
  naturalHeight: 64
  mistPeak: squares ? 0 : 0.72
  mistWidth: 1.4
  mistHeight: 1.7

  readonly property int columns: 9
  readonly property int rows: 7

  // 0 to 1: how high a column stands. Every turn is a whole number of waves, so the clock can start over unseen.
  function level(h, column) {
    var side = Math.abs(column - (columns - 1) / 2) / ((columns - 1) / 2)
    var breath = 0.06 + 0.03 * Math.sin(h.turn * 5 + column * 0.8)
    var wave = Math.max(0, Math.sin(h.turn * 14 - column * 0.75))
    var words = Math.abs(Math.sin(h.turn * (23 + 6 * (column % 3)) + column * 1.9)) * (0.7 + 0.3 * Math.sin(h.turn * 9 + column))
    return Math.min(1, breath
      + h.listening * 0.94 * h.voiceAt(side * 0.6) * (1 - 0.45 * side)
      + h.thinking * 0.6 * wave * wave
      + h.speaking * 0.85 * words * (1 - 0.4 * side))
  }

  // From the first color to the last.
  function tone(h, at) {
    return at < 0.5 ? h.blend(h.glowCool, h.phaseColor, at * 2) : h.blend(h.phaseColor, h.glowWarm, at * 2 - 1)
  }

  draw: function(ctx, h, w, ht) {
    if (effect.squares) {
      // On a plate of the theme's background, as wide as the cells and one gap around them.
      var cell = Math.floor(Math.min(w / (columns + 0.2), ht / (rows + 0.2)))
      var gap = Math.max(1, Math.floor(cell * 0.2))
      var left = Math.floor(w - cell * columns)
      ctx.fillStyle = Util.alpha(h.mist, 0.85)
      ctx.fillRect(left - gap, ht - cell * rows - gap, cell * columns + gap, cell * rows + gap)
      for (var c = 0; c < columns; c++) {
        var lit = Math.max(1, Math.round(level(h, c) * rows))
        for (var r = 0; r < rows; r++) {
          ctx.fillStyle = tone(h, r / (rows - 1))
          ctx.globalAlpha = r < lit ? 1 : 0.16
          ctx.fillRect(left + c * cell, ht - (r + 1) * cell, cell - gap, cell - gap)
        }
      }
      return
    }

    var step = w / columns
    ctx.lineCap = "round"
    ctx.globalCompositeOperation = h.lightBlend
    for (var b = 0; b < columns; b++) {
      var x = step * (b + 0.5)
      var width = step * 0.5
      var half = level(h, b) * (ht - width) / 2
      ctx.strokeStyle = tone(h, Math.abs(b - (columns - 1) / 2) / ((columns - 1) / 2))
      var sleeves = [[1.7, 0.14], [1, 1]]
      for (var s = 0; s < sleeves.length; s++) {
        ctx.lineWidth = width * sleeves[s][0]
        ctx.globalAlpha = sleeves[s][1]
        ctx.beginPath()
        ctx.moveTo(x, ht / 2 - half)
        ctx.lineTo(x, ht / 2 + half + 0.01)
        ctx.stroke()
      }
    }
  }
}
