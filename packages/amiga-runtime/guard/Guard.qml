pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Wayland
import "AmigaInput" as Native

Item {
  id: root
  property string token: ""
  property string monitorName: ""
  property string appId: ""
  property string pendingAppId: ""
  property string reason: ""
  property bool dismissed: false
  property bool armed: false
  property bool frameReady: false
  property bool captureFailed: false
  property bool directPresented: false

  property bool requestedMuted: true
  property bool audioMuted: true
  property int audioRevision: 0
  property int navigationRevision: 0
  property string navigationDirection: ""
  function requestNavigation(direction) {
    navigationDirection = direction
    navigationRevision++
  }
  property string hintOn: "M = Turn On Audio"
  property string hintOff: "M = Turn Off Audio"
  function requestAudioToggle() { requestedMuted = !requestedMuted; audioRevision++ }
  function audioApplied(owner, revision, muted) {
    if (owner !== token || !active || revision !== audioRevision) return "stale"
    audioMuted = muted; hint.restart(); return "ok"
  }
  Timer { id: hint; interval: 2000 }
  property string demoTitle: ""
  property bool titlePending: false
  property int presentationGeneration: 0
  property int titlePendingGeneration: 0
  function frameArrived(generation) {
    // After a capture failure only direct() may reveal, never late capture content.
    if (captureFailed && !directPresented) return
    if (generation !== presentationGeneration || !active || dismissed || appId === "") return
    captureDeadline.stop()
    frameReady = true
    if (titlePending && generation === titlePendingGeneration) {
      titlePending = false
      titleHint.restart()
      hint.restart()
    }
  }
  function captureStopped() {
    if (captureFailed || !active || dismissed || appId === "" || source === null) return
    // Some compositor/GPU combinations reject toplevel screencopy. Keep the
    // black shield up and ask the controller to fullscreen the owned client;
    // direct() reveals it once the compositor has confirmed that state.
    captureDeadline.stop(); frameReady = false; captureFailed = true; reason = "capture-fallback"
  }
  function direct(owner) {
    if (owner !== token || !active || dismissed || !captureFailed || appId === "") return "closed"
    directPresented = true; frameArrived(presentationGeneration); return "ok"
  }
  Timer { id: titleHint; interval: 5000 }
  Timer { id: captureDeadline; interval: 1500; onTriggered: root.captureStopped() }

  signal opened(string owner)
  signal closed(string owner)
  signal controlKey()
  readonly property bool active: token !== ""
  readonly property var source: {
    const windows = ToplevelManager.toplevels.values
    for (const w of windows) if (w.appId === root.appId) return w
    return null
  }
  function begin(owner, monitor) {
    if (active || !/^[a-f0-9]{32}$/.test(owner)) return "busy"
    if (!motion.ready) return "input-unavailable"
    requestedMuted = true; audioMuted = true; audioRevision = 0; navigationRevision = 0; navigationDirection = ""
    presentationGeneration = 0; titlePendingGeneration = 0; titlePending = false; titleHint.stop(); captureDeadline.stop(); demoTitle = ""
    monitorName = monitor; appId = ""; pendingAppId = ""; dismissed = false; reason = ""; armed = true; captureFailed = false; directPresented = false
    token = owner; lease.restart(); hint.restart(); opened(owner); return "ok"
  }
  function poll(owner) {
    if (owner !== token || !active) return JSON.stringify({state: "closed", reason: reason || "ownership-lost"})
    lease.restart()
    return JSON.stringify({state: dismissed ? "dismissed" : "active", reason: reason, frameReady: frameReady, armed: armed, requestedMuted: requestedMuted, audioMuted: audioMuted, audioRevision: audioRevision, titleVisible: titleHint.running, demoTitle: demoTitle, hintVisible: hint.running, hintText: audioMuted ? hintOn : hintOff, relativeReady: motion.ready, navigationRevision: navigationRevision, navigationDirection: navigationDirection, captureFailed: captureFailed})
  }
  function present(owner, monitor, id, title) {
    if (owner !== token || !active || dismissed) return "closed"
    if (!/^org\.omarchy\.amiga-screensaver\.[a-f0-9]{32}$/.test(id)) return "invalid"
    titleHint.stop(); captureDeadline.stop(); appId = ""; pendingAppId = id; monitorName = monitor; frameReady = false; captureFailed = false; directPresented = false
    demoTitle = title || ""; titlePending = false; return "ok"
  }
  function commit(owner) {
    if (owner !== token || !active || dismissed || pendingAppId === "") return "closed"
    presentationGeneration++; titlePendingGeneration = presentationGeneration
    titlePending = true; appId = pendingAppId; pendingAppId = ""; captureDeadline.restart(); return "ok"
  }
  function cover(owner) {
    if (owner !== token || !active || dismissed) return "closed"
    appId = ""; pendingAppId = ""; frameReady = false; reason = ""; titlePending = false; captureFailed = false; directPresented = false; titleHint.stop(); captureDeadline.stop(); return "ok"
  }
  function dismiss(why) { if (!dismissed) { dismissed = true; reason = why } }
  function end(owner) {
    if (owner !== token || !active) return "closed"
    token = ""; appId = ""; lease.stop(); captureDeadline.stop(); closed(owner); return "ok"
  }
  // Renderer probing and a fresh saved-state child can legitimately take more
  // than ten seconds between polls during a shielded transition. The controller
  // renews this lease whenever it is responsive; an actual lost controller still
  // releases the guard after this bounded minute.
  Timer { id: lease; interval: 60000; onTriggered: { root.reason = "lease-expired"; root.end(root.token) } }
  // Classified protocol deltas share Qt's actual wl_pointer/connection.
  // ext-idle-notify cannot exempt M/Left/Right; emit classified controlKey().
  Native.RelativeMotion {
    id: motion
    onButton: { if (root.active) root.dismiss("button") }
    onWheel: { if (root.active) root.dismiss("wheel") }
    onMotion: (dx, dy) => { if (root.active && (dx !== 0 || dy !== 0)) root.dismiss("motion") }
    onReadyChanged: { if (root.active && !ready) root.dismiss("input-unavailable") }
  }
  Variants {
    model: Quickshell.screens
    PanelWindow {
      id: panel
      required property var modelData
      screen: modelData
      visible: root.active
      anchors { top: true; bottom: true; left: true; right: true }
      // Keep the layer surface alpha-capable so Hyprland does not occlude the
      // captured client and stop its frame callbacks. The scene remains
      // visually opaque through this fallback plus the owned capture.
      color: "transparent"
      exclusionMode: ExclusionMode.Ignore
      WlrLayershell.namespace: "omarchy-amiga-screensaver"
      WlrLayershell.layer: WlrLayer.Overlay
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
      Rectangle {
        id: captureBackdrop
        anchors.fill: parent
        color: "black"
        visible: panel.screen.name !== root.monitorName || !root.directPresented
      }
      // Export ONLY the owned toplevel, never the output (which recurses and
      // includes pinned panels). Opaque overlay keeps desktop UI underneath.
      ScreencopyView {
        anchors.fill: parent
        captureSource: panel.screen.name === root.monitorName ? root.source : null
        live: root.active && !root.dismissed && !root.captureFailed
        paintCursor: false
        onCaptureSourceChanged: {
          const generation = root.presentationGeneration
          Qt.callLater(function() {
            if (panel.screen.name === root.monitorName && captureSource && hasContent)
              root.frameArrived(generation)
          })
        }
        onHasContentChanged: if (panel.screen.name === root.monitorName && !root.directPresented) {
          if (!hasContent) root.frameReady = false
          else root.frameArrived(root.presentationGeneration)
        }
        onStopped: root.captureStopped()
      }
      Item {
        anchors.fill: parent; focus: true
        Keys.onPressed: event => {
          event.accepted = true
          if (event.key === Qt.Key_M) {
            root.controlKey()
            if (!event.isAutoRepeat) root.requestAudioToggle()
          } else if (event.key === Qt.Key_Left || event.key === Qt.Key_Right) {
            root.controlKey()
            if (!event.isAutoRepeat) root.requestNavigation(event.key === Qt.Key_Left ? "previous" : "next")
          } else root.dismiss("key")
        }
        Keys.onReleased: event => {
          event.accepted = true
          if (event.key === Qt.Key_M || event.key === Qt.Key_Left || event.key === Qt.Key_Right) root.controlKey()
        }
      }
      MouseArea {
        anchors.fill: parent; hoverEnabled: true
        acceptedButtons: Qt.AllButtons; cursorShape: Qt.BlankCursor
        onPressed: root.dismiss("button")
        onWheel: root.dismiss("wheel")
        // Absolute position/enter includes compositor warps; intentionally ignored.
      }
      Rectangle {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: controls.top; anchors.bottomMargin: 12
        width: Math.min(titleLabel.implicitWidth + 32, parent.width - 64)
        height: titleLabel.implicitHeight + 18
        radius: 8; color: "#202020"
        visible: root.active && titleHint.running && root.demoTitle !== "" && panel.screen.name === root.monitorName
        Text {
          id: titleLabel; anchors.centerIn: parent
          width: Math.min(implicitWidth, parent.width - 32)
          text: root.demoTitle; textFormat: Text.PlainText; elide: Text.ElideRight
          font.pixelSize: 18; color: "white"
        }
      }
      Rectangle {
        id: controls
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom; anchors.bottomMargin: 32
        width: hintLabel.implicitWidth + 32; height: hintLabel.implicitHeight + 18
        radius: 8; color: "#202020"
        visible: root.active && hint.running && panel.screen.name === root.monitorName
        Text {
          id: hintLabel; anchors.centerIn: parent
          text: (root.audioMuted ? root.hintOn : root.hintOff) + "   |   ← / →"
          font.pixelSize: 18; color: "white"
        }
      }
    }
  }
}
