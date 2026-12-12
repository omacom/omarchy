import QtQuick
import Quickshell.Services.Pipewire
import qs.Ui
import qs.Commons

BarWidget {
  id: root
  moduleName: "omarchy.microphone"


  readonly property var source: Pipewire.defaultAudioSource
  // A virtual source is untyped in Quickshell, so it has no PwNode.audio; its
  // volume and mute go through wpctl (UntypedInput).
  readonly property bool viaWpctl: UntypedInput.active
  readonly property bool muted: viaWpctl ? (!UntypedInput.known || UntypedInput.muted) : (source && source.audio ? source.audio.muted : true)
  readonly property real volume: viaWpctl ? UntypedInput.volume : (source && source.audio ? source.audio.volume : 0)
  readonly property var nodes: Pipewire.nodes ? Pipewire.nodes.values : []
  // PwNodeLinkTracker can omit the source's links when a level meter is already attached.
  readonly property var micLinkGroups: {
    if (!source || !Pipewire.linkGroups) return []
    var groups = Pipewire.linkGroups.values
    var linked = []
    for (var i = 0; i < groups.length; i++) {
      if (groups[i].source === source) linked.push(groups[i])
    }
    return linked
  }
  readonly property var nodeNames: {
    var names = []
    for (var i = 0; i < nodes.length; i++)
      if (nodes[i] && nodes[i].name) names.push(String(nodes[i].name))
    return names
  }

  readonly property var activeStreams: AudioNodes.activeRecordingStreams(micLinkGroups, PwLinkState.Active, nodeNames)

  readonly property bool inUse: activeStreams.length > 0 && !muted

  visible: source !== null
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  function toggleMute() {
    if (viaWpctl) {
      if (UntypedInput.known) UntypedInput.setMuted(!UntypedInput.muted)
    }
    else if (source && source.audio) source.audio.muted = !source.audio.muted
  }

  // Bind link states and recording nodes' mute and category properties.
  PwObjectTracker {
    objects: [root.source, ...root.micLinkGroups, ...root.micLinkGroups.map(group => group.target)]
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.muted ? "󰍭" : "󰍬"
    active: root.inUse
    tooltipText: root.muted ? I18n.t("bar.microphoneMuted") : (root.inUse ? I18n.t("bar.microphoneInUse") : I18n.t("bar.microphoneLive"))
    onPressed: function(b) {
      if (b === Qt.MiddleButton) {
        if (!root.bar) return
        if (!root.bar.shell || typeof root.bar.shell.toggle !== "function" || !root.bar.shell.toggle("omarchy.audio", "{}"))
          root.bar.run("omarchy-shell shell toggle omarchy.audio")
      } else {
        root.toggleMute()
      }
    }
    onWheelMoved: function(delta) {
      var step = 0.05
      if (root.viaWpctl) {
        if (UntypedInput.known) UntypedInput.setVolume(root.volume + (delta > 0 ? step : -step))
        return
      }
      if (!root.source || !root.source.audio) return
      root.source.audio.volume = Math.max(0, Math.min(1, root.volume + (delta > 0 ? step : -step)))
    }
  }
}
