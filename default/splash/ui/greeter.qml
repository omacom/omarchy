import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Greetd
import Quickshell.Wayland

// The login screen. greetd runs it as the greeter user under Hyprland
// (default/splash/greeter) on the boot splash's own window: the logo and the
// password field. omarchy-login-match tells whose password it is, then greetd
// checks it through PAM and starts their session.
ShellRoot {
  id: root

  // Who the password is tried for when it is nobody's, so PAM counts and delays
  // a wrong guess, or when it is several people's: whoever greetd's
  // configuration names (omarchy-system-login writes it).
  readonly property string user: Quickshell.env("OMARCHY_GREETER_USER") ?? ""
  // default/splash/login-session, which autologin starts too.
  readonly property var session: ["/usr/share/omarchy/default/splash/login-session"]

  // Keep the password field up without a progress bar: authentication and
  // session resume are fast enough that a bar would only flash briefly.
  readonly property string phase: "password"
  readonly property real progress: 0
  property bool checking: false
  readonly property Password password: Password {
    editable: !root.checking
  }
  property string pending: ""
  property string accepted: ""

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

  // There is no console to fall back to here, as there is at boot.
  function dismiss() {
    password.clear()
  }

  function submit() {
    if (checking) return
    pending = password.take()
    checking = true
    match.running = true
  }

  Process {
    id: match
    command: ["sudo", "-n", "/usr/bin/omarchy-login-match"]
    stdinEnabled: true
    onStarted: write(root.pending + "\n")
    stdout: StdioCollector {
      onStreamFinished: {
        const people = text.trim().split("\n")
        Greetd.createSession(people.includes(root.user) ? root.user : people[0] || root.user)
      }
    }
  }

  // Their desktop may be running already, locked. Then this shows it and ends
  // the login screen; otherwise it fails, and they get a new one here.
  Process {
    id: resume
    command: ["sudo", "-n", "/usr/bin/omarchy-login-resume"]
    onStarted: {
      write(root.accepted + "\n")
      root.accepted = ""
    }
    onExited: function(exitCode, exitStatus) {
      if (exitCode === 3) {
        Greetd.cancelSession()
        root.refuse()
      } else if (exitCode !== 0) {
        Greetd.launch(root.session, [], true)
      }
    }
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

  function setDisplays(action) {
    displays.command = ["hyprctl", "dispatch", `hl.dsp.dpms({ action = "${action}" })`]
    displays.running = true
  }

  Process {
    id: displays
  }

  // Input turns them back on (greeter.lua).
  IdleMonitor {
    id: idle
    timeout: 30
    respectInhibitors: false
    onIsIdleChanged: if (isIdle && !root.checking) root.setDisplays("off")
  }

  // Waking from sleep brings no input, but the clock has jumped past the timer.
  Timer {
    property double last: 0
    interval: 1000
    repeat: true
    running: idle.isIdle
    onRunningChanged: last = Date.now()
    onTriggered: {
      const slept = Date.now() - last > 3000
      last = Date.now()
      if (!slept) return
      root.setDisplays("on")
      blankAgain.restart()
    }
  }

  Timer {
    id: blankAgain
    interval: 30000
    onTriggered: if (idle.isIdle && !root.checking) root.setDisplays("off")
  }

  function refuse() {
    pending = ""
    accepted = ""
    password.revealed = false
    password.revealHeld = false
    password.failed = true
    checking = false
  }

  Connections {
    target: Greetd

    function onAuthMessage(message, error, responseRequired, echoResponse) {
      if (!responseRequired) return
      // PAM asks for the password once. Anything it asks after that (a new
      // password for an expired one, say) has no answer here.
      if (root.pending === "") {
        Greetd.cancelSession()
        root.refuse()
        return
      }
      Greetd.respond(root.pending)
      root.accepted = root.pending
      root.pending = ""
    }

    function onReadyToLaunch() {
      resume.stdinEnabled = true
      resume.running = true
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

  // A fixed layout name from the same validated picture writer. No theme
  // code or file paths cross from the user's session to the login screen.
  FileView {
    id: layoutFile
    path: "/var/lib/omarchy/login/unlock-layout"
    blockLoading: true
    printErrors: false
  }

  Variants {
    model: Quickshell.screens

    Splash {
      required property var modelData
      screen: modelData
      shell: root
      welcomeUser: layoutFile.text().trim() === "welcome" ? root.user : ""
    }
  }
}
