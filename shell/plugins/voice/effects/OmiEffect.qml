// Omarchy Voice Effect · Omi
//
// The Omarchy logo with a face, after Taha Hossein Nejad's Omi and by its rules:
// the logo's own bars in one color, on whole pixels, with eyes and no mouth.
// Waves leave its ears as it listens and swell with the user's voice, a light
// runs around its head as it thinks, and its jaw, the lower part of the inner
// ring, drops with each syllable as it speaks.
import QtQuick
import Quickshell
import qs.Commons
import qs.plugins.voice.effects

CornerEffect {
  id: effect

  naturalWidth: 118
  naturalHeight: 96
  mistPeak: 0
  stopAt: Qt.point(109, 8)

  readonly property real dpr: QsWindow.window ? QsWindow.window.devicePixelRatio : 1

  // All in cells of the logo, which is 15 square, from its upper left corner.
  // What never changes: the outer ring, open at the bottom, and the three stubs
  // that hold the inner one.
  readonly property var outline: [
    [0, 0, 15, 1], [0, 1, 1, 13], [14, 1, 1, 13], [0, 14, 8, 1], [9, 14, 6, 1],
    [7, 1, 1, 1], [1, 7, 1, 1], [7, 13, 1, 1]
  ]
  // The inner ring a cell at a time, clockwise from the bottom, open at the top.
  readonly property var ring: {
    var cells = []
    for (var x = 8; x > 2; x--) cells.push([x, 12])
    for (var y = 12; y > 2; y--) cells.push([2, y])
    for (x = 2; x < 8; x++) cells.push([x, 2])
    for (x = 11; x < 12; x++) cells.push([x, 2])
    for (y = 2; y < 12; y++) cells.push([12, y])
    for (x = 12; x > 8; x--) cells.push([x, 12])
    return cells
  }
  readonly property int jawTop: 9

  function smooth(from, to, value) {
    var t = Math.max(0, Math.min(1, (value - from) / (to - from)))
    return t * t * (3 - 2 * t)
  }

  // One pass of a wave: it drifts off and fades from `leave`, and is back in
  // its place, faded in, by `back`. Two seconds, the first 0.8 of them still.
  function wave(seconds, leave, back) {
    var pass = Math.max(0, (seconds % 2 - 0.8) / 1.2)
    var gone = smooth(leave, leave + 0.45, pass)
    return pass < leave + 0.5 ? { drift: gone, alpha: 1 - gone } : { drift: 0, alpha: smooth(leave + 0.5, back, pass) }
  }

  draw: function(ctx, h, w, ht) {
    // Standing still, it stands at the start of its loops: eyes open, jaw shut.
    var turn = Style.reduceMotion || h.speed === 0 ? 0 : h.turn
    var seconds = turn / (2 * Math.PI) * 16

    // Every cell is the same whole number of the screen's pixels.
    ctx.scale(1 / effect.dpr, 1 / effect.dpr)
    var wide = Math.round(w * effect.dpr)
    var high = Math.round(ht * effect.dpr)
    var cell = Math.max(1, Math.floor(Math.min(wide / 22, high / 16)))
    var left = Math.round((wide - 15 * cell) / 2)
    var top = high - Math.ceil(15.25 * cell)

    function bar(x, y, width, height) {
      var x0 = left + Math.round(x * cell)
      var y0 = top + Math.round(y * cell)
      ctx.rect(x0, y0, left + Math.round((x + width) * cell) - x0, top + Math.round((y + height) * cell) - y0)
    }

    // How much it has heard lately, steadier than the voice itself.
    var heard = 0
    for (var i = 0; i < 8; i++) heard += h.voiceAt(i / 8) / 8
    heard = h.listening * Math.min(1, heard * 5)

    // Four and a half syllables a second, some stressed, with a breath between phrases.
    var syllable = Math.abs(Math.sin(turn * 36)) * (0.8 + 0.2 * Math.sin(turn * 13))
    var talking = h.speaking * syllable * smooth(-0.8, -0.5, Math.sin(turn * 5))
    var jaw = 0.75 * talking

    // A slow bob while it speaks, the whole of it at once. It glides between
    // pixels, unless it is so small that it would blur, or has dimmed cells,
    // which would show their seams.
    var bob = 0.25 * cell * h.speaking * (1 - Math.cos(turn * 6))
    ctx.translate(0, -(h.thinking > 0 || cell < 4 ? Math.round(bob) : bob))
    ctx.fillStyle = h.phaseColor

    // Thinking dims the inner ring, but for a light running around it with a tail.
    // Everything else is one path, which has no seams.
    ctx.beginPath()
    for (var b = 0; b < outline.length; b++) bar(outline[b][0], outline[b][1], outline[b][2], outline[b][3])
    for (var c = 0; h.thinking === 0 && c < ring.length; c++) {
      bar(ring[c][0], ring[c][1] + (ring[c][1] >= jawTop ? jaw : 0), 1, 1)
    }

    // Blinks every eight seconds, twice as often as it speaks and never in
    // thought, when it looks from side to side.
    var blink = (seconds % 4 - 3.6) / 0.4
    var shut = 0.9 * (seconds % 8 < 4 ? h.speaking : 1 - h.thinking) * (smooth(0, 0.4, blink) - smooth(0.4, 1, blink))
    var open = 2 * (1 - shut) * h.presence
    var glance = h.thinking * Math.sin(turn * 3) + h.speaking * Math.pow(Math.sin(turn * 3), 3)
    for (var side = 0; side < 2; side++) bar(5 + 4 * side + glance, 6.5 - h.thinking - 0.4 * jaw - open / 2, 1, open)
    ctx.fill()

    for (c = 0; h.thinking > 0 && c < ring.length; c++) {
      var behind = (turn / (2 * Math.PI) * 7 - c / ring.length + 1) % 1
      ctx.globalAlpha = 1 - h.thinking * 0.85 * Math.min(1, behind / 0.216)
      ctx.beginPath()
      bar(ring[c][0], ring[c][1] + (ring[c][1] >= jawTop ? jaw : 0), 1, 1)
      ctx.fill()
    }

    // Two waves off each ear, drifting away in the quiet. A voice holds them
    // close and sets how tall they are, the outer one a moment after the inner.
    var thick = Math.max(1, Math.round(cell / 2))
    for (var e = 0; e < 2; e++) {
      var pass = wave(seconds, 0.15 * e, 0.85 + 0.1 * e)
      var off = Math.round((1 - heard) * pass.drift * cell)
      var swell = (8 + 3 * e) * h.listening * Math.pow(h.voiceAt(0.08 * e), 0.7)
      var tall = Math.min(9.5 + 4 * e, (3 + 2 * e) * (1 - 0.5 * heard) + swell)
      ctx.globalAlpha = h.listening * (pass.alpha + (1 - pass.alpha) * heard)
      var y0 = top + Math.round((7.5 - tall / 2) * cell)
      var y1 = top + Math.round((7.5 + tall / 2) * cell)
      ctx.fillRect(left - (1 + e) * cell - off, y0, thick, y1 - y0)
      ctx.fillRect(left + (16 + e) * cell - thick + off, y0, thick, y1 - y0)
    }
    ctx.globalAlpha = 1
  }
}
