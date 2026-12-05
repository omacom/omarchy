import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Every agent's session history, searched as you type. Listed when the view
// opens and on Ctrl+R, never while it's closed.
Item {
  id: view

  property color foreground: Commons.Color.foreground
  property color surface: Commons.Color.popups.background
  property string fontFamily: Style.font.family
  readonly property color dim: Qt.darker(foreground, 1.5)
  readonly property string helper: Quickshell.env("OMARCHY_PATH") + "/bin/omarchy-agent-sessions"

  readonly property alias focusItem: search

  signal back()
  signal opened()

  property var sessions: []
  property var failedSources: []
  property bool loaded: false
  property int cursor: 0
  property string message: ""
  // The session Enter warned about: pressing it again opens it anyway.
  property string confirmKey: ""
  property double nowMs: Date.now()

  // Product names, which no language translates; Antigravity goes by the
  // name its limits page uses.
  readonly property var agentNames: ({ claude: "Claude", codex: "Codex", opencode: "OpenCode",
    agy: "Gemini", copilot: "Copilot", vibe: "Vibe" })
  // "" shows every agent.
  property string agentFilter: ""
  // The agents that have sessions here, which are the filters worth offering.
  readonly property var filters: [""].concat(Object.keys(agentNames).filter(function(agent) {
    return sessions.some(function(item) { return item.agent === agent })
  }))

  readonly property var matches: matching(sessions, search.text, agentFilter)
  onMatchesChanged: {
    cursor = 0
    list.positionViewAtBeginning()
  }

  function matching(all, text, agent) {
    var words = String(text).toLowerCase().split(/\s+/).filter(function(word) { return word !== "" })
    return all.filter(function(item) {
      if (agent !== "" && item.agent !== agent) return false
      var haystack = [item.agent, item.title, item.cwd, item.preview].join("\n").toLowerCase()
      return words.every(function(word) { return haystack.indexOf(word) !== -1 })
    })
  }

  function refresh() {
    if (!listProcess.running) listProcess.running = true
  }

  function move(step) {
    if (matches.length === 0) return
    cursor = Math.max(0, Math.min(matches.length - 1, cursor + step))
    message = ""
    confirmKey = ""
    list.positionViewAtIndex(cursor, ListView.Contain)
  }

  function showAgent(agent) {
    agentFilter = agent
    message = ""
    confirmKey = ""
    focusSearch()
  }

  function stepFilter(step) {
    var at = Math.max(0, filters.indexOf(agentFilter))
    showAgent(filters[(at + step + filters.length) % filters.length])
  }

  function activate(index) {
    var item = matches[index]
    if (!item || openProcess.running) return
    var key = item.agent + "/" + item.id
    var command = [helper, "open", item.agent, item.id]
    if (confirmKey === key) command.push("--force")
    openProcess.key = key
    openProcess.command = command
    message = ""
    openProcess.running = true
  }

  function report(result, key) {
    confirmKey = result === "maybe" ? key : ""
    if (result === "focused" || result === "launched" || result === "app") view.opened()
    else if (result === "unlocated") message = Commons.I18n.t("agents.sessionUnlocated")
    else if (result === "maybe") message = Commons.I18n.t("agents.sessionMaybe")
    else if (result === "nodir") message = Commons.I18n.t("agents.sessionNoDirectory")
    else if (result === "missing") message = Commons.I18n.t("agents.sessionMissing")
    else message = Commons.I18n.t("agents.sessionFailed")
  }

  // A number written the way the language writes it.
  function number(value) { return Commons.I18n.formatNumber(value, 0) }

  function age(updated) {
    var minutes = Math.floor((nowMs - updated) / 60000)
    if (!updated) return ""
    if (minutes < 1) return Commons.I18n.t("agents.durationNow")
    if (minutes < 60) return Commons.I18n.t("agents.durationMinutes").arg(number(minutes))
    var hours = Math.floor(minutes / 60)
    if (hours < 24) return Commons.I18n.t("agents.durationHoursMinutes").arg(number(hours)).arg(number(minutes % 60))
    return Commons.I18n.t("agents.durationDaysHours").arg(number(Math.floor(hours / 24))).arg(number(hours % 24))
  }

  function handleKey(event) {
    if (event.key === Qt.Key_Up) move(-1)
    else if (event.key === Qt.Key_Down) move(1)
    else if (event.key === Qt.Key_PageUp) move(-8)
    else if (event.key === Qt.Key_PageDown) move(8)
    else if (Util.readingKey(event) === Qt.Key_Left) stepFilter(-1)
    else if (Util.readingKey(event) === Qt.Key_Right) stepFilter(1)
    else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) activate(cursor)
    else if (event.key === Qt.Key_Escape) {
      if (search.text !== "") search.text = ""
      else view.back()
    } else if (event.key === Qt.Key_R && (event.modifiers & Qt.ControlModifier)) refresh()
    else return
    event.accepted = true
  }

  function focusSearch() { search.forceActiveFocus() }

  Component.onCompleted: {
    refresh()
    Qt.callLater(focusSearch)
  }

  Process {
    id: listProcess
    command: [view.helper, "list"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        try {
          var result = JSON.parse(text)
          view.nowMs = Date.now()
          view.failedSources = result.errors
          view.sessions = result.sessions
          view.message = ""
        } catch (error) {
          view.message = Commons.I18n.t("agents.sessionsUnavailable")
        }
        view.loaded = true
      }
    }
  }

  Process {
    id: openProcess
    property string key: ""
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: view.report(text.trim(), openProcess.key)
    }
  }

  Item { id: keys; Keys.onPressed: function(event) { view.handleKey(event) } }

  Row {
    id: header
    width: parent.width
    spacing: Style.space(10)

    HeroButton {
      id: backButton
      fontFamily: view.fontFamily
      // Back points against the reading direction.
      glyph: Commons.I18n.rightToLeft ? "󰁔" : "󰁍"
      tooltip: Commons.I18n.t("agents.backToLimits")
      onClicked: view.back()
    }

    CursorSurface {
      width: header.width - backButton.width - header.spacing
      height: backButton.height
      bordered: true
      foreground: view.foreground

      FilterInput {
        id: search
        anchors.fill: parent
        anchors.leftMargin: Style.space(10)
        anchors.rightMargin: Style.space(10)
        verticalAlignment: TextInput.AlignVCenter
        keyHandler: keys
        color: view.foreground
        font.family: view.fontFamily
        font.pixelSize: Style.font.body
      }

      Text {
        anchors.fill: search
        verticalAlignment: Text.AlignVCenter
        visible: search.text === "" && search.preeditText === ""
        textFormat: Text.PlainText
        text: Commons.I18n.t("agents.searchSessions")
        color: view.dim
        elide: Text.ElideRight
        font: search.font
      }
    }
  }

  Flow {
    id: chips
    anchors.top: header.bottom
    anchors.topMargin: visible ? Style.space(10) : 0
    width: parent.width
    height: visible ? implicitHeight : 0
    visible: view.filters.length > 2
    spacing: Style.space(6)

    Repeater {
      model: view.filters

      Button {
        required property string modelData
        text: modelData === "" ? Commons.I18n.t("agents.sessionsAll") : view.agentNames[modelData]
        selected: view.agentFilter === modelData
        bordered: true
        foreground: view.foreground
        fontFamily: view.fontFamily
        fontSize: Style.font.bodySmall
        onClicked: view.showAgent(modelData)
      }
    }
  }

  ListView {
    id: list
    anchors.top: chips.bottom
    anchors.bottom: status.top
    anchors.topMargin: Style.space(12)
    anchors.bottomMargin: status.visible ? Style.space(8) : 0
    width: parent.width
    clip: true
    spacing: Style.space(4)
    model: view.matches
    reuseItems: true
    boundsBehavior: Flickable.StopAtBounds
    ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

    delegate: CursorSurface {
      id: row
      required property var modelData
      required property int index

      width: list.width
      height: lines.implicitHeight + Style.space(14)
      foreground: view.foreground
      hasCursor: index === view.cursor

      Image {
        id: mark
        anchors.left: parent.left
        anchors.leftMargin: Style.space(10)
        anchors.verticalCenter: parent.verticalCenter
        width: Style.font.heading
        height: width
        sourceSize.width: width * 2
        sourceSize.height: height * 2
        fillMode: Image.PreserveAspectFit
        // Claude's mark is one colour for every theme; the others have a light one.
        source: Qt.resolvedUrl("assets/" + row.modelData.agent
          + (Util.luminance(view.surface) >= 0.5 && row.modelData.agent !== "claude" && row.modelData.agent !== "vibe" ? "-light" : "") + ".svg")
      }

      Column {
        id: lines
        anchors.left: mark.right
        anchors.right: parent.right
        anchors.leftMargin: Style.space(10)
        anchors.rightMargin: Style.space(14)
        anchors.verticalCenter: parent.verticalCenter
        spacing: Style.space(2)

        Text {
          width: parent.width
          textFormat: Text.PlainText
          text: row.modelData.title || Commons.I18n.t("agents.sessionUntitled")
          color: view.foreground
          elide: Text.ElideRight
          font.family: view.fontFamily
          font.pixelSize: Style.font.body
        }

        Text {
          width: parent.width
          textFormat: Text.PlainText
          text: [row.modelData.state === "running" ? "● " + Commons.I18n.t("agents.sessionRunning") : "",
                 row.modelData.origin === "desktop" ? Commons.I18n.t("agents.sessionDesktop") : "",
                 String(row.modelData.cwd).split("/").pop(),
                 view.age(row.modelData.updated)].filter(function(part) { return part !== "" }).join(" · ")
          color: row.modelData.state === "running" ? Commons.Color.accent : view.dim
          elide: Text.ElideRight
          font.family: view.fontFamily
          font.pixelSize: Style.font.bodySmall
        }
      }

      MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        // Moving the mouse takes the cursor; rows scrolling under it don't.
        onPositionChanged: if (view.cursor !== row.index) {
          view.cursor = row.index
          view.message = ""
          view.confirmKey = ""
        }
        onClicked: {
          view.cursor = row.index
          view.activate(row.index)
        }
      }
    }
  }

  Text {
    anchors.centerIn: list
    width: list.width
    visible: view.matches.length === 0
    textFormat: Text.PlainText
    text: !view.loaded ? Commons.I18n.t("common.loading")
      : view.sessions.length === 0 ? Commons.I18n.t("agents.sessionsEmpty")
      : Commons.I18n.t("common.noMatches")
    color: view.dim
    horizontalAlignment: Text.AlignHCenter
    font.family: view.fontFamily
    font.pixelSize: Style.font.body
  }

  Text {
    id: status
    anchors.bottom: parent.bottom
    width: parent.width
    visible: text !== ""
    height: visible ? implicitHeight : 0
    textFormat: Text.PlainText
    text: view.message !== "" ? view.message
      : view.failedSources.length > 0 ? Commons.I18n.t("agents.sessionsUnread").arg(view.failedSources.join(", "))
      : ""
    color: view.message !== "" ? Commons.Color.accent : view.dim
    wrapMode: Text.WordWrap
    font.family: view.fontFamily
    font.pixelSize: Style.font.bodySmall
  }
}
