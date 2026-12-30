// Omarchy Voice Effect · Harmonic Ribbons
//
// Four subtle ribbons of light floating in the lower-right corner, pinched to
// nothing at both ends so they start and stop nowhere. They lie together as
// one slow-breathing thread while listening, plait into a braid while
// thinking, and open into quiet vocal peaks while speaking.
import QtQuick
import qs.Commons
import qs.plugins.voice.effects

CornerEffect {
  id: effect

  naturalWidth: 220
  naturalHeight: 62
  mistWidth: 1.25
  mistHeight: 1.9

  readonly property real stride: Math.max(2, effect.px(3))

  function taper(u) {
    var s = Math.sin(Math.PI * Math.max(0.0, Math.min(1.0, u)))
    return s * s
  }

  draw: function(ctx, h, w, ht) {
    var turn = h.turn
    var L = h.listening
    var T = h.thinking
    var S = h.speaking
    var R = h.resting
    var breath = 0.5 + 0.5 * Math.sin(turn * 4)
    var syllable = 0.72 + 0.28 * Math.sin(turn * 11) * Math.sin(turn * 3 + 1.0)
    // The user's voice while listening: the ribbons carry it as a wave, newest
    // at the middle and travelling out to both ends as it fades.
    var V = L * h.voiceLevel
    var energy = R * 0.38 + L * (0.55 + 0.18 * breath) + T * 0.68 + S * (0.78 + 0.18 * syllable) + 0.2 * V
    ctx.globalCompositeOperation = h.lightBlend
    var mid = ht / 2
    var full = 2 * Math.PI

    // Soft air around the ribbons, tightly contained.
    ctx.save()
    ctx.translate(w / 2, mid)
    ctx.scale(1, 0.72 * ht / w)
    var air = ctx.createRadialGradient(0, 0, 0, 0, 0, w / 2)
    air.addColorStop(0.0, Util.alpha(h.phaseColor, 0.34 * energy))
    air.addColorStop(0.35, Util.alpha(h.phaseColor, 0.18 * energy))
    air.addColorStop(0.68, Util.alpha(h.glowCool, 0.07 * energy))
    air.addColorStop(1.0, Util.alpha(h.glowWarm, 0.0))
    ctx.fillStyle = air
    ctx.fillRect(-w / 2, -w / 2, w, w)
    ctx.restore()

    var tones = [h.glowCool, h.glowWarm, h.phaseColor, h.glowCore]
    var share = [1.0, 0.84, 0.66, 0.4]
    ctx.lineJoin = "round"
    ctx.lineCap = "round"
    for (var r = 0; r < 4; r++) {
      var tone = tones[r]
      var stress = 0.74 + 0.26 * Math.sin(turn * (9 + r) + r * 1.7)
      var ys = []
      for (var x = 0; x <= w; x += effect.stride) {
        var u = x / w
        var still = 0.06 * Math.sin(u * full + r * 1.3)
        var calm = (0.14 + 0.09 * breath) * Math.sin(u * full * 1.25 + turn * 2 + r * 0.7)
          + 0.05 * Math.sin(u * full * 3 - turn * 3 + r * 1.9)
        var braid = r < 3
          ? 0.48 * Math.sin(u * full * 2 - turn * 6 + r * full / 3)
          : 0.16 * Math.sin(u * full * 4 - turn * 12)
        var voice = share[r] * (0.68 * Math.sin(u * full * (1.5 + r * 0.5) + turn * (7 + 2 * r) + r)
          + 0.28 * Math.sin(u * full * (4 + r) - turn * (13 + r) + r * 2.0)) * stress * syllable
        ys.push(mid + mid * 0.9 * effect.taper(u) * (R * still + L * calm + T * braid + S * voice))
      }

      var along = ctx.createLinearGradient(0, 0, w, 0)
      along.addColorStop(0.0, Util.alpha(tone, 0.0))
      along.addColorStop(0.18, Util.alpha(tone, 0.58))
      along.addColorStop(0.5, Util.alpha(Qt.lighter(tone, 1.15), 1.0))
      along.addColorStop(0.82, Util.alpha(tone, 0.58))
      along.addColorStop(1.0, Util.alpha(tone, 0.0))

      ctx.beginPath()
      ctx.moveTo(0, mid)
      for (var p = 0; p < ys.length; p++) ctx.lineTo(p * effect.stride, ys[p])
      ctx.lineTo(w, mid)
      ctx.closePath()
      ctx.fillStyle = along
      ctx.globalAlpha = r < 3 ? 0.1 + 0.1 * S + 0.05 * T : 0.0
      if (ctx.globalAlpha > 0) ctx.fill()

      ctx.beginPath()
      ctx.moveTo(0, ys[0])
      for (var q = 1; q < ys.length; q++) ctx.lineTo(q * effect.stride, ys[q])
      ctx.strokeStyle = along
      var sleeves = r < 3 ? [[10, 0.08], [4.5, 0.2], [1.4, 0.92]] : [[6, 0.12], [2.6, 0.34], [1.1, 1.0]]
      for (var i = 0; i < sleeves.length; i++) {
        ctx.lineWidth = effect.hair * sleeves[i][0]
        ctx.globalAlpha = sleeves[i][1] * (0.55 + 0.45 * energy)
        ctx.stroke()
      }
    }

    // Listening: a row of bars along the middle meters the user's voice,
    // the newest sound at the centre travelling out to both ends as it
    // fades. Unlike speaking, which moves the ribbons, the bars carry it.
    if (L > 0.01) {
      var bars = 21
      var gap = w / (bars + 1)
      ctx.lineCap = "round"
      ctx.lineWidth = effect.hair * 1.8
      for (var b = 0; b < bars; b++) {
        var bx = gap * (b + 1)
        var fromMiddle = Math.abs(b - (bars - 1) / 2) / ((bars - 1) / 2)
        var heard = h.voiceAt(fromMiddle)
        var half = effect.hair * 0.4 + mid * 0.62 * heard * effect.taper(bx / w)
        ctx.strokeStyle = heard > 0.45 ? h.glowCore : h.phaseColor
        // At rest the bars are barely there; only speech draws them out.
        ctx.globalAlpha = L * (0.08 + 0.92 * Math.min(1, heard * 1.6))
        ctx.beginPath()
        ctx.moveTo(bx, mid - half)
        ctx.lineTo(bx, mid + half)
        ctx.stroke()
      }
    }
  }
}
