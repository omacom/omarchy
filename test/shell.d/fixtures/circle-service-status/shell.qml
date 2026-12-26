import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import "plugins/panels/circle" as Circle

ShellRoot {
  id: root
  property int step: 0
  property bool sawBusy: false
  property bool sawError: false
  property bool errorGone: false
  property bool stalePeerShown: false
  property var openUsage: ({})

  Circle.Service {
    id: circle
    omarchyPath: Quickshell.env("OMARCHY_TEST_CIRCLE_PATH")
    onPeersChanged: if (circle.peers.some(peer => peer.name === "old-peer")) root.stalePeerShown = true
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
      if (root.step === 0) {
        root.sawBusy = circle.anyServiceBusy
        circle.plugins = [{ id: "demo", service: { statusCommand: ["false"] } }]
        circle.pollServicePlugins()
      } else if (root.step === 1) {
        root.sawError = circle.anyServiceError && !circle.anyServiceBusy
        // The plugin isn't in the list, so loading that removes it. The machines
        // change while their status is being looked up, which makes the answer stale.
        circle.refresh(false)
        circle.applyLocalConfigSnapshot('{"peers":{"new-peer":{}}}')
      } else if (root.step === 2) {
        root.errorGone = !circle.anyServiceError
        circle.removePeer({ name: "old-peer", hostKey: "ssh-ed25519 OLD" })
        circle.applyLocalConfigSnapshot('{"peers":{"new-peer":{},"asleep":{}}}')
        circle.watching = true
      } else if (root.step === 3) {
        if (!circle.usage[""] || !circle.usage["new-peer"]) return
        root.openUsage = circle.usage
        circle.watching = false
      } else if (root.step < 8) {
        // Time for what was asking to stop.
      } else {
        stop()
        var freshPeer = circle.peers.find(peer => peer.name === "new-peer")
        result.setText(JSON.stringify({
          ok: root.sawBusy && root.sawError && root.errorGone && !root.stalePeerShown && freshPeer && freshPeer.state === "reachable"
            && circle.lastError.includes(I18n.t("circle.stillAuthorized").arg("old-peer"))
            && circle.lastError.includes(I18n.t("circle.notTold").arg("old-peer"))
            && JSON.stringify(root.openUsage["new-peer"]) === '{"cpu":8,"memoryLeft":9.5}' && !root.openUsage["asleep"]
            && Object.keys(circle.usage).length === 0,
          openUsage: root.openUsage,
          usage: circle.usage,
          sawBusy: root.sawBusy,
          sawError: root.sawError,
          errorGone: root.errorGone,
          lastError: circle.lastError,
          stalePeerShown: root.stalePeerShown,
          peers: circle.peers
        }))
      }
      root.step++
    }
  }

  Component.onCompleted: {
    circle.plugins = [{ id: "demo", service: { statusCommand: ["printf", "%s", '{"busy":true}'] } }]
    circle.pollServicePlugins()
  }
}
