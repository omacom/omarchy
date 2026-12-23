import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "omarchy.workspaces"

  // Unread events belong to windows. Derive the dot from the workspace's
  // current members so moving a window carries its event to the new number.
  readonly property bool agentDots: setting("agentDots", false) === true
  property var unreadAgents: ({})
  // Windows whose title has been idle since their last result.
  property var settledAgents: ({})
  readonly property var agentPriority: ["", "running", "done", "failed", "plan", "question", "permission"]
  onAgentDotsChanged: if (!agentDots) { unreadAgents = ({}); settledAgents = ({}) }

  function windowKey(address) {
    return String(address || "").toLowerCase().replace(/^0x/, "")
  }

  function forgetAgent(address) {
    var key = root.windowKey(address)
    if (!root.unreadAgents[key]) return
    var next = Object.assign({}, root.unreadAgents)
    delete next[key]
    root.unreadAgents = next
  }

  function noteAgent(address, reason) {
    if (!root.agentDots) return
    var key = root.windowKey(address)
    if (!/^[0-9a-f]{1,16}$/.test(key)) return
    if (reason === "clear") return root.forgetAgent(key)
    if (reason === "input") reason = "question"
    if (root.agentPriority.indexOf(reason) < 2 || root.unreadAgents[key] === reason) return
    var active = Hyprland.activeToplevel
    if (active && root.windowKey(active.address) === key) return
    var window = Hyprland.toplevels.values.find(function(w) { return root.windowKey(w.address) === key })
    if (!window) return
    root.settledAgents[key] = !root.agentRunning(window)
    var next = Object.assign({}, root.unreadAgents)
    next[key] = reason
    root.unreadAgents = next
  }

  // A new turn shows that the result was seen, also when focus never left
  // the window. Clear the result once the agent's title reports work again
  // after being idle: a completion hook can run while the spinner still turns.
  function noteTitle(data) {
    var text = String(data || "")
    var comma = text.indexOf(",")
    var key = root.windowKey(text.slice(0, comma))
    var event = root.unreadAgents[key]
    if (comma < 0 || (event !== "done" && event !== "failed")) return
    var window = Hyprland.toplevels.values.find(function(w) { return root.windowKey(w.address) === key })
    if (!window) return
    if (!root.agentRunning({ wayland: window.wayland, title: text.slice(comma + 1) })) root.settledAgents[key] = true
    else if (root.settledAgents[key]) root.forgetAgent(key)
  }

  // A spinner can stop for a prompt or an interruption. Only the agent's
  // completion event can mark a result unread. Exclude static ✳ and ◆ titles.
  function agentRunning(window) {
    if (!window.wayland || !/^org\.omarchy\.(agent|codex|claude|agy)$/.test(window.wayland.appId)) return false
    var title = window.title || ""
    return /^[\u2801-\u28ff◐◓◑◒✢✶✻✽·•*] /.test(title)
      || /^codex \| (Working|Thinking|Running|Executing|Reviewing|Compacting)( \||$)/i.test(title)
  }

  function agentStatus(windows) {
    var best = 0
    for (var i = 0; i < windows.length; i++) {
      var w = windows[i]
      var event = root.unreadAgents[root.windowKey(w.address)]
      if (event) best = Math.max(best, root.agentPriority.indexOf(event))
      else if (!best && root.agentRunning(w)) best = 1
    }
    return root.agentPriority[best]
  }

  // Keep each hue recognisable even when the theme uses a different accent.
  function agentColor(status) {
    var light = (root.bar ? root.bar.background : Commons.Color.background).hslLightness > 0.5
    switch (status) {
    case "permission": return light ? "#b85100" : "#ffa034"
    case "question": return light ? "#1565c0" : "#56b5ff"
    case "plan": return light ? "#7838b9" : "#bc88ff"
    case "failed": return light ? "#c82136" : "#ff6070"
    case "done": return light ? "#388128" : "#9ece6a"
    default: return light ? "#666666" : "#989898"
    }
  }

  // Every monitor has workspaces 1-10 of its own, which Hyprland numbers in a
  // block of ten per monitor: 1-10, 11-20, and so on (see
  // default/hypr/monitor-workspaces.lua). Each bar shows its own monitor's block,
  // numbered 1-10, and the one that monitor shows, whichever monitor has focus.
  readonly property int slots: 10

  readonly property var monitor: {
    var window = root.QsWindow.window
    var screen = window ? window.screen : null
    return screen ? Hyprland.monitorFor(screen) : Hyprland.focusedMonitor
  }
  readonly property string monitorName: root.monitor ? root.monitor.name : ""

  // Connector -> block, from the file Hyprland keeps them in.
  property var blocks: ({})

  function readBlocks(text) {
    var next = {}
    var lines = String(text || "").split("\n")
    for (var i = 0; i < lines.length; i++) {
      var fields = lines[i].split("\t")
      if (fields.length >= 3 && fields[1] !== "") next[fields[1]] = parseInt(fields[0], 10)
    }
    root.blocks = next
  }

  FileView {
    path: (Quickshell.env("XDG_STATE_HOME") || Quickshell.env("HOME") + "/.local/state") + "/omarchy/monitors/workspaces"
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.readBlocks(text())
    onLoadFailed: root.readBlocks("")
  }

  function blockOf(id) {
    return Math.floor((id - 1) / root.slots)
  }

  function slotOf(id) {
    return (id - 1) % root.slots + 1
  }

  function activeWorkspaceId() {
    return root.monitor && root.monitor.activeWorkspace ? root.monitor.activeWorkspace.id : -1
  }

  // Until Hyprland has written the file, the workspace a monitor shows is in
  // its own block.
  readonly property int block: {
    var block = root.blocks[root.monitorName]
    if (block !== undefined) return block
    var active = root.activeWorkspaceId()
    return active > 0 ? root.blockOf(active) : 0
  }

  function workspaceById(id) {
    var values = Hyprland.workspaces.values
    for (var i = 0; i < values.length; i++) {
      if (values[i].id === id) return values[i]
    }

    return null
  }

  // The first five of the monitor's own, and any of the rest that exist. After
  // them come workspaces that are only visiting: those of a monitor that is
  // unplugged, which had no room to join this one's.
  function workspaceIds() {
    var base = root.block * root.slots
    var ids = [base + 1, base + 2, base + 3, base + 4, base + 5]
    var guests = []
    var values = Hyprland.workspaces.values

    for (var i = 0; i < values.length; i++) {
      var id = values[i].id
      if (id <= 0) continue
      if (root.blockOf(id) === root.block) {
        if (ids.indexOf(id) === -1) ids.push(id)
      } else if (values[i].monitor && values[i].monitor.name === root.monitorName) {
        guests.push(id)
      }
    }

    ids.sort(function(left, right) { return left - right })
    guests.sort(function(left, right) { return left - right })
    return ids.concat(guests)
  }

  function dispatch(expression) {
    Hyprland.dispatch(expression)
  }

  function focusWorkspace(id) {
    if (root.blockOf(id) === root.block) {
      root.dispatch("o.workspaces.focus(" + root.slotOf(id) + ", \"" + root.monitorName + "\")")
    } else {
      root.dispatch("hl.dsp.focus({ workspace = \"" + id + "\" })")
    }
  }

  // A wheel notch moves one entry along the row, and a touchpad adds up its
  // smaller deltas until they make a notch's worth.
  property real wheelAccumulator: 0

  function scrollWorkspaces(delta) {
    var wheel = Util.wheelSteps(root.wheelAccumulator, delta)
    root.wheelAccumulator = wheel.remainder
    if (wheel.steps === 0) return

    // Holds at either end rather than wrapping, so a touchpad swipe that runs
    // long stops on the last workspace.
    var ids = root.workspaceIds()
    var index = ids.indexOf(root.activeWorkspaceId())
    if (index === -1) return
    var target = ids[Util.clamp(index - wheel.steps, 0, ids.length - 1)]
    if (target !== ids[index]) root.focusWorkspace(target)
  }

  // The workspace each monitor shows carries its layout: a square tiles, a
  // circle scrolls, and a triangle floats. Clicking it cycles to the next one,
  // as Super + L does.
  property string activeMode: "dwindle"
  property bool modeStale: false

  function modeGlyph(mode) {
    if (mode === "scrolling") return "󰝥"
    if (mode === "floating") return "󰔶"
    return "󱓻"
  }

  // A layout only changes through the layout commands, which ask for a refresh,
  // or a config reload, so each workspace's mode is read once and cached rather
  // than running the script on every workspace switch.
  property var modeCache: ({})
  property int modeGeneration: 0
  property int modeProcWorkspace: -1
  property int modeProcGeneration: 0

  function showActiveMode() {
    var mode = root.modeCache[root.activeWorkspaceId()]
    if (mode !== undefined) root.activeMode = mode
    else readMode()
  }

  function readMode() {
    if (modeProc.running) {
      root.modeStale = true
      return
    }
    var id = root.activeWorkspaceId()
    if (id === -1) return
    root.modeProcWorkspace = id
    root.modeProcGeneration = root.modeGeneration
    modeProc.command = ["omarchy-hyprland-workspace-layout-current", String(id)]
    modeProc.running = true
  }

  function refresh() {
    root.modeCache = ({})
    root.modeGeneration++
    readMode()
  }

  // The layout commands act on the focused workspace, so a click on another
  // monitor's bar focuses that monitor first.
  function cycleLayout() {
    if (!root.bar) return
    var command = "omarchy-hyprland-workspace-layout-toggle"
    if (root.monitor && !root.monitor.focused) {
      command = "hyprctl dispatch " + Util.shellQuote("hl.dsp.focus({ monitor = \"" + root.monitorName + "\" })") + " >/dev/null && " + command
    }
    root.bar.run(command)
  }

  Component.onCompleted: refresh()
  onMonitorChanged: root.showActiveMode()

  Connections {
    target: root.monitor
    function onActiveWorkspaceChanged() { root.showActiveMode() }
  }

  Connections {
    target: Hyprland
    function onRawEvent(event) {
      var name = event ? String(event.name) : ""
      if (root.agentDots && (name === "activewindowv2" || name === "closewindow"))
        root.forgetAgent(event.data)
      if (root.agentDots && name === "windowtitlev2") root.noteTitle(event.data)
      if (name === "configreloaded") root.refresh()
      // Quickshell credits every workspace switch to the focused monitor, as
      // the event doesn't say which one switched, and misses the workspace a
      // monitor falls back to when its own is moved away. Moving workspaces
      // between monitors switches the others, so ask Hyprland for the truth.
      // A workspace that changes number is only learned by asking too. Every
      // bar shares what Hyprland answers, so one asks after a plain switch.
      var switched = name === "workspacev2" && root.monitor !== null && root.monitor.focused
      if (switched || name === "moveworkspacev2" || name === "changeworkspaceid") {
        Hyprland.refreshMonitors()
        Hyprland.refreshWorkspaces()
      }
    }
  }

  Process {
    id: modeProc
    stdout: StdioCollector {
      onStreamFinished: {
        var mode = text.trim()
        // A read that started before a refresh may predate the change.
        if (!mode || root.modeProcGeneration !== root.modeGeneration) return
        root.modeCache[root.modeProcWorkspace] = mode
        if (root.modeProcWorkspace === root.activeWorkspaceId()) root.activeMode = mode
      }
    }
    onExited: {
      if (!root.modeStale) return
      root.modeStale = false
      // Deferred: the process still reports running while it signals exit.
      Qt.callLater(root.showActiveMode)
    }
  }

  // Super + L and the default layout change the mode without a focus change,
  // so they ask every bar to read it again.
  ShellIpc {
    target: "omarchy.workspaces"

    function refresh(): void { root.broadcast("refresh") }

    function agentEvent(address: string, reason: string): void {
      var widgets = root.bar ? root.bar.moduleWidgets(root.moduleName) : [root]
      for (var i = 0; i < widgets.length; i++) widgets[i].noteAgent(address, reason)
    }
  }

  readonly property real trailingGap: root.vertical ? 0 : Style.spaceReal(1.5)

  implicitWidth: grid.implicitWidth + trailingGap
  implicitHeight: grid.implicitHeight

  GridLayout {
    id: grid
    anchors.fill: parent
    anchors.rightMargin: root.trailingGap
    columns: root.vertical ? 1 : root.workspaceIds().length
    columnSpacing: root.vertical ? 0 : Style.space(1)
    rowSpacing: root.vertical ? Style.space(2) : 0

    Repeater {
      model: root.workspaceIds()

      WidgetButton {
        required property int modelData

        readonly property var workspace: root.workspaceById(modelData)
        readonly property bool occupied: workspace !== null && workspace.toplevels.values.length > 0
        readonly property bool shown: root.monitor !== null && root.monitor.activeWorkspace !== null && root.monitor.activeWorkspace.id === modelData
        readonly property int slot: root.slotOf(modelData)
        readonly property bool firstGuest: root.blockOf(modelData) !== root.block && index > 0 && root.blockOf(root.workspaceIds()[index - 1]) === root.block
        required property int index

        // A gap sets visiting workspaces apart from the monitor's own.
        Layout.leftMargin: firstGuest && !root.vertical ? Style.space(6) : 0
        Layout.topMargin: firstGuest && root.vertical ? Style.space(6) : 0

        bar: root.bar
        text: shown ? root.modeGlyph(root.activeMode) : (slot === root.slots ? "0" : String(slot))
        opacity: occupied || shown ? 1 : 0.5
        horizontalMargin: 6
        verticalPadding: 6
        fixedWidth: root.vertical ? root.barSize : Style.space(20)
        fixedHeight: root.barSize
        onPressed: function() {
          if (shown) root.cycleLayout()
          else root.focusWorkspace(modelData)
        }
        onWheelMoved: function(delta) { root.scrollWorkspaces(delta) }

        readonly property string agent: root.agentDots && workspace ? root.agentStatus(workspace.toplevels.values) : ""
        Rectangle {
          visible: parent.agent !== ""
          width: Style.spaceReal(4)
          height: width
          radius: width / 2
          anchors.horizontalCenter: parent.horizontalCenter
          anchors.bottom: parent.bottom
          anchors.bottomMargin: Style.spaceReal(3)
          color: root.agentColor(parent.agent)
        }
      }
    }
  }
}
