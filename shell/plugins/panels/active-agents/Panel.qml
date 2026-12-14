import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Hyprland
import qs.Commons
import qs.Commons as Commons
import qs.Ui

Panel {
  id: root
  moduleName: "omarchy.active-agents"
  ipcTarget: "omarchy.active-agents"

  // Items inside the panel's lazily built content, null until it first
  // opens. Code inside the content reaches its own ids directly.
  readonly property Item panelFlick: panel.loadedContent ? panel.loadedContent.panelFlick : null
  readonly property Item column: panel.loadedContent ? panel.loadedContent.column : null

  readonly property bool previewMode: moduleName === "preview"
  readonly property var agentActivityService: bar && bar.shell ? bar.shell.firstPartyServiceFor("omarchy.agent-activity") : null
  readonly property var sessions: agentActivityService && Array.isArray(agentActivityService.sessions) ? agentActivityService.sessions : []
  readonly property bool inhibitingSleep: agentActivityService ? agentActivityService.inhibitingSleep === true : false

  readonly property color foreground: bar ? bar.foreground : Commons.Color.foreground
  readonly property color urgent: bar ? bar.urgent : Commons.Color.urgent
  readonly property color dim: Qt.darker(foreground, 1.55)
  readonly property color surface: Commons.Color.popups.background
  readonly property string fontFamily: bar ? bar.fontFamily : Style.font.family
  readonly property string assetsDir: Quickshell.env("OMARCHY_PATH") + "/shell/plugins/agents/assets/"
  readonly property string fallbackAgentGlyph: "\u{f06a9}"
  // Robot face variations distinct from the Agents panel's robot_excited (^ ^):
  // blocked -> robot_confused (!?), working -> robot (awake), done -> robot_happy, idle -> robot_outline (resting).
  readonly property string stateGlyph: blockedCount > 0 ? "\u{f169f}"
    : (workingCount > 0 ? "\u{f06a9}"
    : (doneCount > 0 ? "\u{f1719}" : "\u{f167a}"))
  // How far a lit row reaches past its text, so text stays in line with the hero.
  readonly property real rowBleed: Style.space(8)

  // The page reads top down by who needs you: waiting, working, done, then idle.
  readonly property var byState: {
    var out = { blocked: [], working: [], done: [], idle: [] }
    for (var i = 0; i < sessions.length; i++) {
      var state = String(sessions[i].state || "")
      out[state === "blocked" || state === "working" || state === "done" ? state : "idle"].push(sessions[i])
    }
    return out
  }
  readonly property var groups: [
    { state: "blocked", title: Commons.I18n.t("activeAgents.sectionWaiting"), sessions: byState.blocked },
    { state: "working", title: Commons.I18n.t("activeAgents.sectionWorking"), sessions: byState.working },
    { state: "done", title: Commons.I18n.t("activeAgents.sectionDone"), sessions: byState.done },
    { state: "idle", title: Commons.I18n.t("activeAgents.sectionIdle"), sessions: byState.idle }
  ].filter(function(group) { return group.sessions.length > 0 })
  readonly property var ordered: byState.blocked.concat(byState.working, byState.done, byState.idle)
  readonly property int blockedCount: byState.blocked.length
  readonly property int workingCount: byState.working.length
  readonly property int doneCount: byState.done.length

  readonly property string statusSummary: {
    var parts = []
    if (blockedCount > 0) parts.push(Commons.I18n.tn("activeAgents.waiting", blockedCount).arg(Commons.I18n.formatNumber(blockedCount)))
    if (workingCount > 0) parts.push(Commons.I18n.tn("activeAgents.working", workingCount).arg(Commons.I18n.formatNumber(workingCount)))
    if (doneCount > 0) parts.push(Commons.I18n.tn("activeAgents.done", doneCount).arg(Commons.I18n.formatNumber(doneCount)))
    if (byState.idle.length > 0) parts.push(Commons.I18n.tn("activeAgents.idle", byState.idle.length).arg(Commons.I18n.formatNumber(byState.idle.length)))
    return parts.length > 0 ? parts.join(" · ") : Commons.I18n.t("activeAgents.empty")
  }

  // The cursor follows a session, not a position: the list re-sorts whenever
  // an agent changes state, and the cursor must stay on the same agent.
  property string cursorId: ""
  property bool cursorActive: false
  readonly property int cursorIndex: {
    for (var i = 0; i < ordered.length; i++)
      if (String(ordered[i].id) === cursorId) return i
    return -1
  }

  // Elapsed times read this instead of Date.now(), so they keep telling the
  // truth while the panel sits open. Nothing ticks while it's closed.
  property double nowMs: Date.now()
  Timer {
    interval: 1000
    repeat: true
    triggeredOnStart: true
    running: root.opened && root.sessions.length > 0
    onTriggered: root.nowMs = Date.now()
  }

  // A standalone terminal's window title, as it is now: agents write what
  // they're doing there. Read only while the panel is open.
  readonly property var windowTitles: {
    var out = {}
    if (!opened || !Hyprland.toplevels) return out
    var toplevels = Hyprland.toplevels.values
    for (var i = 0; i < toplevels.length; i++) {
      var key = addressKey(toplevels[i].address)
      if (key !== "") out[key] = String(toplevels[i].title || "")
    }
    return out
  }

  visible: previewMode || sessions.length > 0 || opened
  implicitWidth: visible ? button.implicitWidth : 0
  implicitHeight: visible ? button.implicitHeight : 0

  function addressKey(address) {
    return String(address || "").toLowerCase().replace(/^0x/, "")
  }

  function stateColor(state) {
    if (state === "blocked") return urgent
    if (state === "working") return Commons.Color.accent
    if (state === "done") return foreground
    return dim
  }

  function agentName(session) {
    return session ? String(session.name || session.agent || "") : ""
  }

  function cleanLiveTitle(raw, session) {
    var text = String(raw || "").replace(/^[\u2800-\u28ff\u2733\u2726\u2022\u00b7\u25cf\u25cb\u25c9\u25b8\u25b9\s]+/, "").trim()
    if (!text) return ""
    var lower = text.toLowerCase()
    var name = agentName(session).toLowerCase()
    var agent = String(session && session.agent || "").toLowerCase()
    if (lower === name || lower === agent || ["foot", "ghostty", "kitty", "alacritty", "bash", "zsh", "fish", "tmux", "herdr"].indexOf(lower) >= 0) return ""
    if (text.indexOf("@") > 0 && text.indexOf(":") > 0 && text.indexOf("~") >= 0) return ""
    return text
  }

  // What tells one session from another: the live window title of a terminal
  // of its own, else the title it reported, else its project.
  function headline(session) {
    if (!session) return ""
    var name = agentName(session)
    var live = session.targetKind === "hyprland" ? cleanLiveTitle(windowTitles[addressKey(session.window)], session) : ""
    return live || String(session.title || session.project || session.cwd || name)
  }

  // The agent, its project when the headline is something else, and the
  // multiplexer it runs in.
  function byline(session) {
    if (!session) return ""
    var parts = []
    var head = headline(session)
    var name = agentName(session)
    var project = String(session.project || "")
    if (name !== "" && name !== head) parts.push(name)
    if (project !== "" && project !== head) parts.push(project)
    if (session.targetKind === "tmux") parts.push("tmux")
    else if (session.targetKind === "herdr") parts.push("Herdr")
    return parts.join(" · ")
  }

  // How long the session has been in its current state.
  function elapsed(session) {
    var since = session ? Number(session.stateChangedAt) || 0 : 0
    if (since <= 0) return ""
    var seconds = Math.max(0, Math.floor(nowMs / 1000 - since))
    if (seconds < 60) return Commons.I18n.t("activeAgents.seconds").arg(Commons.I18n.formatNumber(seconds))
    var minutes = Math.floor(seconds / 60)
    if (minutes < 60) return Commons.I18n.t("activeAgents.minutes").arg(Commons.I18n.formatNumber(minutes))
    return Commons.I18n.t("activeAgents.hours").arg(Commons.I18n.formatNumber(Math.floor(minutes / 60))).arg(Commons.I18n.formatNumber(minutes % 60))
  }

  function homeRelative(path) {
    var home = String(Quickshell.env("HOME") || "")
    var value = String(path || "")
    return home !== "" && value.indexOf(home) === 0 ? "~" + value.slice(home.length) : value
  }

  function iconCandidatesForAgent(agentId) {
    var id = String(agentId || "").toLowerCase()
    if (!id) return []
    var base = "file://" + assetsDir
    var out = []
    if (Util.luminance(root.surface || Commons.Color.background) >= 0.5)
      out.push(base + id + "-light.svg")
    out.push(base + id + ".svg")
    return out
  }

  function pointAt(id) {
    cursorId = String(id || "")
    cursorActive = cursorId !== ""
  }

  // The first arrow only shows where the cursor is, as in the other panels.
  function moveCursor(dy) {
    if (ordered.length === 0) return
    pointerGate.reset()
    var index = cursorActive && cursorIndex >= 0 ? Util.clamp(cursorIndex + dy, 0, ordered.length - 1) : Math.max(0, cursorIndex)
    pointAt(ordered[index].id)
  }

  function focusSession(session) {
    if (!session || !session.id) return
    root.close()
    if (agentActivityService && typeof agentActivityService.focusSession === "function")
      agentActivityService.focusSession(session.id)
    else
      Util.execArgv(["omarchy-agent-state", "focus", String(session.id)])
  }

  // With no cursor shown, Enter goes to whoever needs you most.
  function activateCurrent() {
    if (ordered.length === 0) return
    focusSession(ordered[cursorActive && cursorIndex >= 0 ? cursorIndex : 0])
  }

  // Keeps whatever the cursor lands on inside the scrolled view.
  function revealItem(item) {
    if (!item || !column || !panelFlick || !panelFlick.interactive) return
    var top = item.mapToItem(column, 0, 0).y
    var margin = Style.space(12)
    if (top - margin < panelFlick.contentY)
      panelFlick.contentY = Math.max(0, top - margin)
    else if (top + item.height + margin > panelFlick.contentY + panelFlick.height)
      panelFlick.contentY = Math.min(panelFlick.contentHeight - panelFlick.height, top + item.height + margin - panelFlick.height)
  }

  onOpenedChanged: {
    if (!opened) return
    cursorId = ""
    cursorActive = false
    pointerGate.reset()
  }

  // Rows are rebuilt when a snapshot lands; a pointer resting on one must not
  // take the cursor back from the keyboard.
  PointerMoveGate {
    id: pointerGate
    referenceItem: root.column
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.stateGlyph
    // Sleeping agents step back; done returns to full foreground; working or waiting takes accent/urgent.
    foreground: root.doneCount > 0 ? root.barForeground : Qt.darker(root.barForeground, 1.55)
    active: root.blockedCount > 0 || root.workingCount > 0
    activeColor: root.blockedCount > 0 ? root.urgent : Commons.Color.accent
    tooltipText: root.inhibitingSleep ? root.statusSummary + " · " + Commons.I18n.t("activeAgents.keepingAwake") : root.statusSummary
    onPressed: function(buttonCode) {
      // Right-click goes straight to whoever needs you most.
      if (buttonCode === Qt.RightButton) root.focusSession(root.ordered[0])
      else if (buttonCode === Qt.LeftButton) root.toggle()
    }
  }

  KeyboardPanel {
    id: panel
    anchorItem: button
    owner: root
    bar: root.bar
    open: root.opened
    contentWidth: panel.fittedContentWidth(Style.space(360))
    contentHeight: panel.fittedContentHeight(panel.loadedContentHeight, Style.space(560))

    content: PanelKeyCatcher {
      id: keyCatcher
      property alias panelFlick: panelFlick
      property alias column: column
      implicitHeight: column.implicitHeight
      anchors.fill: parent

      onMoveRequested: function(dx, dy) { if (dy !== 0) root.moveCursor(dy) }
      onActivateRequested: root.activateCurrent()
      onCloseRequested: root.close()
      onTabRequested: function(direction) { root.switchPanel(direction) }
      onTextKey: function(t) {
        if (t >= "1" && t <= "9" && Number(t) <= root.ordered.length) root.focusSession(root.ordered[Number(t) - 1])
      }

      Flickable {
        id: panelFlick
        // Reaches into the panel's padding on both sides, with the content
        // shifted back, so a lit row isn't clipped where it overhangs its
        // text and the scroll bar sits just inside the frame.
        readonly property real overhang: root.rowBleed
        readonly property real reach: panel.padding - Style.space(4)
        anchors.fill: parent
        anchors.leftMargin: -overhang
        anchors.rightMargin: -reach
        contentWidth: width
        contentHeight: column.implicitHeight
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        flickableDirection: Flickable.VerticalFlick
        interactive: contentHeight > height
        ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

        Column {
          id: column
          x: LayoutMirroring.enabled ? panelFlick.reach : panelFlick.overhang
          width: panelFlick.width - panelFlick.overhang - panelFlick.reach
          spacing: Style.space(14)

          // ---------- Hero: who's running, and whether sleep is held ----------
          PanelHero {
            width: parent.width
            title: Commons.I18n.t("activeAgents.title")
            meta: root.statusSummary
            detail: root.inhibitingSleep ? Commons.I18n.t("activeAgents.awake") : ""
            foreground: root.foreground
            fontFamily: root.fontFamily

            iconComponent: Component {
              Text {
                textFormat: Text.PlainText
                text: root.stateGlyph
                color: root.blockedCount > 0 ? root.urgent
                  : (root.workingCount > 0 ? Commons.Color.accent
                  : (root.doneCount > 0 ? root.foreground : root.dim))
                font.family: root.fontFamily
                font.pixelSize: Style.font.display
              }
            }
          }

          // ---------- Needs you · Working · Idle ----------
          Repeater {
            model: root.groups

            Column {
              id: group
              required property var modelData
              width: column.width
              spacing: Style.space(8)

              PanelSeparator { foreground: root.foreground }

              PanelSectionHeader {
                text: group.modelData.title
                foreground: root.foreground
                fontFamily: root.fontFamily
                color: group.modelData.state === "blocked" ? root.urgent : Qt.darker(root.foreground, 1.4)
              }

              Column {
                width: parent.width

                Repeater {
                  model: group.modelData.sessions

                  SessionRow {
                    required property var modelData
                    width: parent.width
                    session: modelData
                    hasCursor: root.cursorActive && root.cursorId === String(modelData.id)
                    onClicked: root.focusSession(modelData)
                  }
                }
              }
            }
          }

          Text {
            visible: root.ordered.length === 0
            width: parent.width
            textFormat: Text.PlainText
            text: Commons.I18n.t("activeAgents.empty")
            color: root.dim
            font.family: root.fontFamily
            font.pixelSize: Style.font.body
          }

          // Why the machine stays up, said once, only while it's true.
          Text {
            visible: root.inhibitingSleep
            width: parent.width
            topPadding: Style.space(2)
            textFormat: Text.PlainText
            text: Commons.I18n.t("activeAgents.awakeNote")
            color: root.dim
            font.family: root.fontFamily
            font.pixelSize: Style.font.caption
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.WordWrap
          }
        }
      }
    }
  }

  // The agent's own mark, light or dark to suit the panel, else the glyph.
  component AgentMark: Item {
    id: mark
    property string agentId: ""
    property var candidates: root.iconCandidatesForAgent(agentId)
    property string candidatesKey: candidates.join("\n")
    property int candidateIndex: 0
    onCandidatesKeyChanged: candidateIndex = 0
    property real size: Style.font.heading

    width: size
    height: size

    Image {
      id: markImage
      anchors.fill: parent
      source: mark.candidateIndex < mark.candidates.length ? mark.candidates[mark.candidateIndex] : ""
      sourceSize.width: mark.size * 2
      sourceSize.height: mark.size * 2
      fillMode: Image.PreserveAspectFit
      // Advancing source from inside its own status change trips the
      // binding-loop detector; defer the step one tick.
      onStatusChanged: if (status === Image.Error && mark.candidateIndex < mark.candidates.length)
        Qt.callLater(function() { mark.candidateIndex++ })
    }

    Text {
      anchors.centerIn: parent
      visible: markImage.status !== Image.Ready
      textFormat: Text.PlainText
      text: root.fallbackAgentGlyph
      color: root.foreground
      font.family: root.fontFamily
      font.pixelSize: mark.size
    }
  }

  // One session: its mark, what it's on, who and where, and how long it has
  // been in this state. A waiting one says what it's waiting for.
  component SessionRow: Item {
    id: row
    signal clicked()
    property var session: null
    property bool hasCursor: false
    readonly property string stateName: session ? String(session.state || "idle") : "idle"
    readonly property string message: stateName === "blocked" && session ? String(session.message || "") : ""
    readonly property real inset: Style.space(7)

    implicitHeight: Math.max(mark.height, labels.implicitHeight) + inset * 2
    onHasCursorChanged: if (hasCursor) root.revealItem(row)

    CursorSurface {
      anchors.fill: parent
      anchors.leftMargin: -root.rowBleed
      anchors.rightMargin: -root.rowBleed
      hasCursor: row.hasCursor
      foreground: root.foreground
    }

    // Centered on the two lines beside it, also when a message follows them.
    AgentMark {
      id: mark
      anchors.left: parent.left
      y: row.inset + Math.max(0, (headlineRow.height + labels.spacing + bylineText.height - height) / 2)
      agentId: row.session ? String(row.session.agent || "") : ""
      size: Math.round(Style.font.heading * 1.25)
    }

    Column {
      id: labels
      anchors.left: mark.right
      anchors.leftMargin: Style.space(12)
      anchors.right: parent.right
      y: row.inset
      spacing: Style.space(2)

      Item {
        id: headlineRow
        width: parent.width
        implicitHeight: headlineText.implicitHeight

        Text {
          id: headlineText
          anchors.left: parent.left
          width: Math.max(0, parent.width - elapsedText.implicitWidth - Style.space(10))
          textFormat: Text.PlainText
          elide: Text.ElideRight
          text: root.headline(row.session)
          color: root.foreground
          font.family: root.fontFamily
          font.pixelSize: Style.font.body
          font.bold: true
        }

        Text {
          id: elapsedText
          anchors.right: parent.right
          anchors.baseline: headlineText.baseline
          textFormat: Text.PlainText
          text: root.elapsed(row.session)
          color: root.stateColor(row.stateName)
          font.family: root.fontFamily
          font.pixelSize: Style.font.bodySmall
        }
      }

      Text {
        id: bylineText
        width: parent.width
        visible: text !== ""
        textFormat: Text.PlainText
        elide: Text.ElideRight
        text: root.byline(row.session)
        color: root.dim
        font.family: root.fontFamily
        font.pixelSize: Style.font.bodySmall
      }

      Text {
        width: parent.width
        visible: row.message !== ""
        topPadding: Style.space(2)
        textFormat: Text.PlainText
        wrapMode: Text.WordWrap
        maximumLineCount: 2
        elide: Text.ElideRight
        text: row.message
        color: root.urgent
        font.family: root.fontFamily
        font.pixelSize: Style.font.bodySmall
      }
    }

    MouseArea {
      id: rowMouse
      anchors.fill: parent
      anchors.leftMargin: -root.rowBleed
      anchors.rightMargin: -root.rowBleed
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onPositionChanged: function(mouse) {
        if (row.session && pointerGate.moved(rowMouse, mouse)) root.pointAt(row.session.id)
      }
      onClicked: row.clicked()
    }

    PanelToolTip {
      visible: rowMouse.containsMouse && text !== ""
      text: row.session ? root.homeRelative(row.session.cwd) : ""
    }
  }
}
