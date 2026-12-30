// What the Screenrecord menu's switches add up to. `state` holds which of
// webcam, speaker, screen and microphone are on.

// The command that records them, or "" when nothing is on.
function recordCommand(state) {
  var audio = (state.speaker ? " --with-desktop-audio" : "") + (state.microphone ? " --with-microphone-audio" : "")

  // Asks which webcam to use when there are several.
  if (state.webcam)
    return "omarchy-capture-screenrecording-with-webcam " + (state.screen ? "--with-webcam" : "--webcam-only") + audio
  if (state.screen) return "omarchy-capture-screenrecording" + audio
  return audio ? "omarchy-capture-screenrecording --audio-only" + audio : ""
}

// The switches that are on and can record: one whose device is gone counts as off.
function effective(wanted, available) {
  var state = {}
  for (var key in wanted) state[key] = !!wanted[key] && available[key] !== false
  return state
}

if (typeof module !== "undefined") {
  module.exports = { recordCommand: recordCommand, effective: effective }
}
