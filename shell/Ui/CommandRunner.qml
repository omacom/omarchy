import QtQuick
import Quickshell.Io

// Reusable wrapper around Quickshell.Io.Process + StdioCollector (stdout & stderr).
// Coordinates process exit with stdout/stderr stream completion so `succeeded` and
// `failed` always receive complete output, optionally parses JSON, supports
// debounced/coalesced triggers, and logs structured `[CommandRunner]` warnings.
QtObject {
  id: root

  property var command: []
  property bool parseJson: false
  property int debounceMs: 0
  property bool logErrors: true
  property string label: ""

  readonly property bool running: _active
  readonly property bool busy: _active || _debounceTimer.running
  readonly property string lastStdout: _stdoutText
  readonly property string lastStderr: _stderrText
  readonly property int lastExitCode: _exitCode

  signal succeeded(string output, var json)
  signal failed(int exitCode, string stderrText)

  property int _generation: 0
  property int _procGeneration: 0
  property bool _active: false
  property bool _pendingStart: false
  property bool _exited: false
  property bool _stdoutDone: false
  property bool _stderrDone: false
  property string _stdoutText: ""
  property string _stderrText: ""
  property int _exitCode: 0
  property var _launchCommand: []

  function _describeCommand(): string {
    if (root.label !== "") return root.label
    if (root.command && root.command.length > 0) return String(root.command[0])
    return "<unnamed>"
  }

  function _isCurrentProc(): bool {
    return root._active && !root._pendingStart && root._procGeneration === root._generation
  }

  function _launch(): void {
    if (!root._active) return
    if (_proc.running) {
      root._pendingStart = true
      return
    }
    root._pendingStart = false
    root._procGeneration = root._generation
    _proc.command = root._launchCommand
    _proc.running = true
  }

  function _startNow(): bool {
    if (root._active) return false
    if (!root.command || root.command.length === 0) return false
    root._generation += 1
    root._active = true
    root._pendingStart = false
    root._exited = false
    root._stdoutDone = false
    root._stderrDone = false
    root._stdoutText = ""
    root._stderrText = ""
    root._exitCode = 0
    root._launchCommand = root.command
    _launch()
    return true
  }

  function trigger(): bool {
    if (root.debounceMs > 0) {
      _debounceTimer.restart()
      return true
    }
    return _startNow()
  }

  function run(cmd: var): bool {
    root.command = cmd
    return trigger()
  }

  function cancel(): void {
    _debounceTimer.stop()
    root._active = false
    root._pendingStart = false
    root._generation += 1
    root._procGeneration = 0
    if (_proc.running) _proc.running = false
  }

  function _maybeFinalize(): void {
    if (!root._isCurrentProc()) return
    if (!root._exited || !root._stdoutDone || !root._stderrDone) return
    root._active = false
    root._procGeneration = 0

    if (root._exitCode !== 0) {
      if (root.logErrors) {
        var detail = root._stderrText.trim()
        console.warn("[CommandRunner]", root._describeCommand(), "exited with code", root._exitCode, detail !== "" ? ("(" + detail + ")") : "")
      }
      root.failed(root._exitCode, root._stderrText)
      return
    }

    if (root.parseJson) {
      var trimmed = root._stdoutText.trim()
      if (trimmed === "") {
        var emptyErr = "Empty JSON output"
        if (root.logErrors)
          console.warn("[CommandRunner]", root._describeCommand(), "JSON parse error:", emptyErr)
        root.failed(-1, emptyErr)
        return
      }
      try {
        var parsed = JSON.parse(trimmed)
        root.succeeded(root._stdoutText, parsed)
      } catch (e) {
        var msg = String(e)
        if (root.logErrors)
          console.warn("[CommandRunner]", root._describeCommand(), "JSON parse error:", msg)
        root.failed(-1, msg)
      }
      return
    }

    root.succeeded(root._stdoutText, undefined)
  }

  property Timer _debounceTimer: Timer {
    interval: Math.max(0, root.debounceMs)
    repeat: false
    onTriggered: root._startNow()
  }

  property Process _proc: Process {
    running: false
    command: []

    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        if (!root._isCurrentProc()) return
        root._stdoutText = String(text || "")
        root._stdoutDone = true
        root._maybeFinalize()
      }
    }

    stderr: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        if (!root._isCurrentProc()) return
        root._stderrText = String(text || "")
        root._stderrDone = true
        root._maybeFinalize()
      }
    }

    onExited: function(exitCode) {
      if (root._isCurrentProc()) {
        root._exitCode = exitCode
        root._exited = true
        root._maybeFinalize()
      }
      if (root._pendingStart && !_proc.running) {
        root._launch()
      }
    }

    onRunningChanged: {
      if (!_proc.running && root._pendingStart) {
        root._launch()
      }
    }
  }
}
