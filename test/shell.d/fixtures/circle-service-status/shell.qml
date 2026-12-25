import QtQuick
import Quickshell
import Quickshell.Io
import "plugins/panels/circle" as Circle

ShellRoot {
  id: root
  property bool checkedActive: false
  property bool triedFailedStart: false
  property bool pluginChecksPassed: false
  property bool checkingRefresh: false
  property bool stalePeerShown: false

  Circle.Service {
    id: circle
    onPeersChanged: {
      if (root.checkingRefresh && circle.peers.some(peer => peer.name === "old-peer")) root.stalePeerShown = true
    }
  }

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  }

  Timer {
    interval: 25
    running: true
    repeat: true
    onTriggered: {
      if (circle.busy) return
      if (root.checkingRefresh) {
        stop()
        var freshPeer = circle.peers.find(peer => peer.name === "new-peer")
        result.setText(JSON.stringify({
          ok: root.pluginChecksPassed && !root.stalePeerShown && freshPeer && freshPeer.state === "reachable",
          stalePeerShown: root.stalePeerShown,
          peers: circle.peers
        }))
        return
      }
      if (!root.checkedActive && circle.anyServiceError) {
        root.checkedActive = true
        // The demo plugin isn't installed there, so loading the list again removes it.
        circle.omarchyPath = Quickshell.env("OMARCHY_TEST_CIRCLE_PATH")
        circle.refresh(false)
        return
      }
      if (root.checkedActive && !root.triedFailedStart) {
        if (circle.anyServiceError || circle.peers.length === 0) return
        root.triedFailedStart = true
        circle.plugins = [{ id: "failing", service: { enableCommand: ["false"], statusCommand: ["false"] } }]
        circle.togglePluginService(circle.plugins[0])
        return
      }
      if (root.triedFailedStart && !circle.lastError) return
      var failed = circle.serviceState("failing")
      root.pluginChecksPassed = root.checkedActive && !circle.anyServiceError && root.triedFailedStart && !failed.enabled && !failed.busy
      root.checkingRefresh = true
      circle.refresh(false)
      circle.applyLocalConfigSnapshot('{"peers":{"new-peer":{}}}')
      circle.refresh(false)
    }
  }

  Component.onCompleted: {
    circle.plugins = [{ id: "demo", service: { statusCommand: ["printf", "%s", '{"error":true}'] } }]
    circle.pollServicePlugins()
  }
}
