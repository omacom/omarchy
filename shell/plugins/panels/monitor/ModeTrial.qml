pragma Singleton

import QtQuick
import Quickshell.Io
import "Model.js" as Model

Item {
  id: root

  // The QML engine owns the trial because a monitor can take its bar with it
  // when it disconnects. Preview commands leave the saved settings alone.
  property var trial: null
  property int countdown: 0
  readonly property bool busy: trial !== null
  readonly property bool asking: countdown > 0
  property int revision: 0
  signal stateRead(string text)

  function start(display, resolution) {
    if (busy) return
    trial = { name: display.name, mode: display.mode, scale: display.scale, requested: resolution }
    run(resolutionCommand(resolution, true), function () {
      read(function (text) {
        const displays = Model.parseDisplays(String(text || "").split("\n")[7] || "[]").displays
        const current = displays.find(function (entry) { return entry && entry.name === root.trial.name && entry.enabled })
        const mode = current ? Model.currentMode(current.availableModes, current.width, current.height, current.refreshRate) : ""
        if (Model.modeTrialStep(root.trial, mode ? { mode: mode } : null) === "end") root.trial = null
        else root.countdown = 15
      })
    })
  }

  function keep() {
    if (!asking) return
    countdown = 0
    run(resolutionCommand(trial.requested, false), function (status) {
      if (status === 0) root.finish()
      else root.restore()
    })
  }

  function revert() {
    if (!asking) return
    countdown = 0
    restore()
  }

  function restore() {
    run(resolutionCommand(trial.mode, true), function (status) {
      if (status === 0) {
        root.run(["env", "OMARCHY_MONITOR_PREVIEW=1", "omarchy-hyprland-monitor-scaling", "--monitor",
          root.trial.name, String(root.trial.scale)], function (scaleStatus) {
          if (scaleStatus === 0) root.finish()
          else root.restoreRule()
        })
      } else {
        root.restoreRule()
      }
    })
  }

  function restoreRule() {
    // A disconnected output cannot be looked up by the display commands, but
    // its Hyprland rule can still be restored while it is away.
    const rule = Model.modeRestoreRule(trial)
    if (!rule) {
      finish()
      return
    }
    run(["hyprctl", "eval", rule], function (status) {
      if (status !== 0) console.warn("Could not restore display mode for " + root.trial.name + ": " + status)
      root.finish()
    })
  }

  function finish() {
    read(function () { root.trial = null })
  }

  function resolutionCommand(resolution, preview) {
    const command = ["omarchy-hyprland-monitor-resolution", "--monitor", trial.name, resolution]
    return preview ? ["env", "OMARCHY_MONITOR_PREVIEW=1"].concat(command) : command
  }

  function read(next) {
    run(["omarchy-monitor-state"], function (status, text) {
      const state = status === 0 ? text : ""
      root.revision++
      root.stateRead(state)
      next(state)
    })
  }

  Timer {
    interval: 1000
    repeat: true
    running: root.asking
    onTriggered: {
      if (root.countdown === 1) root.revert()
      else root.countdown--
    }
  }

  property var afterCommand: null
  property bool commandExited: false
  property bool outputReady: false
  property int commandStatus: 0

  function run(command, next) {
    afterCommand = next
    commandExited = false
    outputReady = false
    process.command = command
    process.running = true
  }

  function settleCommand() {
    if (!afterCommand || !commandExited || !outputReady) return
    const next = afterCommand
    const status = commandStatus
    const output = collector.text
    afterCommand = null
    Qt.callLater(function () { next(status, output) })
  }

  Process {
    id: process
    stdout: StdioCollector {
      id: collector
      waitForEnd: true
      onStreamFinished: {
        root.outputReady = true
        root.settleCommand()
      }
    }
    onExited: function (status) {
      root.commandStatus = status
      root.commandExited = true
      root.settleCommand()
    }
  }
}
