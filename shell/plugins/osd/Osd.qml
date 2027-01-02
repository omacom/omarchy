import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "OsdModel.js" as OsdModel

Item {
  id: root

  property var shell: null
  // Where shell.json's osd.position puts it: top, bottom, a corner or center.
  readonly property string position: String(shell?.shellConfig?.osd?.position || "bottom")

  readonly property bool opened: Commons.OsdState.opened
  readonly property string icon: Commons.OsdState.icon
  readonly property string message: Commons.OsdState.message
  readonly property string iconKey: Commons.OsdState.iconKey
  readonly property int value: Commons.OsdState.value
  readonly property int maxValue: Commons.OsdState.maxValue
  readonly property bool hasProgress: Commons.OsdState.hasProgress
  readonly property int duration: Commons.OsdState.duration

  function iconFor(name, percent) {
    return OsdModel.iconFor(name, percent)
  }

  function show(iconName, rawMessage, rawValue, rawMax, rawDuration, audioSink) {
    var port = audioSink ? PulseAudio.ports[audioSink] : PulseAudio.defaultPort
    var next = OsdModel.stateForShow(iconName, rawMessage, rawValue, rawMax, rawDuration, Commons.I18n.formatNumber, port)
    if (Commons.OsdState.sessionLocked) {
      next = OsdModel.lockState(next, Commons.I18n.formatNumber)
      if (!next) return
    }
    Commons.OsdState.present(next, OsdModel.widestIcon)
  }

  function open(payloadJson) {
    try {
      var p = JSON.parse(payloadJson || "{}")
      show(p.icon || "", p.message || "", p.value === undefined ? "" : String(p.value), p.max === undefined ? "100" : String(p.max), p.duration === undefined ? "1200" : String(p.duration), p.audioSink)
      return true
    } catch (e) {
      return false
    }
  }

  function close() {
    Commons.OsdState.close()
  }

  Component.onDestruction: Commons.OsdState.close()

  ShellIpc {
    target: "osd"
    function show(payloadJson: string): string {
      return root.open(payloadJson) ? "ok" : "invalid payload: " + payloadJson
    }
    function close(): string { root.close(); return "ok" }
    function state(): string { return root.opened ? "open" : "closed" }
    function ping(): string { return "ok" }
  }

  OverlayWindow {
    id: panel
    shown: Commons.OsdState.opened && !Commons.OsdState.sessionLocked
    shownKeyboardFocus: WlrKeyboardFocus.None
    WlrLayershell.namespace: "omarchy-osd"
    // Visual-only surface: keep the layer-shell input region empty so the OSD
    // never blocks clicks to the desktop below it.
    mask: Region {}

    OsdCard {
      id: card
      readonly property int edge: Style.space(67)
      x: root.position.endsWith("-left") ? edge : root.position.endsWith("-right") ? parent.width - width - edge : Math.round((parent.width - width) / 2)
      y: root.position === "center" ? Math.round((parent.height - height) / 2) : root.position.startsWith("top") ? edge : parent.height - height - edge
      shown: panel.shown
    }
  }
}
