import QtQuick
import Quickshell
import Quickshell.Io
import "plugins/panels/passkeys" as Passkeys

ShellRoot {
  id: root

  readonly property string visualDir: Quickshell.env("OMARCHY_PASSKEYS_VISUAL_DIR") || ""
  property var failures: []
  property int stage: 0
  property string pendingShot: ""

  function assertTrue(cond, msg) {
    if (!cond) failures.push(String(msg))
  }

  FileView {
    id: resultFile
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    atomicWrites: true
  }

  // Focused background window verifying ConfirmCard never steals keyboard focus.
  FloatingWindow {
    id: bgWin
    visible: true
    implicitWidth: 640
    implicitHeight: 360
    color: "#1a1b26"

    TextInput {
      id: bgFocusInput
      anchors.centerIn: parent
      text: "Browser WebAuthn tab (focused)"
      color: "#c0caf5"
      focus: true
    }
  }

  Passkeys.Panel {
    id: panel
  }

  Process {
    id: grimProc
    onExited: function(exitCode) {
      if (exitCode !== 0) {
        root.failures.push("grim failed for " + root.pendingShot + " exit=" + exitCode)
      }
      root.stepDone()
    }
  }

  Timer {
    id: stepTimer
    repeat: false
    onTriggered: root.captureOrAdvance()
  }

  function schedule(ms) {
    stepTimer.interval = root.visualDir ? Math.max(ms, 450) : ms
    stepTimer.restart()
  }

  function captureOrAdvance() {
    if (stage === 0 || stage === 1) {
      root.assertTrue(bgFocusInput.activeFocus === true, "ConfirmCard keeps keyboard focus on background window")
    }
    if (stage === 4) {
      root.assertTrue(panel.recoveryCode.length === 32, "Recovery code displayed completely in protect view")
    }
    if (root.visualDir && root.pendingShot) {
      grimProc.command = ["grim", root.visualDir + "/" + root.pendingShot + ".png"]
      grimProc.running = true
    } else {
      stepDone()
    }
  }

  function stepDone() {
    stage += 1
    runStage()
  }

  function runStage() {
    switch (stage) {
    case 0:
      bgFocusInput.forceActiveFocus()
      panel.confirmKeys = ["Left Ctrl", "Right Ctrl"]
      panel.confirmSpec = "leftctrl+rightctrl"
      panel.daCooldown = false
      panel.tpmInLockout = false
      panel.prompt = { id: 1, op: "sign-in", rp: "github.com", timeoutMs: 30000 }
      panel.promptStarted = Date.now()
      pendingShot = "01-confirm-card-prompt"
      schedule(180)
      break
    case 1:
      panel.daCooldown = true
      panel.tpmLockoutCounter = 1
      panel.tpmMaxAuthFail = 3
      panel.daReserve = 2
      panel.prompt = { id: 2, op: "register", rp: "accounts.example.com", timeoutMs: 30000 }
      panel.promptStarted = Date.now()
      pendingShot = "02-confirm-card-da-cooldown"
      schedule(250)
      break
    case 2:
      panel.prompt = null
      panel.outcome = ""
      panel.hasTpm = true
      panel.active = true
      panel.pinSet = true
      panel.pinRetries = 8
      panel.lockoutProtected = false
      panel.panelOpen = true
      panel.authPhase = "ready"
      panel.view = "home"
      pendingShot = "03-panel-home-cooldown"
      schedule(250)
      break
    case 3:
      panel.daCooldown = false
      panel.accounts = [
        { id: "qrvM3e7/", rpId: "github.com", userName: "alice@example.com", created: 1700000000 },
        { id: "AQIDBAUG", rpId: "gitlab.com\x1b]52;c;xx\x07\u202e", userName: "bob@example.com", created: 1700001000 },
        { id: "BwgJCgsM", rpId: "codeberg.org", userName: "carol@example.com", created: 1700002000 },
        { id: "DQ4PEBES", rpId: "tailscale.com", userName: "ops@example.com", created: 1700003000 },
        { id: "ExQVFhcY", rpId: "fastmail.com", userName: "mail@example.com", created: 1700004000 },
        { id: "GRobHB0e", rpId: "cloudflare.com", userName: "dns@example.com", created: 1700005000 }
      ]
      panel.view = "list"
      panel.managePhase = "list"
      panel.pendingDeleteId = "qrvM3e7/"
      panel.pendingDeleteLabel = "github.com (aabbcdef)"
      pendingShot = "04-panel-list-delete"
      schedule(250)
      break
    case 4:
      panel.pendingDeleteId = ""
      panel.view = "protect"
      panel.recoveryCode = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567"
      panel.confirmSuffix = "234567"
      pendingShot = "05-panel-protect-recovery"
      schedule(250)
      break
    case 5:
      panel.view = "pin"
      pendingShot = "06-panel-pin"
      schedule(250)
      break
    default:
      panel.closePanel()
      root.assertTrue(!panel.panelOpen, "closePanel hides panelOpen cleanly")
      root.assertTrue(panel.recoveryCode === "", "closePanel clears recoveryCode")
      resultFile.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
      break
    }
  }

  Component.onCompleted: runStage()
}
