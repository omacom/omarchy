import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons as Commons
import "EnrollmentModel.js" as Model

Item {
  id: root
  visible: false
  readonly property string helper: Quickshell.env("OMARCHY_PATH") + "/default/fingerprint/manage.py"
  readonly property string lockHelper: Quickshell.env("OMARCHY_PATH") + "/default/fingerprint/lock.py"
  property var state: ({ readers: [], reader: "", prints: [], capacity: 0, lock: false, sudo: "custom" })
  property string reader: ""
  property string action: ""
  property var verification: null
  property bool mismatch: false
  property bool matched: false
  property string notice: ""
  property bool listing: true
  readonly property bool busy: listing || action !== ""
  property bool scanning: false
  property string verifyFinger: ""
  readonly property bool authorizing: (action === "verify" && !scanning) || action === "remove" || action === "sudo-on" || action === "sudo-off" || action === "prepare-lock" || action === "system-prompts"
  signal refreshed(bool readerChanged)
  signal renamed()

  function refresh(token) {
    listing = true
    if (list.running) {
      list.write((token || "") + "\n")
    } else {
      list.command = [helper, "watch", token || ""]
      list.running = true
    }
  }
  Component.onCompleted: refresh(reader)

  function run(name, command) {
    matched = false
    action = name
    worker.command = command
    worker.running = true
  }

  function verify(slot, next) {
    mismatch = false
    verification = { reader: state.reader, slot: slot, next: next || "" }
    scanning = false
    verifyFinger = slot
    notice = Commons.I18n.t("fingerprint.preparing")
    run("verify", [helper, "verify", state.reader, slot])
  }

  function cancelVerify() {
    verification = null
    action = "cancel"
    worker.running = false
  }

  function clearMismatch() {
    mismatch = false
    verification = null
    notice = ""
  }

  function changeLock(on) {
    notice = ""
    if (on) verify("any", "lock-on")
    else run("lock-off", ["python3", "-I", lockHelper, "off"])
  }

  function changeSudo(on) {
    notice = ""
    if (on) verify("any", "sudo-on")
    else sudoPam(false)
  }

  function runAuthorized(name, mode, reason) {
    // Only the packaged entrypoint can select code to execute as root.
    run(name, ["bash", "-c", 'omarchy-shell -q omarchy.polkit expect "$*" "$0"; exec pkexec "$@"',
      reason, "/usr/bin/omarchy-setup-security-fingerprint-enroll", mode])
  }

  function sudoPam(on) {
    const reason = on ? Commons.I18n.t("fingerprint.authorizeSudoEnable") : Commons.I18n.t("fingerprint.authorizeSudoDisable")
    runAuthorized(on ? "sudo-on" : "sudo-off", on ? "enable-sudo" : "disable-sudo", reason)
  }

  function updateState(data) {
    const previous = state.reader
    state = data
    reader = data.reader
    listing = false
    if (previous !== reader) {
      matched = false
      clearMismatch()
      if (action === "verify" || action === "remove" || action === "rename") {
        action = "cancel"
        worker.running = false
      }
    } else if (mismatch && !data.prints.some(p => verification.slot === "any" || p.slot === verification.slot)) {
      clearMismatch()
    }
    if (data.error) notice = previous ? Commons.I18n.t("fingerprint.failDisconnected") : Commons.I18n.t("fingerprint.failNoReader")
    refreshed(previous !== reader)
  }

  Process {
    id: list
    stdinEnabled: true
    stdout: SplitParser {
      onRead: function(line) { root.updateState(JSON.parse(line)) }
    }
    onExited: {
      root.updateState({ readers: [], reader: "", prints: [], capacity: 0, lock: false, sudo: "custom" })
      root.notice = Commons.I18n.t("fingerprint.manageFailed")
    }
  }

  Process {
    id: worker
    stdout: SplitParser {
      onRead: function(line) {
        if (root.action !== "verify") return
        const event = Model.parseEvent(line)
        if (!event) return
        if (event.kind === "step" && event.value === "verify") {
          root.scanning = true
          root.notice = root.state.scanType === "swipe" ? Commons.I18n.t("fingerprint.swipe") : Commons.I18n.t("fingerprint.touch")
        } else if (event.kind === "selected") {
          root.verifyFinger = event.value
        } else if (event.kind === "retry") {
          root.notice = Model.retryText(event.value, Commons.I18n)
        }
      }
    }
    onExited: function(code) {
      const action = root.action
      root.action = ""
      if (action === "cancel") {
        if (root.state.error) return
        root.notice = ""
      } else if (code !== 0) {
        root.mismatch = action === "verify" && code === 3
        if (!root.mismatch) root.verification = null
        root.notice = root.mismatch ? Commons.I18n.t("fingerprint.savedNoMatch")
          : action === "verify" && code === 5 ? Commons.I18n.t("fingerprint.failDisconnected")
          : Commons.I18n.t("fingerprint.manageFailed")
      } else if (action === "verify") {
        const next = root.verification.next
        root.verification = null
        root.matched = true
        root.notice = Commons.I18n.t("fingerprint.matched")
        if (next === "system-prompts") {
          root.runAuthorized(next, "enable-system-prompts", Commons.I18n.t("fingerprint.enableSystemPrompts"))
          return
        }
        if (next === "sudo-on") { root.sudoPam(true); return }
        if (next === "lock-on") {
          if (!root.state.lockPam) {
            root.runAuthorized("prepare-lock", "enable-lock", Commons.I18n.t("fingerprint.authorizeScreenUnlock"))
          } else {
            root.run("lock-on", ["python3", "-I", root.lockHelper, "on"])
          }
          return
        }
      } else if (action === "prepare-lock") {
        root.run("lock-on", ["python3", "-I", root.lockHelper, "on"])
        return
      } else {
        root.notice = ""
        if (action === "rename") root.renamed()
      }
      root.refresh(root.reader)
    }
  }
}
