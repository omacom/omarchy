import QtQuick
import Quickshell
import Quickshell.Io

// Presses the real workspace buttons with the bar's command calls stubbed:
// the active number cycles the layout unless cycleLayoutOnClick is false, and
// pressing another number focuses that workspace either way.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []
  property var widgetComponent: null
  property var widget: null
  property var buttons: []
  property var activeButton: null
  property var otherButton: null
  property int activeId: -1
  property int otherId: -1
  property var steps: []
  property int step: 0
  property bool waitingForReady: false
  property int waitedMs: 0

  function check(condition, message) {
    if (!condition) failures = failures.concat([String(message)])
  }

  // The Workspaces widget's only interactive items are its WidgetButtons.
  function collectButtons(item, out) {
    if (!item) return out
    if (typeof item.modelData === "number" && typeof item.shown === "boolean") out.push(item)
    var children = item.children || []
    for (var i = 0; i < children.length; i++) collectButtons(children[i], out)
    return out
  }

  function clearCalls() {
    fakeBar.calls = []
  }

  function lastCall() {
    return fakeBar.calls.length ? fakeBar.calls[fakeBar.calls.length - 1] : ""
  }

  // What a cloned widget sees as its bar: the fields the workspaces widget
  // and its buttons read, and a run() that records instead of acting.
  QtObject {
    id: fakeBar

    property var cycleLayoutOnClick: undefined
    property bool vertical: false
    property int barSize: 24
    property color foreground: "#ffffff"
    property color barForeground: "#ffffff"
    property color urgent: "#ff0000"
    property color background: "#000000"
    property string fontFamily: "monospace"
    property bool foregroundAnimationEnabled: false
    property var calls: []

    function run(command) { calls = calls.concat([String(command)]) }
    function hideTooltip(target) {}
  }

  Component.onCompleted: {
    widgetComponent = Qt.createComponent("file://" + root.rootPath + "/shell/plugins/bar/widgets/Workspaces.qml")
    steps = [
      [function() {
        if (!root.widgetComponent) return
        if (root.widgetComponent.status === Component.Error) {
          root.check(false, "Workspaces.qml loads: " + componentError())
          return
        }
        if (root.widgetComponent.status !== Component.Ready) return
        if (!root.widget) root.widget = root.widgetComponent.createObject(root, { bar: fakeBar })
        root.check(root.widget !== null, "the workspaces widget is created")
      }, 3000, function() {
        if (!root.widget) return true
        return root.widget.monitor !== null && root.widget.monitor !== undefined && root.collectButtons(root.widget, []).length > 0
      }],

      [function() {
        if (!root.widget) return
        root.check(root.widget.monitor !== null && root.widget.monitor !== undefined, "the widget sees a monitor")
        root.buttons = root.collectButtons(root.widget, [])
        root.check(root.buttons.length > 0, "the widget has workspace buttons: " + root.buttons.length)
        for (var i = 0; i < root.buttons.length; i++) {
          if (root.buttons[i].shown) root.activeButton = root.buttons[i]
          else if (!root.otherButton) root.otherButton = root.buttons[i]
        }
        root.check(root.activeButton !== null, "an active workspace button is there")
        root.check(root.otherButton !== null, "another workspace button is there")
        if (root.activeButton) root.activeId = root.activeButton.modelData
        if (root.otherButton) root.otherId = root.otherButton.modelData
      }, 50],

      // When cycleLayoutOnClick is unset (undefined), the active number still cycles.
      [function() {
        if (!root.activeButton) return
        root.clearCalls()
        root.activeButton.triggerPress(0)
      }, 3000, function() {
        return !root.activeButton || root.lastCall().indexOf("workspace-layout-toggle") !== -1
      }],
      [function() {
        root.check(root.lastCall().indexOf("workspace-layout-toggle") !== -1,
          "the active workspace cycles the layout when cycleLayoutOnClick is undefined: " + root.lastCall())
      }, 50],

      // Another number focuses that workspace without cycling the layout.
      [function() {
        if (!root.otherButton) return
        root.clearCalls()
        root.otherButton.triggerPress(0)
      }, 3000, function() {
        return !root.otherButton || root.widget.activeWorkspaceId() === root.otherId
      }],
      [function() {
        root.check(root.widget.activeWorkspaceId() === root.otherId,
          "another workspace number focuses it: expected " + root.otherId + ", got " + root.widget.activeWorkspaceId())
        root.check(fakeBar.calls.length === 0,
          "another workspace number does not cycle the layout: " + root.lastCall())
        if (root.activeButton) root.activeButton.triggerPress(0)
      }, 3000, function() {
        return !root.activeButton || root.widget.activeWorkspaceId() === root.activeId
      }],

      // With the click off, the active number is inert.
      [function() {
        root.check(root.widget.activeWorkspaceId() === root.activeId,
          "restored active workspace before off check: expected " + root.activeId + ", got " + root.widget.activeWorkspaceId())
        fakeBar.cycleLayoutOnClick = false
      }, 50],
      [function() {
        if (!root.activeButton) return
        root.clearCalls()
        root.activeButton.triggerPress(0)
      }, 150],
      [function() {
        root.check(fakeBar.calls.length === 0,
          "the active workspace does nothing while the click is off: " + root.lastCall())
      }, 50],

      // Other numbers still focus with the click off, then restore the original workspace.
      [function() {
        if (!root.otherButton) return
        root.clearCalls()
        root.otherButton.triggerPress(0)
      }, 3000, function() {
        return !root.otherButton || root.widget.activeWorkspaceId() === root.otherId
      }],
      [function() {
        root.check(root.widget.activeWorkspaceId() === root.otherId,
          "another workspace number still focuses it with the click off: expected " + root.otherId + ", got " + root.widget.activeWorkspaceId())
        root.check(fakeBar.calls.length === 0,
          "another workspace number does not cycle with the click off: " + root.lastCall())
        if (root.activeButton) root.activeButton.triggerPress(0)
      }, 3000, function() {
        return !root.activeButton || root.widget.activeWorkspaceId() === root.activeId
      }],

      // With the click explicitly on, the active number cycles again.
      [function() {
        fakeBar.cycleLayoutOnClick = true
      }, 50],
      [function() {
        if (!root.activeButton) return
        root.clearCalls()
        root.activeButton.triggerPress(0)
      }, 3000, function() {
        return !root.activeButton || root.lastCall().indexOf("workspace-layout-toggle") !== -1
      }],
      [function() {
        root.check(root.lastCall().indexOf("workspace-layout-toggle") !== -1,
          "the active workspace cycles the layout when cycleLayoutOnClick is true: " + root.lastCall())
      }, 50]
    ]

    stepper.start()
  }

  function componentError() {
    return root.widgetComponent ? root.widgetComponent.errorString() : ""
  }

  Timer {
    id: stepper
    interval: 10
    onTriggered: {
      if (root.step >= root.steps.length) {
        result.setText(JSON.stringify({ ok: root.failures.length === 0, failures: root.failures }))
        quitter.start()
        return
      }
      var current = root.steps[root.step]
      if (root.waitingForReady) {
        var done = false
        try {
          done = current[2]()
        } catch (e) {
          root.check(false, "step " + (root.step + 1) + " wait threw: " + e)
          done = true
        }
        if (done || root.waitedMs >= current[1]) {
          root.step++
          root.waitingForReady = false
          root.waitedMs = 0
          interval = 10
        } else {
          root.waitedMs += 50
          interval = 50
        }
        restart()
        return
      }

      try {
        current[0]()
      } catch (e) {
        root.check(false, "step " + (root.step + 1) + " threw: " + e)
      }
      if (current.length > 2) {
        var ready = false
        try {
          ready = current[2]()
        } catch (e) {
          root.check(false, "step " + (root.step + 1) + " wait threw: " + e)
          ready = true
        }
        if (ready) {
          root.step++
          interval = 10
        } else {
          root.waitingForReady = true
          root.waitedMs = 0
          interval = 50
        }
      } else {
        root.step++
        interval = current[1]
      }
      restart()
    }
  }

  FileView {
    id: result
    path: root.resultPath
  }

  Timer {
    id: quitter
    interval: 200
    onTriggered: Qt.quit()
  }
}
