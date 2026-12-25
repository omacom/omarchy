import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons

// Feeds Style the shell.toml values a theme can carry for motion and label
// typography, and checks what the shell then draws with: a theme without them
// keeps today's motion and labels, each preset stays in its time budget, and
// unreadable values fall back.
ShellRoot {
  id: root

  property var failures: []

  function check(condition, message) {
    if (!condition) failures = failures.concat([String(message)])
  }

  // What an animation wired the way the shell's popups are ends up running.
  NumberAnimation {
    id: probe
    duration: Style.motion.medium
    easing.type: Style.motion.easingType
    easing.bezierCurve: Style.motion.bezierCurve
    easing.overshoot: Style.motion.overshoot
  }

  function motionNow() {
    return {
      preset: Style.motion.preset, medium: Style.motion.medium, fast: Style.motion.fast,
      cursor: Style.motion.cursor, easing: probe.easing.type, overshoot: Style.motion.overshoot
    }
  }

  function run() {
    Style.reduceMotion = false
    Style.applyShellValues({"font.base-size": "12"})
    var glide = motionNow()
    check(JSON.stringify(glide) === JSON.stringify({preset: "glide", medium: 180, fast: 120, cursor: 60, easing: Easing.BezierSpline, overshoot: 0}),
      "without [motion] the shell keeps its own motion: " + JSON.stringify(glide))
    check(probe.duration === 180, "an animation reading Style.motion runs 180ms by default, ran " + probe.duration)
    check(Style.labelCapitalization === Font.MixedCase && Style.labelTracking === 0 && Style.labelWeight === Font.Bold,
      "without label keys labels stay mixed-case, untracked and bold")

    var seen = {}
    var presets = ["glide", "snap", "spring"]
    for (var i = 0; i < presets.length; i++) {
      Style.applyShellValues({"motion.preset": presets[i]})
      var m = motionNow()
      check(m.preset === presets[i], presets[i] + " is read from [motion] preset")
      check(m.medium <= 200 && m.fast <= 200, presets[i] + " keeps every duration within 200ms: " + JSON.stringify(m))
      check(m.cursor <= 90, presets[i] + " keeps the keyboard cursor within 90ms")
      check(m.fast < m.medium, presets[i] + " takes a surface out quicker than it brings it in")
      seen[JSON.stringify([m.medium, m.fast, m.easing])] = true

      Style.reduceMotion = true
      var off = motionNow()
      check(off.medium === 0 && off.fast === 0 && off.cursor === 0 && probe.duration === 0,
        presets[i] + " drops to 0ms with animations off")
      Style.reduceMotion = false
    }
    check(Object.keys(seen).length === 3, "glide, snap and spring each move differently")

    Style.applyShellValues({"motion.preset": "spring"})
    check(probe.easing.type === Easing.OutBack && Math.abs(probe.easing.overshoot - 1.15) < 0.001,
      "spring springs back with a restrained overshoot")
    Style.applyShellValues({"motion.preset": "snap"})
    check(probe.easing.type === Easing.OutQuart, "snap eases out without overshoot")
    Style.applyShellValues({"motion.preset": "wobble"})
    check(Style.motion.preset === "glide", "an unknown preset falls back to glide")

    Style.applyShellValues({"font.label-case": "upper", "font.label-tracking": "0.12", "font.label-weight": "500", "font.body": "13"})
    check(Style.labelCapitalization === Font.AllUppercase, "label-case upper capitalizes labels")
    check(Math.abs(Style.labelTracking - 0.12) < 0.0001, "label-tracking is kept as em")
    check(Style.labelWeight === 500, "label-weight is kept")
    check(Style.font.body === 13, "label keys leave the type scale's own overrides alone")

    Style.applyShellValues({"font.label-case": "shout", "font.label-tracking": "wide", "font.label-weight": "heavy"})
    check(Style.labelCapitalization === Font.MixedCase && Style.labelTracking === 0 && Style.labelWeight === Font.Bold,
      "unreadable label values fall back to today's label")
    Style.applyShellValues({"font.label-tracking": "0.9", "font.label-weight": "950"})
    check(Style.labelTracking === 0.25 && Style.labelWeight === 700, "label tracking and weight are held to their ranges")
    Style.applyShellValues({"font.label-weight": "100"})
    check(Style.labelWeight === 300, "a light label weight is held at 300")

    result.setText(JSON.stringify({ok: failures.length === 0, failures: failures}))
  }

  Component.onCompleted: Qt.callLater(run)

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    preload: false
    printErrors: false
    blockWrites: true
  }
}
