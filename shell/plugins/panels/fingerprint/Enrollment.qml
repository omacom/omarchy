import QtQuick
import Quickshell
import Quickshell.Io
import "EnrollmentModel.js" as Model

// The state of one fingerprint registration, driven by
// omarchy-setup-security-fingerprint-enroll. The view only reads this: which
// step, how many touches are in, and how it ended. The first enrollment runs
// privileged setup. Additional enrollments run as the owner against one reader.
Item {
  id: root
  visible: false

  // Drives the same events from a timer, touching neither root nor the reader.
  property bool demo: false
  // With demo: fail at the package install, to look at how a failure opens.
  property bool demoFails: false

  // Why the authorization prompt is asking, shown on it in place of the bare
  // command line.
  property string reason: ""

  readonly property string helper: "omarchy-setup-security-fingerprint-enroll"
  readonly property string packagedHelper: "/usr/bin/" + helper
  readonly property string policyPath: "/usr/share/polkit-1/actions/org.omarchy.setup-security-fingerprint-enroll.policy"
  // Everything the last run's commands said, for a failure that takes more
  // than a line to explain.
  readonly property string logPath: Quickshell.env("HOME") + "/.local/state/omarchy/fingerprint.log"

  // What the reader has, read each time a registration begins.
  property string scanType: ""
  property var enrolled: []
  property var pendingEnrolled: []

  // idle | auth | setup | enroll | verify | secure | done | failed | full
  // (full: the reader already holds all ten fingers)
  property string phase: "idle"
  property bool savedDuringSetup: false
  property string finger: ""
  property string managedReader: ""
  property int stage: 0
  property int stages: 0
  property string hint: ""
  property string failure: ""
  // Set when the authorization prompt was dismissed, until the next run.
  property bool dismissed: false
  property bool cancelling: false
  signal managementRequested()
  property bool configured: false
  property bool pendingStart: false
  // A registration asked for while the last run's helper was still stopping.
  property bool pendingBegin: false
  property bool pendingResume: false

  readonly property bool busy: ["auth", "setup", "enroll", "verify", "secure"].indexOf(phase) !== -1
  readonly property real progress: Model.progress(phase, stage, stages)
  // "line", "terminal" or "log" once a run has failed: see the model.
  readonly property string failureKind: phase === "failed" && failure !== "" ? Model.failureKind(failure) : ""

  // Registers the next free finger: reads what the reader holds, then starts.
  function begin() {
    if (busy) return
    // A cancelled helper that pkexec made root ends in its own time, and a
    // status read being stopped has lines still in the pipe: begin once
    // either has gone.
    if (run.running || statusProc.running) {
      pendingBegin = true
      return
    }
    pendingBegin = false
    phase = "idle"
    stage = 0
    stages = 0
    hint = ""
    failure = ""
    dismissed = false
    pendingStart = true
    savedDuringSetup = false
    configured = false
    pendingEnrolled = []
    statusProc.running = true
  }

  function ready() {
    if (!pendingStart) return
    pendingStart = false
    enrolled = pendingEnrolled
    if (!demo && (enrolled.length || configured)) {
      managementRequested()
      return
    }
    start()
  }

  function start(reader, slot, resume) {
    if (run.running) return
    managedReader = reader || ""
    savedDuringSetup = !!resume
    if (reader || resume) {
      stage = 0
      stages = 0
      scanType = ""
      hint = ""
      failure = ""
      dismissed = false
    }
    finger = slot || Model.suggestFinger(enrolled)
    if (finger === "") {
      phase = "full"
      return
    }
    cancelling = false
    phase = demo ? "setup" : "auth"
    // The helper's stderr, and pkexec's own, is the log of this run.
    if (reader) {
      run.command = ["bash", "-c", 'mkdir -p "${0%/*}"; exec "$@" 2>"$0"',
        logPath, Quickshell.env("OMARCHY_PATH") + "/default/fingerprint/manage.py", "add", reader, finger]
    } else if (demo) {
      run.command = ["bash", "-c", 'mkdir -p "${0%/*}"; exec "$@" 2>"$0"',
        logPath, helper, demoFails ? "demo-fail" : "demo", finger]
    } else {
      // Without the packaged policy supply a label, never a helper from PATH.
      run.command = ["bash", "-c",
        'mkdir -p "${0%/*}"\n' +
        'policy=$1 reason=$2; shift 2\n' +
        '[[ -f $policy ]] || omarchy-shell -q omarchy.polkit expect "$*" "$reason"\n' +
        'exec pkexec "$@" 2>"$0"',
        logPath, policyPath, reason, packagedHelper, "enroll", finger].concat(resume ? ["--resume"] : [])
    }
    run.running = true
  }

  function cancel() {
    managedReader = ""
    if (run.running) {
      cancelling = true
      // The line reaches a helper pkexec has made root; the signal reaches
      // pkexec itself while it still waits for authorization.
      run.write("cancel\n")
      run.running = false
    }
    stopped.stop()
    pendingStart = false
    pendingBegin = false
    pendingResume = false
    statusProc.running = false
    phase = "idle"
    hint = ""
  }

  function resumeAfterFailure() {
    // A failed verifying touch may follow a successful enrollment. List the
    // same reader again so its newly saved print is available to verify.
    if (managedReader) {
      phase = "idle"
      managementRequested()
    } else if (savedDuringSetup) {
      if (run.running) pendingResume = true
      else start("", finger, true)
    } else begin()
  }

  function fail(code) {
    // The first reason is the one that counts.
    if (phase === "done" || phase === "failed") return
    failure = code
    phase = "failed"
  }

  function handle(line) {
    if (cancelling) return
    var event = Model.parseEvent(line)
    if (!event) return
    switch (event.kind) {
    case "step":
      phase = event.value === "packages" || event.value === "sensor" ? "setup" : event.value
      hint = ""
      break
    case "scan":
      scanType = event.value
      break
    case "stages":
      stages = event.value
      break
    case "stage":
      stage = event.value
      hint = ""
      break
    case "retry":
      hint = event.value
      break
    case "configured":
      phase = "idle"
      managementRequested()
      break
    case "enrolled":
      savedDuringSetup = !managedReader && !demo
      hint = ""
      break
    case "matched":
      hint = ""
      break
    case "done":
      if (managedReader || demo) phase = "done"
      else optIn.running = true
      break
    case "fail":
      stopped.stop()
      fail(event.value)
      break
    }
  }

  // Only completed first setup opts this account in. Never write user files
  // from the privileged helper or reset an existing opt-out on retry.
  Process {
    id: optIn
    command: ["python3", "-I", Quickshell.env("OMARCHY_PATH") + "/default/fingerprint/lock.py", "initial"]
    onExited: function(code) {
      if (root.phase !== "secure") return
      if (code === 0) root.phase = "done"
      else root.fail("unlock")
    }
  }

  Process {
    id: run
    stdinEnabled: true
    stdout: SplitParser { onRead: function(line) { root.handle(line) } }
    onExited: function(exitCode) {
      if (root.cancelling) {
        root.cancelling = false
        if (root.pendingBegin) root.begin()
        return
      }
      if (root.pendingResume) {
        root.pendingResume = false
        root.resumeAfterFailure()
        return
      }
      if (exitCode === 0 || root.phase === "done" || root.phase === "failed") return
      // pkexec: 126 is a dismissed prompt, 127 a refused one.
      if (exitCode === 126 && root.phase === "auth") {
        root.phase = "idle"
        if (root.managedReader) root.managementRequested()
        else root.dismissed = true
      } else if (exitCode === 127 && root.phase === "auth") {
        root.fail("denied")
      } else {
        stopped.restart()
      }
    }
  }

  // The exit can beat the helper's last line through the pipe. Give the
  // reason it printed a moment to land before calling the stop unexplained,
  // since that opens the log and closes the panel.
  Timer {
    id: stopped
    interval: 400
    onTriggered: root.fail("stopped")
  }

  Process {
    id: statusProc
    command: [root.helper, "status"]
    stdout: SplitParser {
      onRead: function(line) {
        var event = Model.parseEvent(line)
        if (!event || !root.pendingStart) return
        if (event.kind === "configured") root.configured = true
        else if (event.kind === "scan") root.scanType = event.value
        else if (event.kind === "finger") root.pendingEnrolled = root.pendingEnrolled.concat([event.value])
        else if (event.kind === "ready") root.ready()
      }
    }
    // A status that never said ready (the helper is missing, say) still goes
    // on to the run, whose own failure is the one worth reporting.
    onExited: {
      if (root.pendingBegin) root.begin()
      else root.ready()
    }
  }
}
