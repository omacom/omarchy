import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Greetd

// The login screen. greetd runs it as the greeter user under Hyprland
// (default/splash/greeter) on the boot splash's own window: the logo and the
// password field, for the one user greetd's configuration names
// (omarchy-system-login writes it), or for the user typed into the field first
// when none is named (omarchy-system-login --ask-user). greetd checks the
// password through PAM and starts that user's session.
//
// PAM can ask more than the password: a one-time code, a PIN, a second
// factor. Whatever it asks after the password is asked in the field in turn,
// in the clear when PAM says so, and what it says without asking (touch your
// key, the number to match on your phone, why it refused) shows under the
// field while it waits. Escape cancels a sign-in under way.
ShellRoot {
  id: root

  readonly property string namedUser: Quickshell.env("OMARCHY_GREETER_USER") ?? ""
  property string user: namedUser
  // default/splash/login-session, which autologin starts too.
  readonly property var session: ["/usr/share/omarchy/default/splash/login-session"]

  // password: the field. progress: while greetd checks it and starts the
  // session.
  property string phase: "password"
  readonly property Password password: Password {
    editable: root.phase === "password"
  }
  property real progress: 0
  property string pending: ""

  // What the field asks for: the user's name, when none is named; the
  // password; or what PAM asked next (prompt). Splash.qml shows the prompt
  // in the empty field, and what's typed rather than dots for an echo one.
  property string step: namedUser === "" ? "user" : "password"
  property string prompt: namedUser === "" ? "Username" : ""
  property bool echo: namedUser === ""
  // What PAM said without asking, under the field, until the next answer.
  // Starts as why it asks for a name when one was configured (greeter).
  property string message: Quickshell.env("OMARCHY_GREETER_NOTICE") ?? ""
  property bool messageIsError: false
  // The part of it that PAM said was wrong.
  property string wrong: ""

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

  // There is no console to fall back to here, as there is at boot. Escape
  // clears the field, or cancels a sign-in waiting at one of PAM's prompts.
  // Not while PAM works on an answer: greetd replies to the cancel only once
  // PAM returns, and Quickshell before 5c4f4c714 ("discard responses to
  // cancelled sessions") would read the late replies as the next sign-in's.
  function dismiss() {
    if (phase === "password" && step === "prompt") {
      cancel()
    } else {
      password.clear()
    }
  }

  function submit() {
    if (phase !== "password") return
    const typed = password.take()
    if (step === "prompt") {
      message = wrong = ""
      phase = "progress"
      fakeProgress.restart()
      Greetd.respond(typed)
      return
    }
    if (step === "user") {
      if (typed === "") return
      user = typed
    } else {
      pending = typed
    }
    message = wrong = ""
    phase = "progress"
    fakeProgress.restart()
    Greetd.createSession(user)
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

  // Back to the start: the password for the named user, or the name. What
  // was typed for a prompt never carries over, where it might show.
  function restart() {
    password.take()
    held.stop()
    pending = ""
    user = namedUser
    step = namedUser === "" ? "user" : "password"
    prompt = namedUser === "" ? "Username" : ""
    echo = namedUser === ""
    phase = "password"
    fakeProgress.stop()
    progress = 0
  }

  function cancel() {
    if (Greetd.state === GreetdState.Launching || Greetd.state === GreetdState.Launched) return
    if (Greetd.state !== GreetdState.Inactive) Greetd.cancelSession()
    message = wrong = ""
    restart()
  }

  // PAM can say several things in a row (why it refused, then what to enter),
  // so each goes under the last, one said twice running once. What it says is wrong
  // replaces what it said along the way.
  function say(text, error) {
    if (error) wrong = joined(wrong, text)
    message = error ? wrong : joined(message, text)
    messageIsError = error
  }

  function joined(before, text) {
    text = text.replace(/^\n+|\s+$/g, "")
    if (text === "" || `\n${before}`.endsWith(`\n${text}`)) return before
    return (before === "" ? text : `${before}\n${text}`).split("\n").slice(-60).join("\n")
  }

  // A failed sign-in keeps what PAM said was wrong, but not what it said
  // along the way.
  function refuse() {
    message = wrong
    messageIsError = wrong !== ""
    restart()
    password.failed = true
  }

  Connections {
    target: Greetd

    function onAuthMessage(message, error, responseRequired, echoResponse) {
      if (!responseRequired) {
        // While the password typed beforehand waits for PAM's prompt, what
        // PAM says just before asking ("use your PIN") is about the answer
        // already typed: it shows only if no prompt follows at once, and
        // then PAM has gone on to something else (a second factor, setting
        // up a PIN), so what was typed answers nothing after it.
        if (root.pending !== "" && !error) {
          held.message = held.running ? root.joined(held.message, message) : message
          if (!held.running) held.restart()
          return
        }
        // An error shows at once, and expires what was typed just the same.
        held.stop()
        root.pending = ""
        root.say(message, error)
        return
      }
      // The password typed before the sign-in started answers PAM's first
      // secret prompt. Anything it asks after that is asked in the field.
      if (!echoResponse && root.pending !== "") {
        held.stop()
        Greetd.respond(root.pending)
        root.pending = ""
        return
      }
      if (held.running) held.triggered()
      held.stop()
      root.pending = ""
      root.step = "prompt"
      root.prompt = message.trim()
      root.echo = echoResponse
      root.phase = "password"
      fakeProgress.stop()
      root.progress = 0
    }

    function onReadyToLaunch() {
      Greetd.launch(root.session, [], true)
    }

    function onAuthFailure(message) {
      root.refuse()
    }

    function onError(error) {
      console.warn("greetd:", error)
      root.refuse()
    }
  }

  SplashColors {
    id: theme
    path: "/var/lib/omarchy/login/colors"
  }

  Timer {
    id: held
    property string message: ""
    interval: 250
    onTriggered: {
      root.pending = ""
      root.say(message, false)
    }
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
