import QtQuick
import Quickshell
import Quickshell.Io
import "services"

// Verifies an asynchronous video handoff link that lands across
// prepareThemeIntro and the theme command's own link write is repaired when
// the incoming theme selects a still.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string bgLink: Quickshell.env("HOME") + "/.local/state/omarchy/current/background"
  readonly property string initialStill: Quickshell.env("OMARCHY_QML_RACE_INITIAL")
  readonly property string oldVideo: Quickshell.env("OMARCHY_QML_RACE_OLD_VIDEO")
  readonly property string oldIntro: Quickshell.env("OMARCHY_QML_RACE_OLD_INTRO")
  readonly property string newStill: Quickshell.env("OMARCHY_QML_RACE_NEW_STILL")
  readonly property string gatePrefix: Quickshell.env("OMARCHY_QML_RACE_GATE")

  property var failures: []
  property bool resultWritten: false
  property string phase: "init"

  function fail(message) {
    failures.push(String(message))
  }

  function assertTrue(condition, message) {
    if (!condition) fail(message)
  }

  function writeResult() {
    if (resultWritten) return
    resultWritten = true
    pollTimer.stop()
    watchTimer.stop()
    var payload = JSON.stringify({
      ok: failures.length === 0,
      failures: failures,
      phase: phase
    })
    intro.cancelTheme()
    if (resultPath) {
      Quickshell.execDetached(["bash", "-c", 'printf "%s" "$1" > "$2"', "_", payload, resultPath])
    }
  }

  QtObject {
    id: fakeBgService
    property bool suspended: false
    property bool ready: true
    property var nativeSizes: ({})
    property string currentBackground: root.initialStill
    property string displayedBackground: root.initialStill
    function setBackground(path, instant) {
      currentBackground = path
      displayedBackground = path
    }
  }

  QtObject {
    id: fakeHost
    property var services: ({ "omarchy.background": fakeBgService })
    property bool pluginReloading: false
    property var pluginRegistry: null
    property var bar: ({})
    function firstPartyServiceFor(id) {
      return id === "omarchy.background" ? fakeBgService : null
    }
  }

  BackgroundIntro {
    id: intro
    host: fakeHost
    onCoverPresented: {
      if (root.phase === "cover-waiting" && intro.themeCoverStatus("theme-tok-race") === "ready") {
        root.phase = "linking-new"
        themeLinkProc.running = true
      }
    }
  }

  BackgroundSwitch {
    id: sw
    intro: intro
  }

  Process {
    id: checkStartedProc
    command: ["test", "-f", root.gatePrefix + ".started"]
    onExited: function(exitCode) {
      if (root.resultWritten || root.phase !== "waiting-stale-ln") return
      if (exitCode === 0) {
        root.phase = "cover-waiting"
        intro.prepareTheme(root.initialStill, "theme-tok-race", "", "")
        if (intro.themeCoverStatus("theme-tok-race") === "ready") {
          root.phase = "linking-new"
          themeLinkProc.running = true
        }
      }
    }
  }

  // Simulates omarchy-theme-set's synchronous link write followed by the
  // delayed completion of the older video link write.
  Process {
    id: themeLinkProc
    command: ["bash", "-c", 'ln -nsf -- "$1" "$2" && : >"$3.release"', "_", root.newStill, root.bgLink, root.gatePrefix]
    onExited: function(exitCode) {
      if (root.resultWritten) return
      root.assertTrue(exitCode === 0, "simulated theme link write failed")
      root.phase = "waiting-stale-done"
    }
  }

  Process {
    id: checkDoneProc
    command: ["test", "-f", root.gatePrefix + ".done"]
    onExited: function(exitCode) {
      if (root.resultWritten || root.phase !== "waiting-stale-done") return
      if (exitCode === 0) {
        root.phase = "playing-new"
        var rc = sw.play("theme-tok-race", root.newStill, "", "false")
        root.assertTrue(rc === "ok", "play() returned " + rc)
      }
    }
  }

  Process {
    id: readLinkProc
    command: ["readlink", root.bgLink]
    stdout: StdioCollector { id: linkOut }
    onExited: function(exitCode) {
      if (root.resultWritten) return
      var target = String(linkOut.text || "").trim()
      root.assertTrue(exitCode === 0, "readlink failed")
      root.assertTrue(target === root.newStill, "expected background link to be repaired to " + root.newStill + ", got " + target)
      root.writeResult()
    }
  }

  Timer {
    id: startTimer
    interval: 25
    running: true
    repeat: true
    onTriggered: {
      if (intro.cover || sw.busy) return
      stop()
      var sizes = {}
      sizes[root.initialStill] = { width: 1, height: 1 }
      sizes[root.newStill] = { width: 1, height: 1 }
      fakeBgService.nativeSizes = sizes
      root.phase = "waiting-stale-ln"
      var rc = sw.switchTo(root.oldVideo, root.oldIntro, "")
      root.assertTrue(rc === "ok", "switchTo() returned " + rc)
    }
  }

  Timer {
    id: pollTimer
    interval: 25
    running: true
    repeat: true
    onTriggered: {
      if (root.phase === "waiting-stale-ln" && !checkStartedProc.running) {
        checkStartedProc.running = true
      } else if (root.phase === "waiting-stale-done" && !checkDoneProc.running) {
        checkDoneProc.running = true
      } else if (root.phase === "playing-new" && intro.themeToken === "" && !sw.busy && !readLinkProc.running) {
        root.phase = "verifying"
        readLinkProc.running = true
      }
    }
  }

  Timer {
    id: watchTimer
    interval: 6000
    running: true
    repeat: false
    onTriggered: {
      root.fail("timed out in phase " + root.phase + " (token=" + intro.themeToken + ", sw.token=" + sw.token + ", busy=" + sw.busy + ")")
      root.writeResult()
    }
  }
}
