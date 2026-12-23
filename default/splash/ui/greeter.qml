import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Greetd

// The login screen. greetd runs it as the greeter user under Hyprland
// (default/splash/greeter) on the boot splash's own window: the logo and the
// password field, for the one user greetd's configuration names
// (omarchy-system-login writes it). greetd checks the password through PAM and
// starts that user's session.
//
// With a fingerprint enrolled, the reader listens too. greetd's PAM is one
// conversation, one module at a time, and nothing cuts a scan short, so the
// screen holds two kinds of conversation (etc/pam.d/omarchy-login, through
// omarchy-login-fingerprint): the reader's, a few seconds of pam_fprintd that
// end there, match or not, opened one after another so the reader is always
// whenever the field is up; and the password's, opened on Enter, which PAM
// asks for at once. A password submitted while the reader listens waits out
// the rest of its few seconds. Without
// fprintd or a print, PAM asks for the password even in the reader's, and the
// screen goes on with the password alone.
ShellRoot {
  id: root

  readonly property string user: Quickshell.env("OMARCHY_GREETER_USER") ?? ""
  // default/splash/login-session, which autologin starts too.
  readonly property var session: ["/usr/share/omarchy/default/splash/login-session"]

  // password: the field. checking: the field, locked, while PAM checks the
  // password in it (and the dots pulse, Splash.qml), so a refused one shakes
  // where it was typed. progress: once PAM has let the user in, while greetd
  // starts the session.
  property string phase: "password"
  readonly property Password password: Password {
    editable: root.phase === "password"
  }
  property real progress: 0

  // The conversation greetd holds: none (""), the reader's or the password's.
  property string kind: ""
  // PAM is waiting for the password, and whether this conversation had one.
  property bool asked: false
  property bool answered: false
  // PAM let the user in without asking anything (no password set): the
  // session waits for Enter.
  property bool held: false
  // greetd errors in a row, so one that keeps failing isn't retried forever.
  property int errors: 0

  readonly property Reader reader: Reader {}
  // pam_fprintd spoke in this conversation.
  property bool heard: false
  // Reader's conversations in a row that failed without a word: the reader
  // held by another program (a driver still letting go after the last login,
  // say). They're tried again, further apart, and after four the reader waits
  // for Enter on the empty field. Without fprintd or a print, the gate sends
  // even the first to the password (a prompt, below).
  property int silent: 0
  readonly property var silentWaits: [3000, 10000, 30000]
  readonly property bool readerGone: silent > silentWaits.length
  // Touches that didn't match. After five the reader stops, as Touch ID does,
  // and only the password signs in.
  property int misses: 0
  readonly property int maxMisses: 5

  // omarchy-login-fingerprint's: there while the next conversation is the
  // reader's.
  readonly property string runtime: Quickshell.env("XDG_RUNTIME_DIR") ?? ""
  readonly property string flag: runtime + "/omarchy-login-fingerprint"

  readonly property bool listening: reader.status === "listening" || reader.status === "retry"
  // A submitted password PAM hasn't asked for yet.
  readonly property bool queued: phase === "checking" && !answered
  // For Splash.qml, under the field, steady while a password is checked. A
  // reader between tries shows dimmed, and asks for Enter only once it has
  // stopped trying.
  readonly property string fingerprint: phase === "progress" && reader.status === "ended" ? "off" : reader.mode
  readonly property string message: {
    if (phase === "progress") return ""
    if (misses >= maxMisses) return "Too many tries, type your password"
    if (reader.status === "ended" && !readerGone) return ""
    return reader.hint
  }

  // The layouts default/splash/greeter exported, which Hyprland switches
  // between on a click or Shift+Tab (Splash.qml).
  readonly property Layouts layouts: Layouts {
    layout: Quickshell.env("OMARCHY_SPLASH_XKBLAYOUT") ?? ""
    variant: Quickshell.env("OMARCHY_SPLASH_XKBVARIANT") ?? ""
    onIndexChanged: {
      switchLayout.command = ["hyprctl", "switchxkblayout", "all", String(index)]
      switchLayout.running = true
    }
  }

  // switchxkblayout is a hyprctl command rather than a dispatcher. A click
  // while one runs has the latest start once it ends, so they land in order.
  Process {
    id: switchLayout
  }

  readonly property var colors: theme.colors

  function canListen() {
    return runtime !== "" && !readerGone && misses < maxMisses && phase !== "progress"
  }

  // The next conversation, once greetd holds none: the password's for one
  // submitted, else the reader's while it may listen.
  function next() {
    if (user === "" || kind !== "" || Greetd.state !== GreetdState.Inactive) return
    if (queued) {
      open("password")
    } else if (canListen()) {
      open("reader")
    } else {
      reader.end()
      if (misses >= maxMisses || runtime === "") reader.status = "off"
    }
  }

  // next() from a submit: at once, unless a conversation has just ended, when it
  // waits out beginAfterEnd's 300 ms (but not a silent reader's longer wait).
  function nextSoon() {
    if (!beginAfterEnd.running) {
      next()
    } else if (errors === 0 && beginAfterEnd.interval > 300) {
      beginAfterEnd.interval = 300
      beginAfterEnd.restart()
    }
  }

  // A silent reader is tried again after a while; a password waiting for its
  // conversation goes after the usual gap.
  function scheduleNext() {
    const wait = !queued && silent > 0 && silent <= silentWaits.length ? silentWaits[silent - 1] : 300
    beginAfterEnd.interval = errors > 0 ? 1500 : wait
    beginAfterEnd.restart()
  }

  // Tells PAM which kind through the gate's file, then opens it.
  function open(which) {
    kind = which
    asked = false
    answered = false
    held = false
    heard = false
    flagWrite.command = which === "reader" ? ["sh", "-c", ": > \"$1\"", "sh", flag] : ["rm", "-f", "--", flag]
    flagWrite.running = true
  }

  Process {
    id: flagWrite
    // A file that couldn't be written only leaves the password to ask for.
    onExited: if (root.kind !== "" && Greetd.state === GreetdState.Inactive) Greetd.createSession(root.user)
  }

  Component.onCompleted: next()

  // There is no console to fall back to here, as there is at boot.
  function dismiss() {
    password.clear()
  }

  function submit() {
    if (phase !== "password") return
    if (held) {
      held = false
      launch()
      return
    }
    if (password.text === "") {
      // Enter on an empty field tries a reader that stopped trying again.
      if (readerGone) {
        silent = 0
        nextSoon()
      }
      return
    }
    password.revealed = false
    phase = "checking"
    if (asked) {
      answer()
    } else {
      // Now, or once the reader's few seconds are over (onStateChanged).
      nextSoon()
    }
  }

  function launch() {
    if (Greetd.state !== GreetdState.ReadyToLaunch) {
      // greetd's answer went astray: back to the field, and a new conversation.
      refuse()
      if (Greetd.state === GreetdState.Inactive) {
        kind = ""
        scheduleNext()
      } else {
        Greetd.cancelSession()
      }
      return
    }
    password.take()
    reader.status = "off"
    phase = "progress"
    fakeProgress.restart()
    Greetd.launch(session, [], true)
  }

  function answer() {
    asked = false
    answered = true
    Greetd.respond(password.text)
  }

  // Hyprland hides its pointer (greeter.lua) until it has moved with the field
  // up (Splash.qml); then it shows until it rests 3 seconds or a key is typed.
  function showPointer() {
    pointerOn.running = true
  }

  Process {
    id: pointerOn
    command: ["hyprctl", "eval", "hl.config({ cursor = { invisible = false } })"]
  }

  function refuse() {
    if (phase !== "password") password.take()
    password.failed = true
    phase = "password"
    fakeProgress.stop()
    progress = 0
  }

  // The check mark shows before the progress bar takes the field's place.
  Timer {
    id: launchAfterCheck
    interval: 650
    onTriggered: root.launch()
  }

  // A conversation starts a moment after the last one ends, never at once:
  // Quickshell takes greetd's answer to cancelling for the next conversation's
  // when that is already under way, and lets a login through that PAM never
  // granted (greetd refuses to start it, leaving the screen stuck).
  Timer {
    id: beginAfterEnd
    interval: 300
    onTriggered: root.next()
  }

  Connections {
    target: Greetd

    function onAuthMessage(message, error, responseRequired, echoResponse) {
      root.errors = 0
      if (!responseRequired) {
        if (root.kind !== "reader") return
        root.heard = true
        root.silent = 0
        // Its few seconds running out ends the conversation; the next listens
        // on (onStateChanged).
        if (/timed out/i.test(message)) return
        if (/match/i.test(message)) root.misses += 1
        root.reader.message(message, error)
        return
      }
      // PAM asks for the password once. Anything it asks after that (a new
      // password for an expired one, say) has no answer here.
      if (root.answered) {
        Greetd.cancelSession()
        root.refuse()
        return
      }
      // A reader's conversation that asks for the password went past the gate
      // (the lid shut): it is the password's now, and is answered, never left.
      if (root.kind === "reader") {
        root.kind = "password"
        root.reader.status = "off"
      }
      root.asked = true
      if (root.phase === "checking") root.answer()
    }

    function onReadyToLaunch() {
      root.errors = 0
      if (root.answered) {
        root.launch()
      } else if (root.kind === "reader" && root.misses >= root.maxMisses) {
        // pam_fprintd had tries left after the fifth miss; the screen has
        // stopped taking a finger, so this match ends unused.
        Greetd.cancelSession()
      } else if (root.kind === "reader" && root.heard) {
        // A fingerprint, with or without a password waiting behind it.
        root.password.take()
        root.phase = "password"
        root.reader.status = "success"
        launchAfterCheck.start()
      } else if (root.phase === "checking") {
        root.launch()
      } else {
        root.held = true
      }
    }

    function onAuthFailure(message) {
      // The reader's few seconds ran out, or its touches didn't match: no
      // password was refused. One that failed without a word has no reader.
      if (root.kind === "reader") {
        if (!root.heard) {
          root.silent += 1
          root.reader.end()
          // A reader silent from the start never left "off"; once its retries
          // are over it still asks for Enter, which tries it again.
          if (root.readerGone) root.reader.status = "ended"
        }
        return
      }
      root.refuse()
    }

    function onError(error) {
      // Quickshell cancels a conversation PAM has already ended after a
      // refused password, and greetd's worker is gone by then.
      if (Greetd.state === GreetdState.Inactive) return
      console.warn("greetd:", error)
      if (root.phase !== "password") root.refuse()
      root.errors += 1
    }

    function onStateChanged() {
      if (Greetd.state !== GreetdState.Inactive) return
      // A password PAM had will get no answer now; one it hasn't asked for
      // yet goes to the next conversation.
      if (root.phase === "checking" && root.answered) root.refuse()
      root.kind = ""
      root.asked = false
      root.answered = false
      launchAfterCheck.stop()
      if (root.errors < 3) {
        root.scheduleNext()
      } else {
        root.reader.status = "off"
      }
    }
  }

  // fprintd's finger-present, which any user may read. Without fprintd it
  // never changes.
  Process {
    running: true
    command: ["gdbus", "monitor", "--system", "--dest", "net.reactivated.Fprint"]
    stdout: SplitParser {
      onRead: line => root.reader.fprintd(line)
    }
  }

  SplashColors {
    id: theme
    path: "/var/lib/omarchy/login/colors"
  }

  NumberAnimation {
    id: fakeProgress
    target: root
    property: "progress"
    from: 0
    to: 0.7
    duration: 15000
    easing.type: Easing.OutQuad
  }

  Variants {
    model: Quickshell.screens

    Splash {
      required property var modelData
      screen: modelData
      shell: root
    }
  }
}
