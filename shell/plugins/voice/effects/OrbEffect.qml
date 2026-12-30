// Omarchy Voice Effect · Orb
//
// A ball of glass with colored water in it. The water draws the user's voice
// on its surface while listening, swirls and bubbles while thinking, and fills
// the ball with light that rings out of it while Omi speaks.
import QtQuick
import qs.Commons
import qs.plugins.voice.effects

CornerEffect {
  id: effect

  stopAt: Qt.point(83, 19)

  readonly property color white: "white"

  draw: function(ctx, h, w, ht) {
    var full = 2 * Math.PI
    var syllable = 0.6 + 0.4 * Math.sin(h.turn * 23) * Math.sin(h.turn * 7 + 1)
    var r = effect.px(24) * (1 + 0.015 * Math.sin(h.turn * 4) + 0.04 * h.speaking * syllable)
    var c = w / 2
    var m = ht / 2 - effect.px(3)

    // The light it throws on the ground.
    ctx.save()
    ctx.translate(c, m + r * 1.06)
    ctx.scale(1, 0.26)
    var ground = ctx.createRadialGradient(0, 0, 0, 0, 0, r * 1.15)
    ground.addColorStop(0, Util.alpha(h.glowCool, 0.6))
    ground.addColorStop(0.5, Util.alpha(h.phaseColor, 0.3))
    ground.addColorStop(1, Util.alpha(h.phaseColor, 0))
    ctx.fillStyle = ground
    effect.dot(ctx, 0, 0, r * 1.15)
    ctx.restore()

    // Omi's words, ringing out of it. Whole laps of the clock, so it can start over unseen.
    if (h.speaking > 0.01) {
      ctx.strokeStyle = h.phaseColor
      for (var e = 0; e < 3; e++) {
        var lap = (h.clock * 16 + e / 3) % 1
        ctx.lineWidth = effect.hair * (2.4 - 1.6 * lap)
        ctx.globalAlpha = h.speaking * Math.min(1, lap * 8) * (1 - lap) * (1 - lap)
        ctx.beginPath()
        ctx.arc(c, m, Math.min(c - ctx.lineWidth, r * (1.04 + 0.5 * lap)), 0, full)
        ctx.stroke()
      }
      ctx.globalAlpha = 1
    }

    ctx.save()
    ctx.beginPath()
    ctx.arc(c, m, r, 0, full)
    ctx.clip()

    // Empty glass: clear in the middle, tinted towards the rim.
    var glass = ctx.createRadialGradient(c, m, 0, c, m, r)
    glass.addColorStop(0, Util.alpha(h.mist, 0.25))
    glass.addColorStop(0.7, Util.alpha(h.phaseColor, 0.25))
    glass.addColorStop(1, Util.alpha(h.glowWarm, 0.7))
    ctx.fillStyle = glass
    ctx.fillRect(c - r, m - r, 2 * r, 2 * r)

    // The water, a paler wave behind a deeper one.
    var level = m + r - 2 * r * (0.46 + 0.04 * h.listening + 0.06 * h.thinking + 0.3 * h.speaking)
    var water = ctx.createLinearGradient(0, m + r, 0, m - r)
    water.addColorStop(0, h.glowCool)
    water.addColorStop(0.5, h.phaseColor)
    water.addColorStop(1, h.glowWarm)
    ctx.strokeStyle = Qt.rgba(1, 1, 1, 0.55)
    ctx.lineWidth = effect.hair
    for (var layer = 1; layer >= 0; layer--) {
      ctx.beginPath()
      ctx.moveTo(c - r, m + r)
      for (var k = 0; k <= 28; k++) {
        var u = k / 14 - 1
        var calm = 0.035 * Math.sin(u * 4 + h.turn * 5 + layer * 2)
        var voice = 0.55 * h.voiceAt(Math.abs(u) * 0.3 + layer * 0.06) * (1 - 0.6 * u * u)
        var swirl = 0.3 * Math.sin(u * 2.3 - h.turn * 8 + layer * 0.9)
        var words = (0.08 * Math.sin(u * 9 + h.turn * 23 + layer * 2) + 0.05 * Math.sin(u * 5 - h.turn * 17)) * syllable
        ctx.lineTo(c + u * r, level - r * (calm + h.listening * voice + h.thinking * swirl + h.speaking * words))
      }
      ctx.lineTo(c + r, m + r)
      ctx.closePath()
      ctx.globalAlpha = layer ? 0.45 : 0.95
      ctx.fillStyle = water
      ctx.fill()
      ctx.stroke()
    }

    // Bubbles rising through it.
    if (h.thinking > 0.01) {
      ctx.strokeStyle = effect.white
      ctx.lineWidth = effect.hair
      for (var b = 0; b < 6; b++) {
        var rise = (h.clock * (10 + 4 * (b % 3)) + b * 0.37) % 1
        ctx.globalAlpha = h.thinking * Math.sin(Math.PI * rise) * 0.9
        ctx.beginPath()
        ctx.arc(c + r * (0.55 * Math.sin(b * 2.4) + 0.06 * Math.sin(h.turn * 16 + b)), m + r * (0.85 - 0.75 * rise),
          r * (0.05 + 0.025 * (b % 3)), 0, full)
        ctx.stroke()
      }
    }

    // The light inside while it speaks.
    ctx.globalAlpha = h.speaking * (0.45 + 0.55 * syllable)
    var core = ctx.createRadialGradient(c, m + r * 0.1, 0, c, m + r * 0.1, r * 0.9)
    core.addColorStop(0, Qt.rgba(1, 1, 1, 0.75))
    core.addColorStop(0.35, Qt.rgba(1, 1, 1, 0.25))
    core.addColorStop(1, Qt.rgba(1, 1, 1, 0))
    ctx.fillStyle = core
    ctx.fillRect(c - r, m - r, 2 * r, 2 * r)
    ctx.globalAlpha = 1

    // Round: darker towards the rim, with the light gathered at the bottom.
    var round = ctx.createRadialGradient(c, m - r * 0.15, r * 0.55, c, m, r)
    round.addColorStop(0, Util.alpha(h.glowWarm, 0))
    round.addColorStop(1, Util.alpha(Qt.darker(h.glowWarm, 1.9), 0.7))
    ctx.fillStyle = round
    ctx.fillRect(c - r, m - r, 2 * r, 2 * r)
    var pool = ctx.createRadialGradient(c, m + r * 0.8, 0, c, m + r * 0.8, r * 0.6)
    pool.addColorStop(0, Qt.rgba(1, 1, 1, 0.45))
    pool.addColorStop(1, Qt.rgba(1, 1, 1, 0))
    ctx.fillStyle = pool
    ctx.fillRect(c - r, m, 2 * r, r)

    // The window it reflects.
    ctx.translate(c, m - r * 0.62)
    ctx.scale(1, 0.46)
    var shine = ctx.createLinearGradient(0, -r * 0.56, 0, r * 0.56)
    shine.addColorStop(0, Qt.rgba(1, 1, 1, 0.95))
    shine.addColorStop(1, Qt.rgba(1, 1, 1, 0.02))
    ctx.fillStyle = shine
    effect.dot(ctx, 0, 0, r * 0.56)
    ctx.restore()

    ctx.strokeStyle = Util.alpha(Qt.darker(h.glowWarm, 1.6), 0.8)
    ctx.lineWidth = effect.hair
    ctx.beginPath()
    ctx.arc(c, m, r - effect.hair / 2, 0, full)
    ctx.stroke()
  }
}
