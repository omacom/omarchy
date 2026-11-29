import QtQuick
import QtQuick.Controls
import Quickshell
import qs.Commons
import qs.Commons as Commons
import qs.Ui

Panel {
  id: root
  moduleName: "omarchy.active-agents"
  ipcTarget: "omarchy.active-agents"

  readonly property bool previewMode: moduleName === "preview"
  readonly property var agentActivityService: bar && bar.shell ? bar.shell.firstPartyServiceFor("omarchy.agent-activity") : null
  readonly property var sessions: agentActivityService && Array.isArray(agentActivityService.sessions) ? agentActivityService.sessions : []
  readonly property int workingCount: agentActivityService ? Math.max(0, Number(agentActivityService.workingCount) || 0) : 0
  readonly property int blockedCount: agentActivityService ? Math.max(0, Number(agentActivityService.blockedCount) || 0) : 0
  readonly property bool inhibitingSleep: agentActivityService ? agentActivityService.inhibitingSleep === true : false

  readonly property color foreground: bar ? bar.foreground : Commons.Color.foreground
  readonly property color urgent: bar ? bar.urgent : Commons.Color.urgent
  readonly property color dim: Qt.darker(foreground, 1.55)
  readonly property color surface: Commons.Color.popups.background
  readonly property string fontFamily: bar ? bar.fontFamily : Style.font.family
  readonly property string assetsDir: Quickshell.env("OMARCHY_PATH") + "/shell/plugins/agents/assets/"

  property int cursorIndex: 0
  property bool cursorActive: false

  visible: previewMode || sessions.length > 0 || opened
  implicitWidth: visible ? button.implicitWidth : 0
  implicitHeight: visible ? button.implicitHeight : 0

  function alpha(c, a) { return Qt.rgba(c.r, c.g, c.b, a) }

  function surfaceIsDark(bg) {
    if (!bg) return true
    return (0.2126 * bg.r + 0.7152 * bg.g + 0.0722 * bg.b) < 0.5
  }

  function iconCandidatesForAgent(agentId) {
    var id = String(agentId || "").toLowerCase()
    if (!id) return []
    var base = "file://" + assetsDir
    var dark = surfaceIsDark(root.surface)
    var out = []
    if (dark) out.push(base + id + "-light.svg")
    out.push(base + id + ".svg")
    if (!dark) out.push(base + id + "-light.svg")
    return out
  }

  readonly property string statusSummary: {
    var parts = []
    if (blockedCount > 0) parts.push(Commons.I18n.tn("activeAgents.waiting", blockedCount).arg(Commons.I18n.formatNumber(blockedCount)))
    if (workingCount > 0) parts.push(Commons.I18n.tn("activeAgents.working", workingCount).arg(Commons.I18n.formatNumber(workingCount)))
    if (inhibitingSleep) parts.push(Commons.I18n.t("activeAgents.keepingAwake"))
    if (parts.length > 0) return parts.join(" · ")
    if (sessions.length > 0) return Commons.I18n.tn("activeAgents.sessions", sessions.length).arg(Commons.I18n.formatNumber(sessions.length))
    return Commons.I18n.t("activeAgents.empty")
  }

  function clampCursor() {
    if (sessions.length === 0) {
      cursorIndex = 0
      cursorActive = false
    } else if (cursorIndex >= sessions.length) {
      cursorIndex = sessions.length - 1
    }
  }

  function moveCursor(delta) {
    if (sessions.length === 0) return
    if (!cursorActive) {
      cursorIndex = delta > 0 ? 0 : sessions.length - 1
      cursorActive = true
      return
    }
    cursorIndex = Math.max(0, Math.min(sessions.length - 1, cursorIndex + delta))
  }

  function focusSession(session) {
    if (!session || !session.id) return
    if (agentActivityService && typeof agentActivityService.focusSession === "function")
      agentActivityService.focusSession(session.id)
    else
      Util.execArgv(["omarchy-agent-state", "focus", String(session.id)])
    root.close()
  }

  function activateCurrent() {
    if (sessions.length === 0) return
    var idx = Math.max(0, Math.min(sessions.length - 1, cursorIndex))
    focusSession(sessions[idx])
  }

  onSessionsChanged: clampCursor()
  onOpenedChanged: {
    if (opened) {
      cursorIndex = 0
      cursorActive = false
    }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "󱚣"
    active: root.blockedCount > 0 || root.workingCount > 0
    useActiveColor: root.blockedCount > 0 || root.workingCount > 0
    activeColor: root.blockedCount > 0 ? root.urgent : Commons.Color.accent
    tooltipText: root.statusSummary
    onPressed: function(buttonCode) {
      if (buttonCode === Qt.LeftButton) root.toggle()
    }
  }

  KeyboardPanel {
    id: panel
    anchorItem: button
    owner: root
    bar: root.bar
    open: root.opened
    contentWidth: panel.fittedContentWidth(Style.space(340))
    contentHeight: panel.fittedContentHeight(panel.loadedContentHeight, Style.space(520))

    content: PanelKeyCatcher {
      id: keyCatcher
      implicitHeight: panelFlick.contentHeight + Style.space(28)

      Keys.onPressed: function(event) {
        if (event.key === Qt.Key_Up || event.key === Qt.Key_K) {
          root.moveCursor(-1)
          event.accepted = true
        } else if (event.key === Qt.Key_Down || event.key === Qt.Key_J) {
          root.moveCursor(1)
          event.accepted = true
        } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter || event.key === Qt.Key_Space) {
          root.activateCurrent()
          event.accepted = true
        } else if (event.key === Qt.Key_Escape) {
          root.close()
          event.accepted = true
        }
      }

      Flickable {
        id: panelFlick
        anchors.fill: parent
        anchors.margins: Style.space(14)
        contentWidth: width
        contentHeight: column.implicitHeight
        clip: true
        interactive: contentHeight > height
        boundsBehavior: Flickable.StopAtBounds

        ScrollBar.vertical: ScrollBar {
          policy: ScrollBar.AsNeeded
        }

        Column {
          id: column
          width: panelFlick.width
          spacing: Style.space(12)

          PanelHero {
            width: parent.width
            title: Commons.I18n.t("activeAgents.title")
            meta: root.statusSummary
            foreground: root.foreground
            fontFamily: root.fontFamily

            iconComponent: Component {
              Text {
                textFormat: Text.PlainText
                text: "󱚣"
                color: root.blockedCount > 0 ? root.urgent
                  : (root.workingCount > 0 ? Commons.Color.accent : root.foreground)
                font.family: root.fontFamily
                font.pixelSize: Style.font.display
              }
            }
          }

          Column {
            visible: root.sessions.length > 0
            width: parent.width
            spacing: Style.space(8)

            Repeater {
              model: root.sessions

              ActiveSessionRow {
                required property var modelData
                required property int index
                width: parent.width
                session: modelData
                hasCursor: root.cursorActive && root.cursorIndex === index
                onHovered: {
                  root.cursorIndex = index
                  root.cursorActive = false
                }
                onClicked: root.focusSession(modelData)
              }
            }
          }

          Text {
            visible: root.sessions.length === 0
            width: parent.width
            topPadding: Style.space(4)
            bottomPadding: Style.space(4)
            textFormat: Text.PlainText
            text: Commons.I18n.t("activeAgents.empty")
            color: root.dim
            font.family: root.fontFamily
            font.pixelSize: Style.font.body
          }
        }
      }
    }
  }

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
      onStatusChanged: if (status === Image.Error && mark.candidateIndex < mark.candidates.length)
        Qt.callLater(function() { mark.candidateIndex++ })
    }

    Text {
      anchors.centerIn: parent
      visible: markImage.status !== Image.Ready
      textFormat: Text.PlainText
      text: "󱚣"
      color: root.foreground
      font.family: root.fontFamily
      font.pixelSize: mark.size
    }
  }

  component ActiveSessionRow: Rectangle {
    id: activeRow
    signal clicked()
    signal hovered()
    property var session: null
    property bool hasCursor: false
    readonly property bool hot: hasCursor || rowMouse.containsMouse
    readonly property string stateName: session ? String(session.state || "idle") : "idle"
    readonly property color stateColor: stateName === "blocked" ? root.urgent
      : (stateName === "working" ? Commons.Color.accent : root.dim)
    readonly property string stateLabel: stateName === "blocked" ? Commons.I18n.t("activeAgents.stateWaiting")
      : (stateName === "working" ? Commons.I18n.t("activeAgents.stateWorking") : Commons.I18n.t("activeAgents.stateIdle"))

    implicitHeight: rowBody.implicitHeight + Style.space(16)
    radius: Style.cornerRadius
    color: hot ? root.alpha(Commons.Color.accent, 0.14) : root.alpha(root.foreground, 0.05)

    Row {
      id: rowBody
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(10)
      spacing: Style.space(10)

      AgentMark {
        anchors.verticalCenter: parent.verticalCenter
        agentId: activeRow.session ? String(activeRow.session.agent || "") : ""
        size: Style.font.heading
      }

      Column {
        anchors.verticalCenter: parent.verticalCenter
        width: Math.max(0, rowBody.width - Style.font.heading - statusBadge.implicitWidth - rowBody.spacing * 2)
        spacing: Style.space(2)

        Text {
          width: parent.width
          textFormat: Text.PlainText
          elide: Text.ElideRight
          text: activeRow.session ? String(activeRow.session.name || activeRow.session.agent || "") : ""
          color: activeRow.hot ? Commons.Color.accent : root.foreground
          font.family: root.fontFamily
          font.pixelSize: Style.font.body
          font.bold: true
        }

        Text {
          width: parent.width
          visible: text !== ""
          textFormat: Text.PlainText
          elide: Text.ElideRight
          text: activeRow.session ? String(activeRow.session.project || activeRow.session.cwd || "") : ""
          color: root.dim
          font.family: root.fontFamily
          font.pixelSize: Style.font.meta
        }
      }

      Row {
        id: statusBadge
        anchors.verticalCenter: parent.verticalCenter
        spacing: Style.space(6)

        Rectangle {
          anchors.verticalCenter: parent.verticalCenter
          width: Style.space(6)
          height: Style.space(6)
          radius: width / 2
          color: activeRow.stateColor
        }

        Text {
          anchors.verticalCenter: parent.verticalCenter
          textFormat: Text.PlainText
          text: activeRow.stateLabel
          color: activeRow.stateColor
          font.family: root.fontFamily
          font.pixelSize: Style.font.meta
          font.bold: activeRow.stateName !== "idle"
        }
      }
    }

    MouseArea {
      id: rowMouse
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onEntered: activeRow.hovered()
      onClicked: activeRow.clicked()
    }

    PanelToolTip {
      visible: rowMouse.containsMouse && text !== ""
      text: {
        if (!activeRow.session) return ""
        var parts = []
        if (activeRow.session.cwd) parts.push(String(activeRow.session.cwd))
        if (activeRow.session.message) parts.push(String(activeRow.session.message))
        return parts.join(" · ")
      }
    }
  }
}
