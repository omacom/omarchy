import QtQuick
import Quickshell
import Quickshell.Io
import "plugins/background"

// Talks to the real background service in place of its painter, one step at a
// time. Each step waits for what the service should do, then answers.
ShellRoot {
  id: root

  readonly property string pictures: Quickshell.env("OMARCHY_QML_TEST_PICTURES")
  readonly property string one: pictures + "/one.png"
  readonly property string two: pictures + "/two.png"
  readonly property string bad: pictures + "/bad.png"
  readonly property var painter: background.painter
  property string asked: ""
  property int request: 0
  property int shows: 0
  property int step: 0
  property int waited: 0

  Background { id: background }

  // The last picture asked for, such as "show /one.png", and its request.
  function read() {
    while (painter && painter.lines.length > 0) {
      var words = painter.lines.shift().split(" ")
      if (words[0] === "show" || words[0] === "reveal") {
        request = Number(words[1])
        asked = words[0] + " " + words[words.length - 1]
        if (words[0] === "show") shows += 1
      } else if (words[0] === "hide") {
        asked = "hide"
      }
    }
  }

  function answer(word) { painter.said(word + " " + request) }

  readonly property var steps: [
    ["the wallpaper is shown at the start", () => asked === "show " + one && !background.ready, () => answer("ready")],
    ["an answer makes it ready", () => background.ready, () => background.transitionBackground("", two, two, false, false)],
    ["another one is revealed over it", () => asked === "reveal " + two && background.displayedBackground === one,
      () => { painter.said("ready " + (request - 1)); answer("started") }],
    ["an answer to an earlier request ends no reveal", () => waited > 3 && background.displayedBackground === one, () => answer("ready")],
    ["the reveal ends on the new one", () => background.ready && background.displayedBackground === two,
      () => background.transitionBackground("", bad, bad, false, false)],
    ["an unreadable one is asked for", () => asked === "reveal " + bad, () => answer("failed")],
    ["and once more, without a reveal", () => asked === "show " + bad, () => answer("failed")],
    ["then the wallpaper of the link comes back", () => asked === "show " + one, () => answer("ready")],
    ["and is ready", () => background.ready, () => { background.transitionBackground("", two, two, false, false); painter.running = false }],
    ["a painter that ends in a reveal comes back with the new one", () => painter.running && asked === "show " + two, () => answer("ready")],
    ["and is ready again", () => background.ready, () => background.suspended = true],
    ["a video hides the picture", () => asked === "hide" && background.ready, () => background.suspended = false],
    ["which is shown again after it", () => asked === "show " + two && !background.ready, () => answer("ready")],
    ["and is ready after the video", () => background.ready, () => background.transitionBackground("", one, one, false, false)],
    ["a reveal is under way", () => asked === "reveal " + one, () => { answer("started"); shows = 0; background.setBackground(two, true) }],
    ["an instant switch back ends it", () => asked === "show " + two && waited > 1, () => answer("ready")],
    ["and is ready on the one before", () => background.ready && background.displayedBackground === two && shows === 1,
      () => { shows = 0; background.setBackground(one, true) }],
    ["an instant switch asks for the new one only", () => asked === "show " + one && waited > 1 && shows === 1, () => answer("ready")],
    ["and is ready at once", () => background.ready && background.displayedBackground === one, () => {}]
  ]

  function finish(failures) {
    clock.stop()
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures, asked: asked }))
  }

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    atomicWrites: true
  }

  Timer {
    id: clock
    interval: 50
    repeat: true
    running: true
    onTriggered: {
      root.read()
      var current = root.steps[root.step]
      if (current[1]()) {
        current[2]()
        root.step += 1
        root.waited = 0
        if (root.step === root.steps.length) root.finish([])
      } else if ((root.waited += 1) > 100) {
        root.finish([current[0]])
      }
    }
  }
}
