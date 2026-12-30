// Omarchy Voice Effect · Orb
//
// A glossy ball of colored glass. It swells with the user's voice and sends out
// a ripple while listening, a light circles inside it while thinking, and it
// wobbles with Omi's words while speaking.
import QtQuick
import qs.Commons
import qs.plugins.voice.effects

CornerEffect {
  id: effect

  stopAt: Qt.point(83, 21)

  draw: function(ctx, h, w, ht) {
    var c = w / 2
    var full = 2 * Math.PI
    var breath = Math.sin(h.turn * 4)
    var syllable = Math.sin(h.turn * 23) * Math.sin(h.turn * 7 + 1)
    var r = effect.px(23) * (1 + 0.02 * breath + 0.2 * h.listening * h.voiceLevel + 0.07 * h.speaking * syllable)

    // Light on what is behind it.
    var glow = ctx.createRadialGradient(c, c, r * 0.8, c, c, r * 1.7)
    glow.addColorStop(0, Util.alpha(h.phaseColor, 0.5))
    glow.addColorStop(0.4, Util.alpha(h.phaseColor, 0.16 + 0.1 * h.speaking))
    glow.addColorStop(1, Util.alpha(h.phaseColor, 0))
    ctx.fillStyle = glow
    ctx.fillRect(0, 0, w, ht)

    // The voice, travelling out as it fades.
    if (h.listening > 0.01) {
      ctx.strokeStyle = h.phaseColor
      ctx.lineWidth = effect.hair * 1.6
      for (var e = 1; e <= 4; e++) {
        ctx.globalAlpha = h.listening * h.voiceAt(e / 5) * (1 - e / 5)
        ctx.beginPath()
        ctx.arc(c, c, Math.min(c - ctx.lineWidth, r + effect.px(5.5) * e), 0, full)
        ctx.stroke()
      }
    }

    ctx.globalAlpha = 1
    ctx.save()
    ctx.beginPath()
    for (var k = 0; k <= 72; k++) {
      var a = k / 72 * full
      var rr = r * (1 + 0.035 * h.speaking * (Math.sin(3 * a + h.turn * 11) + 0.6 * Math.sin(5 * a - h.turn * 17)))
      if (k === 0) ctx.moveTo(c + rr * Math.cos(a), c + rr * Math.sin(a))
      else ctx.lineTo(c + rr * Math.cos(a), c + rr * Math.sin(a))
    }
    ctx.closePath()
    ctx.clip()

    // Dark at the top and lit from below, as light falls through glass.
    var glass = ctx.createRadialGradient(c, c + r * 0.75, r * 0.1, c, c + r * 0.1, r * 1.35)
    glass.addColorStop(0, Qt.lighter(h.glowCool, 1.5))
    glass.addColorStop(0.45, h.phaseColor)
    glass.addColorStop(1, Qt.darker(h.glowWarm, 1.5))
    ctx.fillStyle = glass
    ctx.fillRect(0, 0, w, ht)

    if (h.thinking > 0.01) {
      var x = c + r * 0.55 * Math.cos(h.turn * 9)
      var y = c + r * 0.55 * Math.sin(h.turn * 9)
      var spark = ctx.createRadialGradient(x, y, 0, x, y, r * 0.75)
      spark.addColorStop(0, Qt.rgba(1, 1, 1, 0.95))
      spark.addColorStop(0.3, Qt.rgba(1, 1, 1, 0.4))
      spark.addColorStop(1, Qt.rgba(1, 1, 1, 0))
      ctx.globalAlpha = h.thinking
      ctx.fillStyle = spark
      ctx.fillRect(0, 0, w, ht)
      ctx.globalAlpha = 1
    }

    // The window it reflects.
    ctx.save()
    ctx.translate(c, c - r * 0.5)
    ctx.scale(1, 0.58)
    var shine = ctx.createLinearGradient(0, -r * 0.72, 0, r * 0.72)
    shine.addColorStop(0, Qt.rgba(1, 1, 1, 0.9))
    shine.addColorStop(1, Qt.rgba(1, 1, 1, 0.08))
    ctx.fillStyle = shine
    effect.dot(ctx, 0, 0, r * 0.72)
    ctx.restore()
    ctx.restore()
  }
}
