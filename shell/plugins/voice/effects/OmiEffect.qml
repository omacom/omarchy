// Omarchy Voice Effect · Omi
//
// The Omarchy logo with a face, after Taha Hossein Nejad's Omi. Its ears ring
// and its eyes widen with the user's voice, a light runs around its head while
// it thinks, with its eyes on it, and it hops and chatters while it speaks.
import QtQuick
import Quickshell
import qs.plugins.voice.effects

CornerEffect {
  id: effect

  naturalWidth: 118
  naturalHeight: 96
  mistPeak: 0
  stopAt: Qt.point(109, 8)

  // The logo is 15 cells square. Its two rings, a cell at a time and clockwise,
  // each with its gap: the outer one is a square of 15, the inner of 11.
  readonly property int outerGap: 34
  readonly property int innerLength: 40
  // Two squares side by side show a seam unless they meet on a pixel of the screen.
  readonly property real dpr: QsWindow.window ? QsWindow.window.devicePixelRatio : 1

  function ringCell(size, i) {
    var side = size - 1
    var along = i % side
    switch (Math.floor(i / side) % 4) {
    case 0: return Qt.point(along, 0)
    case 1: return Qt.point(side, along)
    case 2: return Qt.point(side - along, side)
    default: return Qt.point(0, side - along)
    }
  }

  draw: function(ctx, h, w, ht) {
    // Room for its ears, and for the top of a hop.
    var cell = Math.floor(Math.min(w / 23.4, ht / 18.4))
    var syllable = Math.sin(h.turn * 23) * Math.sin(h.turn * 7 + 1)
    var voice = h.listening * h.voiceAt(0)
    var beat = (h.clock * 5) % 1
    var blink = beat < 0.05 ? Math.sin(Math.PI * beat / 0.05) : 0

    // Up on its toes to hear, and hopping to speak, squashed as it lands.
    var hop = Math.abs(Math.sin(h.turn * 14))
    var lift = 0.8 * voice + h.speaking * 2.2 * hop
    var tall = 1 + 0.05 * voice + h.speaking * (0.16 * Math.min(1, hop * 2) - 0.12)
    var wide = 2 - tall

    // In cells of the logo, from its upper left corner.
    function across(x) {
      return Math.round((w / 2 + (x - 7.5) * cell * wide) * effect.dpr) / effect.dpr
    }
    function down(y) {
      return Math.round((ht - ((15.5 - y) * tall + lift) * cell) * effect.dpr) / effect.dpr
    }
    function box(x, y, width, height) {
      ctx.fillRect(across(x), down(y), across(x + width) - across(x), down(y + height) - down(y))
    }

    // ── The logo ──
    // Thinking sends the gap in the outer ring one way around, and a light the other way around the inner one.
    ctx.fillStyle = h.phaseColor
    var gap = Math.floor(outerGap + h.clock * 6 * 56) % 56
    for (var i = 0; i < 56; i++) {
      ctx.globalAlpha = 1 - Math.max(i === outerGap ? 1 - h.thinking : 0, i === gap ? h.thinking : 0)
      var o = ringCell(15, i)
      box(o.x, o.y, 1, 1)
    }
    ctx.globalAlpha = 1
    box(7, 1, 1, 1)
    box(1, 7, 1, 1)
    box(7, 13, 1, 1)

    var light = innerLength - (h.clock * 10 * innerLength) % innerLength
    for (var n = 0; n < innerLength; n++) {
      if (n >= 6 && n <= 8) continue
      var behind = (n - light + innerLength) % innerLength
      ctx.globalAlpha = 1 - h.thinking * (1 - Math.max(0.3, 1 - behind / 12))
      var c = ringCell(11, n)
      box(2 + c.x, 2 + c.y, 1, 1)
    }
    ctx.globalAlpha = 1

    // ── The face ──
    var at = ringCell(11, Math.floor(light) % innerLength)
    var lookX = h.thinking * (at.x - 5) * 0.24 + h.speaking * 0.5 * Math.sin(h.turn * 5)
    var lookY = h.thinking * (at.y - 5) * 0.24 - h.speaking * 0.6
    var laughing = h.speaking > 0.5 && Math.sin(h.turn * 4) > 0.45
    var open = Math.max(0.3, (2 + 1.6 * voice) * (1 - blink))
    for (var side = 0; side < 2; side++) {
      var x = 5 + 4 * side + lookX
      var y = 6.5 + lookY
      if (laughing) {
        box(x, y - 1, 1, 1)
        box(x - 1, y, 1, 1)
        box(x + 1, y, 1, 1)
      } else {
        box(x - 0.2 * voice, y - open / 2, 1 + 0.4 * voice, open)
      }
    }

    // Its mouth, five columns that follow the words.
    ctx.fillStyle = h.glowWarm
    ctx.globalAlpha = h.speaking
    for (var m = -2; m <= 2; m++) {
      var said = Math.abs(Math.sin(h.turn * (19 + 4 * Math.abs(m)) + m)) * (0.65 + 0.35 * syllable)
      var mouth = 0.6 + (2.4 - 0.6 * Math.abs(m)) * said
      box(7 + m, 9.8 - mouth / 2, 1, mouth)
    }

    // The voice, ringing in its ears.
    ctx.globalAlpha = h.listening
    for (var e = 0; e < 3; e++) {
      var heard = 0.8 + (10 - 1.5 * e) * h.voiceAt(e * 0.14)
      box(-1.7 - 1.2 * e, 7.5 - heard / 2, 0.7, heard)
      box(16 + 1.2 * e, 7.5 - heard / 2, 0.7, heard)
    }
    ctx.globalAlpha = 1
  }
}
