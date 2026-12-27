// Temperatures below the identity point count as night light. Keep in sync
// with bin/omarchy-toggle-nightlight, which applies the same threshold and
// config bounds.
var DEFAULT_NIGHT_TEMPERATURE = 4000
var MIN_NIGHT_TEMPERATURE = 1000
var IDENTITY_TEMPERATURE = 6000

function temperatureFromOutput(output) {
  var match = String(output === undefined || output === null ? "" : output).match(/[0-9]+/)
  return match ? Number(match[0]) : null
}

function temperatureFromConfig(value, fallback) {
  var defaultTemp = fallback === undefined ? DEFAULT_NIGHT_TEMPERATURE : fallback
  if (typeof value !== "number" || !isFinite(value) || Math.floor(value) !== value) return defaultTemp
  if (value < MIN_NIGHT_TEMPERATURE || value >= IDENTITY_TEMPERATURE) return defaultTemp
  return value
}

function isNightlight(temperature) {
  return temperature !== null && temperature !== undefined && temperature < IDENTITY_TEMPERATURE
}

if (typeof module !== "undefined") {
  module.exports = {
    DEFAULT_NIGHT_TEMPERATURE: DEFAULT_NIGHT_TEMPERATURE,
    MIN_NIGHT_TEMPERATURE: MIN_NIGHT_TEMPERATURE,
    IDENTITY_TEMPERATURE: IDENTITY_TEMPERATURE,
    temperatureFromOutput: temperatureFromOutput,
    temperatureFromConfig: temperatureFromConfig,
    isNightlight: isNightlight
  }
}
