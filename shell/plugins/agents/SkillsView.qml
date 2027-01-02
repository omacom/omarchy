import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Skills learned from past sessions: what is proposed, with its diff and
// evidence, and what is installed. Nothing applies without Approve.
Item {
  id: view

  property color foreground: Commons.Color.foreground
  property string fontFamily: Style.font.family
  readonly property color dim: Qt.darker(foreground, 1.5)
  readonly property string helper: Quickshell.env("OMARCHY_PATH") + "/bin/omarchy-agent-skills"
  readonly property string dataDir: (Quickshell.env("XDG_DATA_HOME") || (Quickshell.env("HOME") + "/.local/share")) + "/omarchy/agent-skills"

  readonly property Item focusItem: view

  signal back()

  property var library: null
  // The proposal being reviewed, "" for the list.
  property string openId: ""
  readonly property var proposal: library ? (library.proposals.filter(function(p) { return p.id === openId })[0] || null) : null
  // "learn", "score", or "folders".
  property string tab: "learn"
  // The scan's own account of where it is, read from its file as it changes.
  property var progress: ({})
  // Between the click on Learn and the scan's first word.
  property double startedAt: 0
  readonly property bool starting: startedAt > 0
  readonly property bool learning: starting || progress.state === "running"
  property bool checkPending: false
  readonly property bool checking: checkPending || (!!view.library && !!view.library.checking)
  readonly property var agentNames: ({ claude: "Claude", codex: "Codex", opencode: "OpenCode", agy: "Gemini",
    copilot: "Copilot", vibe: "Vibe" })
  property string agentFilter: ""
  readonly property var waitingSessions: library ? matchingSessions(library.waiting) : []
  readonly property var recentSessions: library ? matchingSessions(library.recent) : []
  property string message: ""
  // The keyboard's row and the action on it. In a review nothing is chosen
  // until Left or Right picks, so a stray Return can't approve.
  property int cursor: 0
  property int choice: -1

  readonly property var rows: buildRows()

  function matchingSessions(sessions) {
    if (agentFilter === "") return sessions
    return sessions.filter(function(session) { return session.agent === agentFilter })
  }

  function showAgent(agent) {
    agentFilter = agent
    cursor = 0
    choice = -1
    page.contentY = 0
  }

  function buildRows() {
    if (!library) return []
    if (openId !== "" || tab === "score") return []
    var list = []
    // Folders can be left out before allowing anything, and changed any time after.
    if (tab === "folders" || !library.consent) {
      if (!library.consent && tab === "learn") list.push({ kind: "allow" })
      for (var f = 0; f < library.projects.length; f++) list.push({ kind: "project", folder: library.projects[f] })
      return list
    }
    list.push({ kind: "learn" })
    for (var w = 0; w < waitingSessions.length; w++) list.push({ kind: "waiting", session: waitingSessions[w], heading: w === 0 ? "agents.skillsWaiting" : "" })
    for (var r = 0; r < recentSessions.length; r++) list.push({ kind: "recent", session: recentSessions[r], heading: r === 0 ? "agents.skillsRecent" : "" })
    for (var p = 0; p < library.proposals.length; p++) list.push({ kind: "proposal", item: library.proposals[p], heading: p === 0 ? "agents.skillsPending" : "" })
    for (var s = 0; s < library.skills.length; s++) list.push({ kind: "skill", item: library.skills[s], heading: s === 0 ? "agents.skillsInstalled" : "" })
    for (var l = 0; l < library.lessons.length; l++) list.push({ kind: "lesson", lesson: library.lessons[l], heading: l === 0 ? "agents.skillsLessons" : "" })
    return list
  }

  function actionsFor(row) {
    if (!row || row.kind !== "skill") return []
    var actions = []
    if (!row.item.disabled) actions.push("disable")
    if (row.item.versions > 0 && !row.item.edited) actions.push("rollback")
    return actions
  }

  function refresh() {
    if (listProcess.running) listProcess.again = true
    else listProcess.running = true
  }

  function run(args) {
    if (actionProcess.running) return
    message = ""
    actionProcess.command = [helper].concat(args)
    actionProcess.running = true
  }

  function activate(index, action) {
    var row = rows[index]
    if (!row) return
    if (row.kind === "allow") run(["consent"])
    else if (row.kind === "project") run(["exclude", row.folder].concat(library.excluded.indexOf(row.folder) === -1 ? [] : ["--remove"]))
    else if (row.kind === "learn") learn()
    else if (row.kind === "waiting" || row.kind === "recent") learnOne(row.session.key)
    else if (row.kind === "proposal") open(row.item.id)
    else if (row.kind === "lesson") run(["pin", row.lesson.id])
    else if (row.kind === "skill" && action) run([action, row.item.name])
  }

  function learn() {
    if (learning || !library || waitingSessions.length === 0 && !(agentFilter === "" && library.regroup)) return
    startScan(agentFilter === "" ? ["scan"] : ["scan", "--agent", agentFilter])
  }

  // One session, chosen by hand, whether or not anything in it proves itself.
  function learnOne(key) {
    if (learning || !library) return
    startScan(["scan", "--session", key])
    page.contentY = 0
  }

  function startScan(args) {
    message = ""
    startedAt = Date.now()
    Quickshell.execDetached([helper].concat(args))
    startWatch.restart()
  }

  function kindLabel(kind) {
    if (kind === "command") return Commons.I18n.t("agents.lessonCommand")
    if (kind === "pitfall") return Commons.I18n.t("agents.lessonPitfall")
    if (kind === "preference") return Commons.I18n.t("agents.lessonPreference")
    return kind === "convention" ? Commons.I18n.t("agents.lessonConvention") : ""
  }

  function readStatus(text) {
    var next
    try { next = JSON.parse(text) } catch (error) { return }
    // The file still holds the last run's end until this one writes.
    if (starting && next.time * 1000 < startedAt) return
    if (next.state === "idle" && starting) return
    var ended = progress.state === "running" && next.state !== "running" || starting && next.state !== "running"
    progress = next
    if (next.state !== "idle") startedAt = 0
    if (ended) refresh()
  }

  function showTab(name) {
    tab = name
    cursor = 0
    choice = -1
    page.contentY = 0
  }

  function signalNames(signals) {
    return signals.map(function(name) {
      return name === "fixed" ? Commons.I18n.t("agents.signalFixed")
        : name === "corrected" ? Commons.I18n.t("agents.signalCorrected")
        : name === "instructed" ? Commons.I18n.t("agents.signalInstructed")
        : Commons.I18n.t("agents.signalCommitted")
    }).join(", ")
  }

  function kindName(kind) {
    var names = { all: Commons.I18n.t("agents.kindAll"), frontend: Commons.I18n.t("agents.kindFrontend"),
      ui: Commons.I18n.t("agents.kindUi"), backend: Commons.I18n.t("agents.kindBackend"),
      testing: Commons.I18n.t("agents.kindTesting"), tooling: Commons.I18n.t("agents.kindTooling"), git: "Git" }
    return names[kind] || kind
  }

  // A number written the way the language writes it.
  function number(value) { return Commons.I18n.formatNumber(value || 0, 0) }

  function progressTitle() {
    if (starting || progress.phase === "checking" && learning) return Commons.I18n.t("agents.skillsChecking")
    if (progress.state === "running" && progress.phase === "grouping") return Commons.I18n.t("agents.skillsGrouping")
    if (progress.state === "running") return Commons.I18n.t("agents.skillsReading").arg(number(progress.done + 1)).arg(number(progress.total))
    if (progress.state === "done") return Commons.I18n.t("agents.skillsDone").arg(number(progress.found)).arg(number(progress.done)).arg(number(progress.proposals))
    if (progress.state === "error") {
      var error = agentFilter === "" || progress.agent === agentFilter ? progress.message
        : progress.errors ? progress.errors[agentFilter] : ""
      return error ? Commons.I18n.t("agents.skillsError").arg(error) : ""
    }
    if (progress.state === "stopped") return Commons.I18n.t("agents.skillsStopped")
    return ""
  }

  // How far through a run is: its sessions, then a last step to group them.
  function progressShare() {
    if (progress.state === "done") return 1
    if (starting || !progress.total) return 0.04
    return Math.max(0.04, (progress.phase === "grouping" ? progress.total : progress.done) / (progress.total + 1))
  }

  function open(id) {
    openId = id
    choice = -1
    page.contentY = 0
  }

  function close() {
    openId = ""
    choice = -1
    page.contentY = 0
  }

  function decide(approve) {
    if (!proposal) return
    run(approve ? ["approve", proposal.name, proposal.sha] : ["reject", proposal.name])
  }

  function handleKey(event) {
    if (event.key === Qt.Key_Escape) openId !== "" ? close() : view.back()
    else if (openId === "" && tab === "score") {
      if (Util.readingKey(event) === Qt.Key_Left) showTab("learn")
      else if (Util.readingKey(event) === Qt.Key_Right) showTab("folders")
      else if (event.key === Qt.Key_Up) scroll(-1)
      else if (event.key === Qt.Key_Down) scroll(1)
      else return
    } else if (openId !== "") {
      if (Util.readingKey(event) === Qt.Key_Left) choice = 0
      else if (Util.readingKey(event) === Qt.Key_Right) choice = 1
      else if (event.key === Qt.Key_Up) scroll(-1)
      else if (event.key === Qt.Key_Down) scroll(1)
      else if ((event.key === Qt.Key_Return || event.key === Qt.Key_Enter) && choice >= 0) decide(choice === 0)
      else return
    } else {
      var actions = actionsFor(rows[cursor])
      if (event.key === Qt.Key_Up) move(-1)
      else if (event.key === Qt.Key_Down) move(1)
      else if (Util.readingKey(event) === Qt.Key_Left && actions.length > 0) choice = 0
      else if (Util.readingKey(event) === Qt.Key_Right && actions.length > 0) choice = actions.length - 1
      else if (Util.readingKey(event) === Qt.Key_Right) showTab(tab === "learn" ? "score" : "folders")
      else if (Util.readingKey(event) === Qt.Key_Left && tab === "folders") showTab("score")
      else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) activate(cursor, actions[choice])
      else return
    }
    event.accepted = true
  }

  function move(step) {
    cursor = Math.max(0, Math.min(rows.length - 1, cursor + step))
    choice = -1
    var item = repeater.itemAt(cursor)
    if (!item) return
    if (item.y < page.contentY) page.contentY = item.y
    else if (item.y + item.height > page.contentY + page.height) page.contentY = item.y + item.height - page.height
  }

  function scroll(step) {
    page.contentY = Math.max(0, Math.min(page.contentHeight - page.height, page.contentY + step * Style.space(56)))
  }

  Keys.onPressed: function(event) { handleKey(event) }
  Component.onCompleted: {
    checkPending = true
    refresh()
    // Local only: finds what changed since last time, and fills the scorecard.
    // Detached so closing the panel doesn't abort a cold check mid-way.
    Quickshell.execDetached([helper, "check", "--if-idle"])
    checkGrace.restart()
    Qt.callLater(function() { view.forceActiveFocus() })
  }

  Process {
    id: listProcess
    property bool again: false
    command: [view.helper, "list"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        try {
          view.library = JSON.parse(text)
          if (view.library.checked || view.library.checking) {
            view.checkPending = false
            checkGrace.stop()
          }
          // The file can't say its writer died; the command can.
          if (view.library.status.state === "stopped") view.progress = view.library.status
          if (view.openId !== "" && !view.proposal) view.close()
          view.cursor = Math.max(0, Math.min(view.cursor, view.rows.length - 1))
        } catch (error) {
          view.checkPending = false
          checkGrace.stop()
          view.message = Commons.I18n.t("agents.skillsActionFailed")
        }
        if (listProcess.again) {
          listProcess.again = false
          Qt.callLater(view.refresh)
        }
      }
    }
  }

  Process {
    id: actionProcess
    onExited: function(exitCode) {
      view.message = exitCode === 0 ? "" : Commons.I18n.t("agents.skillsActionFailed")
      view.refresh()
    }
  }

  Timer {
    id: checkGrace
    interval: 4000
    onTriggered: view.checkPending = false
  }

  FileView {
    id: checkedFile
    path: view.library ? view.dataDir + "/checked.json" : ""
    watchChanges: true
    printErrors: false
    onFileChanged: view.refresh()
  }

  Timer {
    interval: 1500
    repeat: true
    running: view.checking
    onTriggered: view.refresh()
  }

  // The scan runs on its own and says how far it is in this file.
  FileView {
    id: statusFile
    path: view.library ? view.dataDir + "/status.json" : ""
    watchChanges: true
    printErrors: false
    onLoaded: view.readStatus(text())
    onFileChanged: reload()
  }

  // The file is replaced on every step, which a watch can lose; while a run is
  // on screen it is read again, without starting anything.
  Timer {
    interval: 1500
    repeat: true
    running: view.learning
    onTriggered: statusFile.reload()
  }

  // A scan that never says a word did not start.
  Timer {
    id: startWatch
    interval: 90000
    onTriggered: if (view.starting) {
      view.startedAt = 0
      view.message = Commons.I18n.t("agents.skillsActionFailed")
    }
  }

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
      onClicked: view.openId !== "" ? view.close() : view.back()
    }

    Text {
      width: header.width - backButton.width - header.spacing
      anchors.verticalCenter: backButton.verticalCenter
      textFormat: Text.PlainText
      text: view.proposal ? view.proposal.name : Commons.I18n.t("agents.skills")
      color: view.foreground
      elide: Text.ElideRight
      font.family: view.fontFamily
      font.pixelSize: Style.font.heading
    }
  }

  Row {
    id: tabs
    anchors.top: header.bottom
    anchors.topMargin: visible ? Style.space(10) : 0
    height: visible ? implicitHeight : 0
    visible: view.openId === ""
    spacing: Style.space(6)

    Repeater {
      model: ["learn", "score", "folders"]

      Button {
        required property string modelData
        bordered: true
        selected: view.tab === modelData
        foreground: view.foreground
        fontFamily: view.fontFamily
        fontSize: Style.font.bodySmall
        text: modelData === "learn" ? Commons.I18n.t("agents.tabLearn")
          : modelData === "score" ? Commons.I18n.t("agents.tabScore") : Commons.I18n.t("agents.tabFolders")
        onClicked: view.showTab(modelData)
      }
    }
  }

  Flow {
    id: providerFilters
    anchors.top: tabs.bottom
    anchors.topMargin: visible ? Style.space(10) : 0
    width: parent.width
    height: visible ? implicitHeight : 0
    visible: view.openId === "" && view.tab === "learn" && !!view.library && view.library.consent
    spacing: Style.space(6)

    Repeater {
      model: [""].concat(Object.keys(view.agentNames))

      Button {
        required property string modelData
        text: modelData === "" ? Commons.I18n.t("agents.sessionsAll") : view.agentNames[modelData]
        selected: view.agentFilter === modelData
        bordered: true
        focusable: true
        foreground: view.foreground
        fontFamily: view.fontFamily
        fontSize: Style.font.bodySmall
        onClicked: view.showAgent(modelData)
      }
    }
  }

  Flickable {
    id: page
    anchors.top: providerFilters.bottom
    anchors.topMargin: Style.space(12)
    anchors.bottom: footer.top
    anchors.bottomMargin: Style.space(8)
    width: parent.width
    contentHeight: body.implicitHeight
    clip: true
    boundsBehavior: Flickable.StopAtBounds
    ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

    Column {
      id: body
      width: page.width - Style.space(8)
      spacing: Style.space(6)

      Text {
        width: parent.width
        visible: !!view.library && (view.tab === "folders" || !view.library.consent && view.tab === "learn")
        textFormat: Text.PlainText
        text: view.tab === "folders" ? Commons.I18n.t("agents.skillsProjects")
          : Commons.I18n.t("agents.skillsConsent") + "\n\n" + Commons.I18n.t("agents.skillsProjects")
        color: view.foreground
        wrapMode: Text.WordWrap
        font.family: view.fontFamily
        font.pixelSize: Style.font.bodySmall
      }

      Text {
        width: parent.width
        visible: view.tab === "learn" && view.openId === "" && (!view.library && listProcess.running || view.checking)
        textFormat: Text.PlainText
        text: Commons.I18n.t("agents.skillsChecking")
        color: view.dim
        font.family: view.fontFamily
        font.pixelSize: Style.font.body
      }

      // ---------- A run: where it is, and what it has learned ----------
      Column {
        width: parent.width
        visible: view.tab === "learn" && view.openId === "" && !!view.library && view.library.consent && view.progressTitle() !== ""
        spacing: Style.space(6)

        Text {
          width: parent.width
          textFormat: Text.PlainText
          text: view.progressTitle()
          color: view.progress.state === "error" || view.progress.state === "stopped" ? Commons.Color.urgent : view.foreground
          wrapMode: Text.WordWrap
          font.family: view.fontFamily
          font.pixelSize: Style.font.body
        }

        Rectangle {
          width: parent.width
          height: Style.space(4)
          radius: height / 2
          visible: view.learning || view.progress.state === "done"
          color: Util.alpha(view.foreground, 0.14)

          Rectangle {
            // Fills from the side reading starts at.
            x: Commons.I18n.rightToLeft ? parent.width - width : 0
            width: parent.width * view.progressShare()
            height: parent.height
            radius: height / 2
            color: Commons.Color.accent
            Behavior on width { NumberAnimation { duration: Style.duration(220); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }
          }
        }

        Text {
          width: parent.width
          visible: view.progress.state === "running" && !!view.progress.title
          textFormat: Text.PlainText
          text: [view.progress.title, view.progress.project, view.agentNames[view.progress.agent]].filter(function(part) { return !!part }).join(" · ")
          color: view.dim
          elide: Text.ElideRight
          font.family: view.fontFamily
          font.pixelSize: Style.font.bodySmall
        }

        Repeater {
          model: view.progress.recent || []

          Text {
            required property string modelData
            width: parent ? parent.width : 0
            textFormat: Text.PlainText
            text: "✓ " + modelData
            color: view.dim
            wrapMode: Text.WordWrap
            font.family: view.fontFamily
            font.pixelSize: Style.font.bodySmall
          }
        }
      }

      Repeater {
        id: repeater
        model: view.rows

        Column {
          id: entry
          required property var modelData
          required property int index
          readonly property bool current: index === view.cursor
          width: body.width
          spacing: Style.space(6)

          PanelSectionHeader {
            visible: !!entry.modelData.heading
            topPadding: Style.space(8)
            text: entry.modelData.heading === "agents.skillsPending" ? Commons.I18n.t("agents.skillsPending")
              : entry.modelData.heading === "agents.skillsWaiting" ? Commons.I18n.t("agents.skillsWaiting").arg(view.number(view.waitingSessions.length))
              : entry.modelData.heading === "agents.skillsInstalled" ? Commons.I18n.t("agents.skillsInstalled")
              : entry.modelData.heading === "agents.skillsRecent" ? Commons.I18n.t("agents.skillsRecent")
              : entry.modelData.heading ? Commons.I18n.t("agents.skillsLessons") : ""
            foreground: view.foreground
            fontFamily: view.fontFamily
          }

          Button {
            visible: entry.modelData.kind === "allow" || entry.modelData.kind === "learn"
            bordered: true
            hasCursor: entry.current
            foreground: view.foreground
            fontFamily: view.fontFamily
            text: entry.modelData.kind === "allow" ? Commons.I18n.t("agents.skillsAllow")
              : view.learning ? Commons.I18n.t("agents.skillsLearning")
              : view.waitingSessions.length > 0 ? Commons.I18n.t("agents.skillsLearn").arg(view.number(view.waitingSessions.length))
              : view.agentFilter === "" && view.library && view.library.regroup ? Commons.I18n.t("agents.skillsRegroup")
              : Commons.I18n.t("agents.skillsNothingNew")
            onClicked: view.activate(entry.index)
          }

          CursorSurface {
            visible: entry.modelData.kind !== "allow" && entry.modelData.kind !== "learn"
            width: entry.width
            height: lines.implicitHeight + Style.space(14)
            foreground: view.foreground
            hasCursor: entry.current

            MouseArea {
              anchors.fill: parent
              hoverEnabled: true
              cursorShape: Qt.PointingHandCursor
              onPositionChanged: if (view.cursor !== entry.index) {
                view.cursor = entry.index
                view.choice = -1
              }
              onClicked: view.activate(entry.index)
            }

            Column {
              id: lines
              x: Style.space(10)
              width: parent.width - Style.space(20)
              anchors.verticalCenter: parent.verticalCenter
              spacing: Style.space(4)

              Text {
                width: parent.width
                textFormat: Text.PlainText
                text: entry.modelData.kind === "project" ? entry.modelData.folder
                  : entry.modelData.session ? entry.modelData.session.title || Commons.I18n.t("agents.sessionUntitled")
                  : entry.modelData.lesson ? entry.modelData.lesson.lesson
                  : entry.modelData.item ? entry.modelData.item.name : ""
                color: view.foreground
                // A lesson is read in full before it's chosen.
                elide: entry.modelData.lesson ? Text.ElideNone : Text.ElideMiddle
                wrapMode: entry.modelData.lesson ? Text.WordWrap : Text.NoWrap
                font.family: view.fontFamily
                font.pixelSize: Style.font.body
              }

              Text {
                width: parent.width
                visible: text !== ""
                textFormat: Text.PlainText
                text: {
                  var row = entry.modelData
                  if (row.kind === "project")
                    return view.library.excluded.indexOf(row.folder) !== -1 ? Commons.I18n.t("agents.skillsExcluded") : ""
                  if (row.session)
                    return [row.session.project, view.agentNames[row.session.agent] || row.session.agent,
                            view.signalNames(row.session.signals) || Commons.I18n.t("agents.skillsClickLearn")].join(" · ")
                  if (row.lesson)
                    return [view.kindLabel(row.lesson.kind), view.kindName(row.lesson.category), row.lesson.project, row.lesson.agent,
                            Commons.I18n.t("agents.skillPin")].filter(function(part) { return !!part }).join(" · ")
                  if (!row.item) return ""
                  if (row.kind === "proposal")
                    return [row.item.new ? Commons.I18n.t("agents.skillNew") : Commons.I18n.t("agents.skillUpdate"),
                            Commons.I18n.t("agents.skillRules").arg(view.number(row.item.rules.length))].join(" · ")
                  return [Commons.I18n.t("agents.skillRules").arg(view.number(row.item.rules)),
                          row.item.disabled ? Commons.I18n.t("agents.skillDisabled") : "",
                          row.item.edited ? Commons.I18n.t("agents.skillEdited") : ""].filter(function(part) { return part !== "" }).join(" · ")
                }
                color: view.dim
                elide: Text.ElideRight
                font.family: view.fontFamily
                font.pixelSize: Style.font.bodySmall
              }

              Text {
                width: parent.width
                visible: !!entry.modelData.lesson && !!entry.modelData.lesson.why
                textFormat: Text.PlainText
                text: visible ? entry.modelData.lesson.why : ""
                color: view.dim
                wrapMode: Text.WordWrap
                font.family: view.fontFamily
                font.pixelSize: Style.font.bodySmall
                font.italic: true
              }

              Row {
                visible: entry.modelData.kind === "skill"
                spacing: Style.space(6)

                Repeater {
                  model: view.actionsFor(entry.modelData)

                  Button {
                    required property string modelData
                    required property int index
                    bordered: true
                    hasCursor: entry.current && view.choice === index
                    foreground: view.foreground
                    fontFamily: view.fontFamily
                    fontSize: Style.font.bodySmall
                    text: modelData === "disable" ? Commons.I18n.t("agents.skillDisable") : Commons.I18n.t("agents.skillRollback")
                    onClicked: view.activate(entry.index, modelData)
                  }
                }
              }
            }
          }
        }
      }

      // ---------- Scorecard ----------
      Text {
        width: parent.width
        visible: view.tab === "score" && view.openId === ""
        textFormat: Text.PlainText
        text: !view.library ? (listProcess.running ? Commons.I18n.t("agents.skillsChecking") : "")
          : view.checking && view.library.checkTotal > 0 ? Commons.I18n.t("agents.skillsChecking") + " (" + view.number(view.library.checkDone) + "/" + view.number(view.library.checkTotal) + ")"
          : view.checking ? Commons.I18n.t("agents.skillsChecking")
          : view.library.scores.length === 0 ? Commons.I18n.t("agents.scoreEmpty")
          : Commons.I18n.t("agents.scoreNote")
        color: view.dim
        wrapMode: Text.WordWrap
        font.family: view.fontFamily
        font.pixelSize: Style.font.bodySmall
      }

      Repeater {
        model: view.tab === "score" && view.openId === "" && view.library ? view.library.scores : []

        Column {
          id: score
          required property var modelData
          required property int index
          width: body.width
          spacing: Style.space(4)

          PanelSectionHeader {
            visible: score.index === 0 || view.library.scores[score.index - 1].category !== score.modelData.category
            topPadding: Style.space(10)
            text: view.kindName(score.modelData.category).toUpperCase()
            foreground: view.foreground
            fontFamily: view.fontFamily
          }

          Row {
            width: parent.width

            Text {
              width: Style.space(70)
              textFormat: Text.PlainText
              text: view.agentNames[score.modelData.agent] || score.modelData.agent
              color: view.foreground
              font.family: view.fontFamily
              font.pixelSize: Style.font.body
            }

            Text {
              width: parent.width - Style.space(70)
              textFormat: Text.PlainText
              text: score.modelData.enough
                ? Commons.I18n.t("agents.scoreRate").arg(view.number(score.modelData.rate)).arg(view.number(score.modelData.passed)).arg(view.number(score.modelData.total)).arg(view.number(score.modelData.range[0])).arg(view.number(score.modelData.range[1]))
                : Commons.I18n.t("agents.scoreFew").arg(view.number(score.modelData.passed)).arg(view.number(score.modelData.total))
              color: score.modelData.enough ? view.foreground : view.dim
              wrapMode: Text.WordWrap
              font.family: view.fontFamily
              font.pixelSize: Style.font.bodySmall
            }
          }

          // The rate, over the span it could really lie in.
          Rectangle {
            visible: score.modelData.enough
            width: parent.width
            height: Style.space(6)
            radius: height / 2
            color: Util.alpha(view.foreground, 0.12)

            Rectangle {
              x: Commons.I18n.rightToLeft ? parent.width - width - offset : offset
              readonly property real offset: parent.width * score.modelData.range[0] / 100
              width: parent.width * (score.modelData.range[1] - score.modelData.range[0]) / 100
              height: parent.height
              radius: height / 2
              color: Util.alpha(Commons.Color.accent, 0.35)
            }

            Rectangle {
              x: Commons.I18n.rightToLeft ? parent.width - width - offset : offset
              readonly property real offset: Math.min(parent.width - width, parent.width * score.modelData.rate / 100)
              width: Style.space(3)
              height: parent.height
              color: Commons.Color.accent
            }
          }
        }
      }

      // ---------- Review: what changes, and why ----------
      Repeater {
        model: view.proposal ? view.proposal.diff.split("\n").slice(2) : []

        Text {
          required property string modelData
          width: body.width
          textFormat: Text.PlainText
          text: modelData
          color: modelData.charAt(0) === "+" ? Commons.Color.accent : view.dim
          wrapMode: Text.WrapAtWordBoundaryOrAnywhere
          font.family: view.fontFamily
          font.pixelSize: Style.font.bodySmall
        }
      }

      Repeater {
        model: view.proposal ? view.proposal.rules : []

        Column {
          id: rule
          required property var modelData
          width: body.width
          topPadding: Style.space(10)
          spacing: Style.space(4)

          Text {
            width: parent.width
            textFormat: Text.PlainText
            text: rule.modelData.text
            color: view.foreground
            wrapMode: Text.WordWrap
            font.family: view.fontFamily
            font.pixelSize: Style.font.body
          }

          Text {
            width: parent.width
            visible: rule.modelData.flags.length > 0
            textFormat: Text.PlainText
            text: Commons.I18n.t("agents.skillFlags").arg(rule.modelData.flags.join(", "))
            color: Commons.Color.urgent
            wrapMode: Text.WordWrap
            font.family: view.fontFamily
            font.pixelSize: Style.font.bodySmall
          }

          Text {
            width: parent.width
            textFormat: Text.PlainText
            text: [Commons.I18n.t("agents.skillEvidence").arg(view.number(rule.modelData.evidence.length))].concat(
              rule.modelData.evidence.map(function(proof) { return "• " + proof.agent + " · " + proof.project + ": " + proof.lesson })).join("\n")
            color: view.dim
            wrapMode: Text.WordWrap
            font.family: view.fontFamily
            font.pixelSize: Style.font.bodySmall
          }
        }
      }
    }
  }

  Column {
    id: footer
    anchors.bottom: parent.bottom
    width: parent.width
    spacing: Style.space(8)

    Text {
      width: parent.width
      visible: text !== ""
      textFormat: Text.PlainText
      text: view.message
      color: Commons.Color.urgent
      wrapMode: Text.WordWrap
      font.family: view.fontFamily
      font.pixelSize: Style.font.bodySmall
    }

    Row {
      visible: !!view.proposal
      spacing: Style.space(10)

      Button {
        bordered: true
        hasCursor: view.choice === 0
        foreground: view.foreground
        fontFamily: view.fontFamily
        text: Commons.I18n.t("agents.skillApprove")
        onClicked: view.decide(true)
      }

      Button {
        bordered: true
        hasCursor: view.choice === 1
        foreground: view.foreground
        fontFamily: view.fontFamily
        text: Commons.I18n.t("agents.skillReject")
        onClicked: view.decide(false)
      }
    }
  }
}
