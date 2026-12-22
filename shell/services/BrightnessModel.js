// omarchy-brightness-display's steps for the brightness keys: 1% at or below
// 5%, otherwise 5%, kept between 1% and 100%.
function brightnessKeyTarget(action, level, max) {
  var current = Math.round(100 * level / max)
  if (action === "raise") {
    var target = Math.min(current < 5 ? current + 1 : current + 5, 100)
    // A percentage target can round back to the current raw level.
    if (level < max && Math.round(target * max / 100) <= level) return String(level + 1)
    return target + "%"
  }
  return Math.max(current <= 5 ? current - 1 : current - 5, 1) + "%"
}

if (typeof module !== "undefined") {
  module.exports = {
    brightnessKeyTarget: brightnessKeyTarget
  }
}
