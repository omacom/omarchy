import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Full-screen setup for locking the encrypted disk to this computer's TPM, or
// undoing that: what it means, a field for the disk password, and one button.
// omarchy-security-tpm --interactive summons it. The panel runs
// `omarchy-security-tpm panel` as root after one authorization prompt, asked
// before the panel shows so the two never share the screen. That helper says
// which way the disk can change, then waits for the password on stdin. A new
// recovery key goes on to the recovery key overlay; keepLoaded in the manifest
// makes sure that happens even if something closes the panel while the disk is
// changing.
//
// For looking at it without touching root or the disk:
//   omarchy-shell shell summon omarchy.disklock '{"demo": "enable"}'
//   omarchy-shell shell summon omarchy.disklock '{"demo": "disable"}'
Item {
  id: root

  property var shell: null
  property var manifest: null

  property string demo: ""
  // idle | auth | ask | working | done | failed
  property string phase: "idle"
  property bool enabling: true
  // Whether the disk is locked to the chip right now, for the drawing.
  readonly property bool locked: enabling === (phase === "done")
  // How many passwords and key files locking the disk replaces.
  property int slots: 0
  property bool losesRecoveryKey: false
  property bool wrong: false
  property string failure: ""
  // Opened while the last run's helper was still stopping.
  property bool pendingStart: false

  // A new recovery key's overlay is fading in over this one.
  property bool handingOff: false
  // Nothing interrupts a change to the disk's keys, or the moment the lock
  // shows closed before a new recovery key takes over.
  readonly property bool busy: phase === "working" || handoff.running

  // The scrim is near-black whatever the theme, so this palette is fixed.
  readonly property color onScrim: "#ffffff"
  readonly property color onScrimDim: Qt.rgba(1, 1, 1, 0.62)
  readonly property color onScrimUrgent: "#ff6b6b"

  readonly property string policyPath: "/usr/share/polkit-1/actions/org.omarchy.security-tpm.policy"

  function open(payloadJson) {
    if (busy) return
    var payload = {}
    try { payload = JSON.parse(payloadJson || "{}") || {} } catch (e) {}
    demo = payload.demo === "enable" || payload.demo === "disable" ? payload.demo : ""
    stop()
    if (run.running) pendingStart = true
    else start()
  }

  function close() {
    if (!busy) stop()
  }

  function dismiss() {
    if (busy) return
    if (shell && typeof shell.hide === "function")
      shell.hide((manifest && manifest.id) || "omarchy.disklock")
    else close()
  }

  function start() {
    pendingStart = false
    enabling = true
    wrong = false
    failure = ""
    phase = "auth"
    if (demo !== "") {
      run.command = ["bash", "-c",
        'echo "$1"; while IFS= read -r password && [[ -n $password ]]; do sleep 2; ' +
        'if [[ $password == wrong ]]; then echo wrong; else echo done; exit; fi; done',
        "_", demo === "enable" ? "enable 1" : "disable 1"]
    } else {
      // The packaged policy gives the prompt its reason. On a dev checkout
      // without it, fall back to the command on PATH with a polkit label.
      run.command = ["bash", "-c",
        'if [[ -f $1 ]]; then exec pkexec /usr/bin/omarchy-security-tpm panel; fi\n' +
        'omarchy-shell -q omarchy.polkit expect "omarchy-security-tpm panel" "$2"\n' +
        'exec pkexec omarchy-security-tpm panel',
        "_", policyPath, Commons.I18n.t("disklock.authorize")]
    }
    run.running = true
  }

  function stop() {
    pendingStart = false
    phase = "idle"
    handingOff = false
    passwordField.text = ""
    farewell.stop()
    if (!run.running) return
    // The empty line ends a helper pkexec has made root; the signal reaches
    // pkexec itself while it still waits for authorization.
    run.write("\n")
    run.running = false
  }

  function submit() {
    if (phase !== "ask" || passwordField.text === "") return
    wrong = false
    phase = "working"
    run.write(passwordField.text + "\n")
    passwordField.text = ""
  }

  function fail(message) {
    failure = message
    phase = "failed"
  }

  function handle(line) {
    var parts = line.split(" ")
    if (phase === "auth" && (parts[0] === "enable" || parts[0] === "disable")) {
      enabling = parts[0] === "enable"
      slots = enabling ? parseInt(parts[1], 10) || 0 : 0
      losesRecoveryKey = !enabling && parts[1] === "1"
      phase = "ask"
    } else if (phase === "working" && parts[0] === "wrong") {
      wrong = true
      phase = "ask"
    } else if (phase === "working" && parts[0] === "done") {
      phase = "done"
      if (parts[1] === "recovery") handoff.restart()
      else farewell.restart()
    }
  }

  Process {
    id: run
    stdinEnabled: true
    stdout: SplitParser { onRead: function(line) { root.handle(line) } }
    stderr: StdioCollector { id: errors; waitForEnd: true }
    onExited: function(exitCode) {
      if (root.pendingStart) {
        root.start()
      } else if (exitCode === 126 && root.phase === "auth") {
        // The authorization prompt was dismissed: nothing was shown yet.
        root.dismiss()
      } else if (exitCode === 127 && root.phase === "auth") {
        root.fail(Commons.I18n.t("disklock.failDenied"))
      } else if (exitCode !== 0 && ["auth", "ask", "working"].indexOf(root.phase) !== -1) {
        // The helper's last words say why.
        root.fail(String(errors.text || "").trim().split("\n").pop())
      }
    }
  }

  // Leaves the result up long enough to read, or the scrim until the recovery
  // key overlay's own has faded in.
  Timer {
    id: farewell
    interval: root.handingOff ? Style.duration(200) : 2400
    onTriggered: root.dismiss()
  }

  // Lets the lock close, and stay up long enough to see, before a new recovery
  // key's overlay fades in.
  Timer {
    id: handoff
    interval: 2000
    onTriggered: {
      root.handingOff = !!root.shell && root.shell.summon("omarchy.recoverykey", "{}")
      farewell.restart()
    }
  }

  PanelWindow {
    id: window
    // Right-to-left languages read this window mirrored.
    Binding { target: window.contentItem; property: "LayoutMirroring.enabled"; value: Commons.I18n.rightToLeft }
    Binding { target: window.contentItem; property: "LayoutMirroring.childrenInherit"; value: true }

    visible: root.phase !== "idle" && root.phase !== "auth"
    anchors { top: true; bottom: true; left: true; right: true }
    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.namespace: "omarchy-disk-lock"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

    Rectangle {
      anchors.fill: parent
      color: Qt.rgba(0, 0, 0, 0.84)

      MouseArea {
        anchors.fill: parent
        onClicked: root.dismiss()
      }
    }

    FocusScope {
      anchors.fill: parent
      focus: true
      Keys.onEscapePressed: root.dismiss()

      Item {
        anchors.centerIn: parent
        width: Math.min(parent.width - Style.space(48), Style.space(520))
        height: content.implicitHeight
        visible: !root.handingOff
        // Shrinks to fit a small or heavily scaled display.
        scale: Math.min(1, (parent.height - Style.space(48)) / Math.max(1, height))

        // Clicks on the content stay on it, so only the scrim dismisses.
        MouseArea { anchors.fill: parent }

        Column {
          id: content
          width: parent.width
          spacing: Style.space(22)

          component Line: Text {
            width: parent.width
            textFormat: Text.PlainText
            color: root.onScrim
            font.family: Style.font.family
            font.pixelSize: Style.font.body
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.Wrap
          }

          Bond {
            anchors.horizontalCenter: parent.horizontalCenter
            width: Style.space(112)
            height: width
            locked: root.locked
            working: root.phase === "working"
            refused: root.wrong || root.phase === "failed"
            animated: window.visible
          }

          Line {
            text: {
              if (root.phase === "failed") return Commons.I18n.t("disklock.failStopped")
              if (root.phase === "done") return root.enabling ? Commons.I18n.t("disklock.enabled") : Commons.I18n.t("disklock.disabled")
              return root.enabling ? Commons.I18n.t("disklock.enableTitle") : Commons.I18n.t("disklock.disableTitle")
            }
            font.pixelSize: Style.font.heading
            font.bold: true
          }

          // Keeps its place when it has nothing to show, so the drawing and the
          // heading never move. Why a change failed takes its place.
          Item {
            width: parent.width
            height: body.implicitHeight

            Line {
              visible: root.phase === "failed"
              text: root.failure
            }

            Column {
              id: body
              visible: root.phase === "ask" || root.phase === "working"
              width: parent.width
              spacing: content.spacing

              Line { text: root.enabling ? Commons.I18n.t("disklock.enableBody") : Commons.I18n.t("disklock.disableBody") }

              Line {
                text: root.enabling ? Commons.I18n.t("disklock.enableNote")
                  : root.losesRecoveryKey ? Commons.I18n.t("disklock.disableNoteRecovery") : Commons.I18n.t("disklock.disableNote")
                color: root.onScrimDim
              }

              Line {
                visible: root.slots > 1
                text: Commons.I18n.t("disklock.replaces").arg(root.slots)
                color: root.onScrimUrgent
              }

              Row {
                width: parent.width
                spacing: Style.space(10)
                enabled: root.phase === "ask"
                opacity: enabled ? 1 : 0.5

                TextField {
                  id: passwordField
                  width: parent.width - action.width - parent.spacing
                  height: action.height
                  password: true
                  foreground: root.onScrim
                  focus: true
                  placeholderText: Commons.I18n.t("disklock.password")
                  onTextEdited: root.wrong = false
                  onAccepted: root.submit()
                  // Disabled while the helper works, which drops the focus.
                  onEnabledChanged: if (enabled) forceActiveFocus()
                }

                Button {
                  id: action
                  text: root.enabling ? Commons.I18n.t("disklock.enableAction") : Commons.I18n.t("disklock.disableAction")
                  background: Commons.Color.accent
                  foreground: Commons.Color.background
                  focusable: true
                  verticalPadding: Style.space(10)
                  horizontalPadding: Style.space(18)
                  onClicked: root.submit()
                }
              }

              // Holds its height while empty, so nothing shifts.
              Line {
                text: root.wrong ? Commons.I18n.t("disklock.wrong") : root.phase === "working" ? Commons.I18n.t("disklock.working") : " "
                color: root.wrong ? root.onScrimUrgent : root.onScrimDim
                font.pixelSize: Style.font.bodySmall
              }
            }
          }
        }
      }
    }
  }
}
