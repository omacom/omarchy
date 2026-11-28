import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire
import qs.Commons as Commons
import "Model.js" as Model

// One preview for the shell, shared by the camera buttons on every monitor.
Item {
  id: root

  readonly property bool running: previewProc.running
  property bool stopping: false
  readonly property var cameraNodes: Pipewire.nodes.values.filter(function(node) {
    return node.type === PwNodeType.VideoSource
  })
  readonly property string device: Model.previewDevice(cameraNodes.filter(function(node) {
    return node.ready
  }).map(function(node) { return node.properties }))

  function open(device) {
    if (!device || previewProc.running) return
    stopping = false
    previewProc.command = ["omarchy-camera", "preview", device]
    previewProc.running = true
  }

  function close() {
    stopping = true
    previewProc.running = false
  }

  PwObjectTracker { objects: root.cameraNodes }

  Process {
    id: previewProc
    onExited: function(code, status) {
      if (!root.stopping && (code !== 0 || status !== 0)) {
        Quickshell.execDetached(["omarchy-notification-send", "-u", "normal",
          Commons.I18n.t("camera.previewFailed")])
      }
      root.stopping = false
    }
  }
}
