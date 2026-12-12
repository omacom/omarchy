import QtQuick

// The fingerprint reader as the login screen (greeter.qml) follows it, for
// Splash.qml to draw (Fingerprint.qml) and hint at. pam_fprintd's messages say
// whether the reader listens, and fprintd's finger-present whether a finger is
// on it, so the ridges stay still until one is.
QtObject {
  id: reader

  // off: no reader in PAM's stack (none set up, the lid shut). listening,
  // retry (a touch that didn't match, for a moment), success, or ended (the
  // reader's window closed; Enter on an empty field opens another).
  property string status: "off"
  property bool fingerOn: false
  onStatusChanged: if (status !== "listening" && status !== "retry") fingerOn = false

  readonly property string mode: status === "listening" ? (fingerOn ? "reading" : "ready") : status
  readonly property string hint: {
    switch (mode) {
    case "ready":
    case "reading": return "Touch the fingerprint sensor or type your password"
    case "retry": return "Not recognized, try again"
    case "ended": return "Press Enter to scan your fingerprint again"
    default: return ""
    }
  }

  readonly property Timer _retryShown: Timer {
    interval: 900
    onTriggered: if (reader.status === "retry") reader.status = "listening"
  }

  // A PAM message that asks for nothing. pam_fprintd sends its window running
  // out ("Verification timed out") as info, as it does "Place your finger…",
  // so they're told apart by text. A no-match ("Failed to match fingerprint")
  // keeps it listening for the next touch.
  function message(text, error) {
    if (/timed out/i.test(text)) {
      end()
    } else if (error || /fail|match|again/i.test(text)) {
      if (status === "off") return
      status = "retry"
      _retryShown.restart()
    } else {
      status = "listening"
    }
  }

  // PAM asked for the password, or the conversation ended: the window, if
  // there was one, is over.
  function end() {
    if (status !== "off" && status !== "success") status = "ended"
  }

  // fprintd's PropertiesChanged, as `gdbus monitor` prints it.
  function fprintd(line) {
    const present = /'finger-present': <(true|false)>/.exec(line)
    if (present) fingerOn = present[1] === "true" && (status === "listening" || status === "retry")
  }
}
