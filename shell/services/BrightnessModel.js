function brightnessKeyTarget(action, current) {
  if (action === "raise") return Math.min(current < 5 ? current + 1 : current + 5, 100)
  return Math.max(current <= 5 ? current - 1 : current - 5, 0)
}

if (typeof module !== "undefined") {
  module.exports = {
    brightnessKeyTarget: brightnessKeyTarget
  }
}
