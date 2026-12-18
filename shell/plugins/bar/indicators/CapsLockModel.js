// Caps Lock state parsing for the bar indicator, kept Qt-free so it can be
// unit tested under node (test/shell.d/capslock-indicator-test.sh).

// Match KeyboardLayoutModel.js so virtual keyboards (such as fcitx5) and
// non-keyboard button devices never mask or spoof real keyboard lock state.
var UNTYPED_KEYBOARDS = /^(hl-virtual-keyboard|power-button|sleep-button|lid-switch|video-bus)|(-wmi-hotkeys|-wireless-radio-control)(-\d+)?$/

function isTypedKeyboard(name) {
  return !UNTYPED_KEYBOARDS.test(String(name || ""))
}

function isCapsLockActive(keyboards) {
  if (!Array.isArray(keyboards)) return false

  for (var i = 0; i < keyboards.length; i++) {
    var kb = keyboards[i]
    if (!kb || !isTypedKeyboard(kb.name)) continue
    if (kb.capsLock === true) return true
  }

  return false
}

function parseCapsLockState(rawJson) {
  var parsed
  try {
    parsed = JSON.parse(rawJson || "{}")
  } catch (error) {
    return { ok: false, active: false }
  }

  if (!parsed || !Array.isArray(parsed.keyboards)) {
    return { ok: false, active: false }
  }

  return {
    ok: true,
    active: isCapsLockActive(parsed.keyboards)
  }
}

if (typeof module !== "undefined") {
  module.exports = {
    isTypedKeyboard: isTypedKeyboard,
    isCapsLockActive: isCapsLockActive,
    parseCapsLockState: parseCapsLockState
  }
}
