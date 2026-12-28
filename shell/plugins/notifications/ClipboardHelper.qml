// Sensitive clipboard helper for detected verification codes: copies with
// --sensitive, clears after 60s if unchanged, and closes single-code toasts
// briefly after the tick is shown.

import QtQuick
import Quickshell.Io

Item {
  id: helper
  visible: false

  required property var host
  required property var toastsModel

  // A code is kept out of clipboard history (--sensitive) and cleared after a
  // while, but only if it is still what is on the clipboard.
  property string secretHeld: ""

  Process {
    id: clipProc
    running: false
  }

  function runClip(args) {
    clipProc.running = false
    clipProc.command = args
    clipProc.running = true
  }

  function copySecret(text) {
    var value = String(text || "")
    if (!value || value.length > 64) return
    runClip(["wl-copy", "--sensitive", "--", value])
    secretHeld = value
    secretLife.restart()
  }

  Timer {
    id: secretLife
    interval: 60000
    onTriggered: clipReader.running = true
  }

  Process {
    id: clipReader
    running: false
    command: ["wl-paste", "--no-newline"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        if (String(text) === helper.secretHeld && helper.secretHeld)
          helper.runClip(["wl-copy", "--clear"])
        helper.secretHeld = ""
      }
    }
  }

  function copyCode(value, key) {
    var at = host.rowIndexFor(String(key || ""))
    var codes = at >= 0 ? String(toastsModel.get(at).codes) : ""
    if (at < 0 || codes.split(" ").indexOf(String(value)) < 0) return
    copySecret(value)
    // A copied code finishes its card unless it carried several, a moment
    // after the press so the button's tick is seen.
    if (codes.indexOf(" ") <= 0) codeTaken.keys = codeTaken.keys.concat([String(key)])
  }

  Timer {
    id: codeTaken
    property var keys: []
    interval: 900
    repeat: true
    running: keys.length > 0
    onTriggered: {
      var pending = keys
      keys = []
      for (var i = 0; i < pending.length; i++)
        helper.host.closeToast(pending[i], "activated")
    }
  }
}
