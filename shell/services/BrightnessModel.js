// High-range backlights (e.g. 1000-nit Mini-LED and fine-step PWM panels) map
// linearly to luminance; match omarchy-brightness-display's perceptual curve
// (-e2.5 -n 1) once max_brightness >= 1000.
var PERCEPTUAL_MAX_THRESHOLD = 1000
var PERCEPTUAL_EXPONENT = 2.5

function usePerceptualScale(max) {
  return max >= PERCEPTUAL_MAX_THRESHOLD
}

function levelToPercent(level, max) {
  if (!(max > 0) || !(level > 0)) return 0
  if (usePerceptualScale(max)) {
    return Math.min(100, Math.round(Math.pow(level / max, 1 / PERCEPTUAL_EXPONENT) * 100))
  }
  return Math.min(100, Math.round(100 * level / max))
}

function percentToLevel(percent, max) {
  if (!(max > 0) || percent <= 0) return 0
  if (usePerceptualScale(max)) {
    return Math.max(1, Math.min(max, Math.round(max * Math.pow(percent / 100, PERCEPTUAL_EXPONENT))))
  }
  return Math.min(max, Math.round(max * percent / 100))
}

// omarchy-brightness-display's steps for the brightness keys: 1% at or below
// 5%, otherwise 5%, kept between 1% and 100%.
function brightnessKeyTarget(action, current) {
  if (action === "raise") return Math.min(current < 5 ? current + 1 : current + 5, 100)
  return Math.max(current <= 5 ? current - 1 : current - 5, 1)
}

function brightnessKeyCommand(device, action, level, max) {
  var current = levelToPercent(level, max)
  var target = brightnessKeyTarget(action, current)
  if (!usePerceptualScale(max)) {
    return ["brightnessctl", "-q", "-d", device, "set", target + "%"]
  }
  var predicted = percentToLevel(target, max)
  if (action === "raise" && level < max && predicted <= level) {
    return ["brightnessctl", "-q", "-d", device, "set", String(level + 1)]
  }
  if (action === "lower" && level > 1 && predicted >= level) {
    return ["brightnessctl", "-q", "-d", device, "set", String(level - 1)]
  }
  return ["brightnessctl", "-q", "-d", device, "-e2.5", "-n", "1", "set", target + "%"]
}

if (typeof module !== "undefined") {
  module.exports = {
    PERCEPTUAL_MAX_THRESHOLD: PERCEPTUAL_MAX_THRESHOLD,
    PERCEPTUAL_EXPONENT: PERCEPTUAL_EXPONENT,
    usePerceptualScale: usePerceptualScale,
    levelToPercent: levelToPercent,
    percentToLevel: percentToLevel,
    brightnessKeyTarget: brightnessKeyTarget,
    brightnessKeyCommand: brightnessKeyCommand
  }
}
