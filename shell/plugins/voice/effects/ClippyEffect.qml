// Omarchy Voice Effect · Clippy
//
// It looks like you're talking to a computer. A paper clip with eyes, holding a
// sheet of ruled paper. The user's voice runs along the lines of the paper while
// it listens, it scratches its head while thinking, and it hops and waves while
// Omi speaks.
import QtQuick
import qs.Commons
import qs.plugins.voice.effects

CornerEffect {
  id: effect

  naturalHeight: 124
  mistPeak: 0
  stopAt: Qt.point(92, 12)

  readonly property color white: "white"
  readonly property color black: "black"

  draw: function(ctx, h, w, ht) {
    var full = 2 * Math.PI
    var syllable = Math.sin(h.turn * 23) * Math.sin(h.turn * 7 + 1)
    var voice = h.listening * h.voiceAt(0)
    var beat = (h.clock * 4) % 1
    var blink = beat < 0.05 ? Math.sin(Math.PI * beat / 0.05) : 0

    var wire = h.glowCool
    var edge = Qt.darker(wire, 2.6)
    var paper = h.glowWarm

    // From here on in the effect's own pixels, with the clip's foot at 0, 0 and up negative.
    ctx.scale(w / effect.naturalWidth, ht / effect.naturalHeight)
    ctx.translate(56, 114)
    ctx.lineCap = "round"
    ctx.lineJoin = "round"

    // ── The paper ──
    ctx.save()
    ctx.rotate(-0.13 + 0.015 * Math.sin(h.turn * 3) + 0.02 * h.speaking * syllable)
    ctx.beginPath()
    ctx.moveTo(-37, -66)
    ctx.lineTo(17, -66)
    ctx.lineTo(27, -56)
    ctx.lineTo(27, 0)
    ctx.lineTo(-37, 0)
    ctx.closePath()
    ctx.fillStyle = paper
    ctx.fill()
    ctx.strokeStyle = Qt.darker(paper, 2.6)
    ctx.lineWidth = 1
    ctx.stroke()
    ctx.beginPath()
    ctx.moveTo(17, -66)
    ctx.lineTo(17, -56)
    ctx.lineTo(27, -56)
    ctx.closePath()
    ctx.fillStyle = Qt.darker(paper, 1.2)
    ctx.fill()
    ctx.stroke()

    ctx.strokeStyle = Qt.darker(paper, 1.5)
    for (var line = 0; line < 5; line++) {
      ctx.beginPath()
      for (var k = 0; k <= 54; k++) {
        var along = k / 54
        var heard = 8 * h.listening * h.voiceAt(along * 0.5 + line * 0.05) * Math.sin(along * 25 - h.turn * 40)
        var said = 2.2 * h.speaking * syllable * Math.sin(along * 21 - h.turn * 32 + line)
        ctx.lineTo(-32 + 54 * along, -49 + line * 9 + (heard + said) * Math.sin(Math.PI * along))
      }
      ctx.stroke()
    }
    ctx.restore()

    // ── The wire ──
    // Leans towards the voice, tips its head to think and hops as it speaks.
    var hop = h.speaking * Math.abs(Math.sin(h.turn * 14))
    var lean = -3 * h.listening - 5 * voice + h.thinking * (7 + 2 * Math.sin(h.turn * 4)) + h.speaking * 6 * Math.sin(h.turn * 7)
    var tall = 1 + 0.012 * Math.sin(h.turn * 5) + 0.05 * voice + h.speaking * (0.09 * hop - 0.05)
    var wide = 2 - tall
    function bent(x, y) {
      var up = y / -80
      return Qt.point(x * wide + lean * up * up, y * tall - 4 * hop)
    }

    var points = []
    function leg(x, from, to) {
      for (var i = 0; i <= 8; i++) points.push(bent(x, from + (to - from) * i / 8))
    }
    // Half a turn from x to the other side, bulging down or up.
    function turnTo(from, to, y, down) {
      for (var i = 1; i < 12; i++) {
        var a = Math.PI * i / 12
        points.push(bent((from + to) / 2 + (from - to) / 2 * Math.cos(a), y + down * Math.abs(to - from) / 2 * Math.sin(a)))
      }
    }

    // The loose end is its arm: at its side, up at its head to think, out in a wave to speak.
    var scratch = h.thinking * Math.sin(h.turn * 26)
    var arm = [
      bent(-17 + h.thinking * (-4 + 2 * scratch) - h.speaking * (17 + 4 * Math.sin(h.turn * 14)),
        -42 - h.thinking * (28 + 2 * scratch) - h.speaking * (12 + 5 * syllable)),
      bent(-17 - 17 * h.thinking - 5 * h.speaking, -36 - 18 * h.thinking),
      bent(-17, -28),
      bent(-17, -17)
    ]
    for (var j = 0; j <= 14; j++) {
      var t = j / 14
      var u = 1 - t
      var a = [u * u * u, 3 * u * u * t, 3 * u * t * t, t * t * t]
      points.push(Qt.point(
        a[0] * arm[0].x + a[1] * arm[1].x + a[2] * arm[2].x + a[3] * arm[3].x,
        a[0] * arm[0].y + a[1] * arm[1].y + a[2] * arm[2].y + a[3] * arm[3].y))
    }
    turnTo(-17, 15, -17, 1)
    leg(15, -17, -84)
    turnTo(15, -10, -84, -1)
    leg(-10, -84, -24)
    turnTo(-10, 8, -24, 1)
    leg(8, -24, -58)

    function trace(color, width, shift) {
      ctx.beginPath()
      for (var i = 0; i < points.length; i++) ctx.lineTo(points[i].x + shift, points[i].y + shift)
      ctx.strokeStyle = color
      ctx.lineWidth = width
      ctx.stroke()
    }
    trace(edge, 6.4, 0)
    trace(wire, 4.4, 0)
    trace(Qt.lighter(wire, 1.5), 1.2, -0.8)

    // ── The face ──
    var look = Qt.point(
      h.listening * -0.25 + h.thinking * 0.75 * Math.sin(h.turn * 3) + h.speaking * 0.4 * Math.sin(h.turn * 5),
      h.listening * -0.1 - h.thinking * 0.7 + h.speaking * 0.15)
    for (var side = -1; side <= 1; side += 2) {
      var eye = bent(2.5 + side * 11, -76)
      var r = side < 0 ? 9.5 : 8.5
      var open = Math.max(0.08, (1 + 0.12 * voice - 0.12 * h.thinking * (1 - side)) * (1 - blink))

      ctx.save()
      ctx.translate(eye.x, eye.y)
      ctx.scale(1, open)
      ctx.fillStyle = effect.black
      effect.dot(ctx, 0, 0, r + 1)
      ctx.fillStyle = effect.white
      effect.dot(ctx, 0, 0, r)
      ctx.fillStyle = effect.black
      effect.dot(ctx, look.x * r * 0.5, look.y * r * 0.5, r * (0.42 + 0.1 * voice))
      ctx.fillStyle = effect.white
      effect.dot(ctx, look.x * r * 0.5 - 1.3, look.y * r * 0.5 - 1.4, 1.1)
      ctx.restore()

      // Both up to hear better, one up to think, and up and down with the words.
      var raised = 2 * h.listening + 4 * voice + h.thinking * (1 + 3 * side) + h.speaking * (2 + 3 * syllable)
      var tilt = side * (2 - 3 * h.thinking * side)
      ctx.strokeStyle = effect.black
      ctx.lineWidth = 3
      ctx.beginPath()
      ctx.moveTo(eye.x - 7, eye.y - r - 3 - raised - tilt + side * 2)
      ctx.quadraticCurveTo(eye.x, eye.y - r - 8 - raised, eye.x + 7, eye.y - r - 3 - raised + tilt - side * 2)
      ctx.stroke()
    }
  }
}
