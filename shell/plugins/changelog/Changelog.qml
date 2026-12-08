import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Omarchy's releases, floating on the same heavy scrim as the Wi-Fi QR and
// speed test overlays, with no card around them. A sidebar lists every release
// tag under its feature release. A feature release that ships a what's-new
// summary (default/omarchy/whats-new/, see docs/whats-new.md) opens on it: a
// short tour, one feature a page, with its hotkey and a button to try it. Every
// tag opens on its full release notes from GitHub.
//
// Summoned by `omarchy changelog`, and by omarchy-update-whats-new from the
// update icon, the menu or a terminal with {"release": "4.5"}. It opens on the
// named release, or else on the installed one. The update icon offers the
// installed release until it has been seen: closing the overlay after looking
// at that release marks it seen. Trying a feature closes it without that, so
// the icon stays to come back to.
Item {
  id: root

  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  property var shell: null
  property var manifest: null

  property bool opened: false
  property bool loading: false
  property bool failed: false
  property bool offline: false
  property string installedTag: ""
  property string pendingRelease: ""
  property string requestedRelease: ""
  // Looking at the pending release is what marks it seen on close.
  property bool sawPending: false

  // One row per selectable thing in the sidebar: a feature release's header,
  // which opens its summary, and each of its tags, which open their notes.
  property var groups: []
  property var rows: []
  // The row the user has selected, and the row on screen. They differ only
  // while a switch is waiting to be committed.
  property int currentRow: -1
  property int renderedRow: -1

  // Summaries by feature release, as omarchy-update-whats-new-notes prints
  // them: undefined while not asked for, null when they couldn't be read.
  property var summaries: ({})
  property string summaryLoading: ""
  // Summaries arrive translated, so a language change drops them for new
  // ones; a read already under way when it changes is in the old language.
  property int summaryGeneration: 0

  // The tour of the summary on screen.
  property int page: 0
  // Which way the last page turn went, for the slide in: 1 forward, -1 back.
  property int direction: 1
  property bool linkHovered: false

  readonly property var shownRow: renderedRow >= 0 && renderedRow < rows.length ? rows[renderedRow] : null
  readonly property bool showingSummary: !!shownRow && shownRow.kind === "release"
  readonly property var shownRelease: shownRow && shownRow.kind === "tag" ? groups[shownRow.group].releases[shownRow.tag] : null
  readonly property var summary: showingSummary ? summaries[shownRow.release] : undefined
  readonly property var items: summary && summary.items ? summary.items : []
  readonly property int pageCount: summary ? items.length + 1 : 0
  readonly property bool onLastPage: page >= items.length
  readonly property var item: summary && !onLastPage ? items[page] : null
  readonly property var shownGroup: shownRow ? groups[shownRow.group] : null
  // A release that has both a summary and notes switches between them.
  readonly property bool canSwitch: !!shownGroup && shownGroup.summary === true && shownGroup.releases.length > 0
  readonly property int notesRow: showingSummary ? notesRowFor(shownRow.group) : -1

  // The scrim is a fixed near-black regardless of theme, so text on it needs
  // a fixed light palette, not the themed foreground.
  readonly property color onScrim: "white"
  readonly property color onScrimDim: Qt.rgba(1, 1, 1, 0.55)
  readonly property color onScrimFaint: Qt.rgba(1, 1, 1, 0.22)
  readonly property color onScrimUrgent: "#ff6b6b"
  readonly property color placeholder: Qt.rgba(1, 1, 1, 0.06)
  readonly property string fontFamily: Style.font.family
  // Release notes read at the tour's text size, a step above the shell's
  // control text; both follow the theme's [font] base-size.
  readonly property int readingSize: Style.font.title
  readonly property int lineStep: Math.max(18, readingSize + Style.space(2))

  // Laying out a release's notes is the expensive part, and holding an arrow
  // key would otherwise lay out every release it passes. The sidebar follows
  // the key at once; the notes follow once the selection has settled.
  Timer {
    id: renderTimer
    interval: 120
    onTriggered: root.renderSelected()
  }

  function open(payloadJson) {
    var payload = {}
    try { payload = JSON.parse(payloadJson || "{}") || {} } catch (e) {}
    root.requestedRelease = payload.release !== undefined ? String(payload.release) : ""
    root.groups = []
    root.rows = []
    root.currentRow = -1
    root.renderedRow = -1
    root.summaries = ({})
    root.sawPending = false
    root.loading = true
    root.failed = false
    root.offline = false
    root.opened = true
    fetchProc.running = true
    // The window is instantiated hidden, so the content's `focus: true` is
    // evaluated before the surface is mapped and Escape would land nowhere.
    // Re-acquire after mapping.
    Qt.callLater(function() {
      if (root.opened) keyCatcher.forceActiveFocus()
    })
  }

  function close() {
    renderTimer.stop()
    root.opened = false
  }

  function hide() {
    if (root.shell && typeof root.shell.hide === "function")
      root.shell.hide((root.manifest && root.manifest.id) || "omarchy.changelog")
    else close()
  }

  // Closing after looking at the pending release is having seen it.
  function dismiss() {
    if (root.sawPending && root.pendingRelease !== "") {
      Util.execArgv([root.omarchyPath + "/bin/omarchy-update-whats-new-seen", root.pendingRelease])
      root.pendingRelease = ""
    }
    hide()
  }

  function toggle() {
    if (root.opened) root.dismiss()
    else root.open("{}")
  }

  function finishFetch(text) {
    root.loading = false
    var parsed = null
    try { parsed = JSON.parse(text || "") } catch (e) {}
    if (!parsed || !Array.isArray(parsed.groups) || parsed.groups.length === 0) {
      root.failed = true
      return
    }
    root.offline = parsed.offline === true
    root.installedTag = String(parsed.installed || "")
    root.pendingRelease = String(parsed.pending || "")
    root.groups = parsed.groups
    root.rows = buildRows(parsed.groups)
    var start = startRow()
    root.currentRow = start
    sidebar.positionViewAtIndex(Math.max(0, start), ListView.Contain)
    root.renderSelected()
  }

  function buildRows(groups) {
    var rows = []
    for (var g = 0; g < groups.length; g++) {
      var group = groups[g]
      rows.push({ kind: "release", group: g, release: group.release, summary: group.summary === true, first: g === 0 })
      for (var t = 0; t < group.releases.length; t++)
        rows.push({ kind: "tag", group: g, tag: t, release: group.release, label: group.releases[t].tag })
    }
    return rows
  }

  function selectable(index) {
    var row = root.rows[index]
    return !!row && (row.kind === "tag" || row.summary)
  }

  function headerRowOf(group) {
    for (var i = 0; i < root.rows.length; i++) {
      if (root.rows[i].kind === "release" && root.rows[i].group === group) return i
    }
    return -1
  }

  // A summary's notes are its feature release's own: the vX.Y.0 tag. Before
  // that is out, the installed tag when it belongs to the release, else the
  // newest one.
  function notesRowFor(group) {
    var release = "v" + root.groups[group].release + ".0"
    var installed = -1
    var newest = -1
    for (var i = 0; i < root.rows.length; i++) {
      var row = root.rows[i]
      if (row.kind !== "tag" || row.group !== group) continue
      if (row.label === release) return i
      if (row.label === root.installedTag) installed = i
      if (newest < 0) newest = i
    }
    return installed >= 0 ? installed : newest
  }

  function showView(view) {
    if (root.canSwitch && (view === "summary") !== root.showingSummary) switchView()
  }

  function switchView() {
    if (!root.canSwitch) return
    var target = root.showingSummary ? root.notesRow : headerRowOf(root.shownRow.group)
    if (target < 0) return
    selectRow(target)
    renderSelected()
  }

  // The named release, else the one the update icon is offering, else the
  // installed one: its summary when it has one, otherwise the installed tag
  // when it belongs to it, otherwise its newest tag.
  function startRow() {
    var installedRelease = (root.installedTag.match(/^v(\d+\.\d+)/) || [])[1] || ""
    var wanted = root.requestedRelease || root.pendingRelease || installedRelease
    var header = -1
    for (var i = 0; i < root.rows.length; i++) {
      if (root.rows[i].kind === "release" && root.rows[i].release === wanted) { header = i; break }
    }
    if (header < 0) return nextSelectable(-1, 1)
    if (root.rows[header].summary) return header
    for (var j = header + 1; j < root.rows.length && root.rows[j].kind === "tag"; j++) {
      if (root.rows[j].label === root.installedTag) return j
    }
    return nextSelectable(header, 1)
  }

  function nextSelectable(from, step) {
    for (var i = from + step; i >= 0 && i < root.rows.length; i += step) {
      if (selectable(i)) return i
    }
    return -1
  }

  function selectRow(index) {
    if (!selectable(index)) return
    root.currentRow = index
    sidebar.positionViewAtIndex(index, ListView.Contain)
    renderTimer.restart()
  }

  function moveSelection(step) {
    var next = nextSelectable(root.currentRow, step)
    if (next >= 0) selectRow(next)
  }

  function renderSelected() {
    renderTimer.stop()
    if (root.renderedRow === root.currentRow) return
    root.linkHovered = false
    root.renderedRow = root.currentRow
    root.page = 0
    contentFlick.contentY = 0
    var row = root.shownRow
    if (row && row.release === root.pendingRelease) root.sawPending = true
    loadSummary()
  }

  function loadSummary() {
    if (!root.showingSummary || notesProc.running) return
    var release = root.shownRow.release
    if (root.summaries[release] !== undefined) return
    root.summaryLoading = release
    notesProc.readGeneration = root.summaryGeneration
    notesProc.command = [root.omarchyPath + "/bin/omarchy-update-whats-new-notes", release]
    notesProc.running = true
  }

  // The output lands before the run is reported finished, so wait a turn
  // before deciding nothing came.
  function settleSummary() {
    Qt.callLater(function() {
      if (notesProc.running) return
      if (notesProc.readGeneration === root.summaryGeneration
          && root.summaryLoading !== "" && root.summaries[root.summaryLoading] === undefined)
        root.storeSummary(root.summaryLoading, null)
      root.loadSummary()
    })
  }

  function storeSummary(release, value) {
    var next = Object.assign({}, root.summaries)
    next[release] = value
    root.summaries = next
  }

  function go(next) {
    if (root.pageCount === 0) return
    var target = Math.max(0, Math.min(root.pageCount - 1, next))
    if (target === root.page) return
    root.direction = target > root.page ? 1 : -1
    root.page = target
    pageIn.restart()
  }

  function tryItem() {
    if (!root.item || !root.item.try) return
    var action = String(root.item.try.action || "")
    // Out of the way first: the overlay holds the keyboard above everything
    // the action could open.
    hide()
    if (action !== "") Util.execDetached(action)
  }

  function openPost() {
    var post = root.summary ? String(root.summary.post || "") : ""
    dismiss()
    if (post !== "") Util.execArgv(["omarchy-launch-webapp", post])
  }

  function activate() {
    if (!root.showingSummary || !root.summary) return
    if (!root.onLastPage) {
      if (root.item.try) tryItem()
      else go(root.page + 1)
    } else if (root.notesRow >= 0) root.switchView()
    else if (root.summary.post) openPost()
    else dismiss()
  }

  // Qt's Markdown importer paints links in the Qt application palette's link
  // colour and ignores Text.linkColor, and sets inline code in the system's
  // fixed font at its own size (see qtextmarkdownimporter.cpp), so neither
  // would follow the shell. It inserts inline HTML as HTML, so every link
  // becomes an anchor in `color` (Markdown links, <autolinks>, bare URLs),
  // and every code span a span in `family` at the text's own size, on a faint
  // tint. Code fences arrive as blocks of their own (see print_data in
  // bin/omarchy-changelog), but are left alone here too.
  function themedMarkdown(markdown, color, family) {
    var hex = "#" + [color.r, color.g, color.b].map(function(v) {
      return ("0" + Math.round(v * 255).toString(16)).slice(-2)
    }).join("")
    function escaped(text) {
      return text.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;")
    }
    function anchor(url, label) {
      return '<a href="' + url.replace(/&/g, "&amp;").replace(/"/g, "&quot;") + '" style="color:' + hex + '">' + escaped(label) + "</a>"
    }
    // Backslashes keep Markdown from reading the code's punctuation as
    // emphasis or links on its way into the span.
    function codeSpan(code) {
      return '<span style="font-family:\'' + String(family).replace(/'/g, "") + '\'; background-color:rgba(255,255,255,0.08)">'
        + escaped(code.replace(/[\\`*_{}\[\]()#+\-.!|~]/g, "\\$&")) + "</span>"
    }
    function rewrite(text) {
      var anchors = []
      function hold(html) {
        anchors.push(html)
        return "\u0000" + (anchors.length - 1) + "\u0000"
      }
      text = text.replace(/\[([^\[\]]+)\]\((https?:\/\/[^)\s]+)(?:\s+"[^"]*")?\)/g, function(match, label, url) { return hold(anchor(url, label)) })
      // A linked image arrives as a link inside a link (see inline_image_links
      // in bin/omarchy-changelog): keep the inner one.
      text = text.replace(/\[(\u0000\d+\u0000)\]\(https?:\/\/[^)\s]+\)/g, "$1")
      text = text.replace(/<(https?:\/\/[^>\s]+)>/g, function(match, url) { return hold(anchor(url, url)) })
      text = text.replace(/(^|[\s(])(https?:\/\/[^\s<>()\u0000]*[^\s<>().,;:!?'"\u0000])/g, function(match, lead, url) { return lead + hold(anchor(url, url)) })
      return text.replace(/\u0000(\d+)\u0000/g, function(match, index) { return anchors[Number(index)] })
    }
    var fence = false
    return String(markdown).split("\n").map(function(line) {
      if (/^\s{0,3}(```|~~~)/.test(line)) {
        fence = !fence
        return line
      }
      if (fence) return line
      // Split on backticks, every other piece is a code span; a backtick
      // without a partner is left as written.
      var pieces = line.split("`")
      var paired = pieces.length % 2 ? pieces.length : pieces.length - 1
      var out = rewrite(pieces[0])
      for (var i = 1; i < pieces.length; i++) {
        if (i % 2 && i < paired) out += codeSpan(pieces[i])
        else if (i % 2) out += "`" + rewrite(pieces[i])
        else out += rewrite(pieces[i])
      }
      return out
    }).join("\n")
  }

  function formatDate(value) {
    if (!value) return ""
    var date = new Date(value)
    if (isNaN(date.getTime())) return String(value)
    return date.toLocaleDateString(Qt.locale(I18n.formatLocale))
  }

  function openLink(url) {
    if (/^https?:\/\//i.test(url))
      Qt.openUrlExternally(url)
  }

  function scrollBy(delta) {
    var maxScroll = Math.max(0, contentFlick.contentHeight - contentFlick.height)
    contentFlick.contentY = Math.max(0, Math.min(maxScroll, contentFlick.contentY + delta))
  }

  Process {
    id: fetchProc
    command: [root.omarchyPath + "/bin/omarchy-changelog", "--data"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.finishFetch(text)
    }
    onExited: function(code) {
      if (code !== 0 && root.loading) {
        root.loading = false
        root.failed = true
      }
    }
  }

  Connections {
    target: I18n
    function onLanguageChanged() {
      root.summaryGeneration++
      root.summaries = ({})
      root.loadSummary()
    }
  }

  Process {
    id: notesProc
    property int readGeneration: 0
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        if (notesProc.readGeneration !== root.summaryGeneration) return
        var parsed = null
        try { parsed = JSON.parse(String(text || "")) } catch (e) {}
        if (parsed && Array.isArray(parsed.items)) root.storeSummary(String(parsed.release), parsed)
      }
    }
    // A run that ends, or never starts, without printing usable output
    // couldn't read the summary. Either way, catch up with a selection made
    // meanwhile.
    onExited: root.settleSummary()
    onRunningChanged: if (!running) root.settleSummary()
  }

  OverlayWindow {
    id: panel
    shown: root.opened
    WlrLayershell.namespace: "omarchy-changelog"

    Rectangle {
      anchors.fill: parent
      color: Qt.rgba(0, 0, 0, 0.78)

      MouseArea {
        anchors.fill: parent
        onClicked: root.dismiss()
      }
    }

    Item {
      id: keyCatcher
      anchors.fill: parent
      focus: true

      Keys.priority: Keys.BeforeItem
      // Ctrl moves between things: Ctrl+j/k (or Ctrl+Down/Up) through the
      // sidebar's releases, and Ctrl+h/l (or Ctrl+Left/Right) between a
      // release's summary and its notes. Without Ctrl, keys move within what
      // is on screen: h/l turn a summary's pages, and j/k scroll the notes,
      // with d/u and Ctrl+d/u by half a page and Space/b and Ctrl+f/b by a
      // page. Letters are matched by key, not text: with Ctrl held, Qt
      // reports Ctrl+j as a newline and Ctrl+h as a backspace.
      Keys.onPressed: function(event) {
        var key = Util.readingKey(event, true)
        var ctrl = (event.modifiers & Qt.ControlModifier) !== 0
        var handled = true

        if (event.key === Qt.Key_Escape || (!ctrl && event.text === "q"))
          root.dismiss()
        else if (ctrl && (event.key === Qt.Key_J || event.key === Qt.Key_Down))
          root.moveSelection(1)
        else if (ctrl && (event.key === Qt.Key_K || event.key === Qt.Key_Up))
          root.moveSelection(-1)
        else if (ctrl && key === Qt.Key_Left)
          root.showView("summary")
        else if (ctrl && key === Qt.Key_Right)
          root.showView("notes")
        else if (!ctrl && event.text === "s")
          root.switchView()
        else if (root.showingSummary) {
          if (ctrl)
            handled = false
          else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter)
            root.activate()
          else if (key === Qt.Key_Right || key === Qt.Key_Tab || event.text === " ")
            root.go(root.page + 1)
          else if (key === Qt.Key_Left || key === Qt.Key_Backtab)
            root.go(root.page - 1)
          else if (event.key === Qt.Key_Home || event.text === "g")
            root.go(0)
          else if (event.key === Qt.Key_End || event.text === "G")
            root.go(root.pageCount - 1)
          else
            handled = false
        } else if (ctrl) {
          if (event.key === Qt.Key_D)
            root.scrollBy(contentFlick.height / 2)
          else if (event.key === Qt.Key_U)
            root.scrollBy(-contentFlick.height / 2)
          else if (event.key === Qt.Key_F)
            root.scrollBy(contentFlick.height)
          else if (event.key === Qt.Key_B)
            root.scrollBy(-contentFlick.height)
          else
            handled = false
        } else if (event.text === "j" || event.key === Qt.Key_Down)
          root.scrollBy(root.lineStep)
        else if (event.text === "k" || event.key === Qt.Key_Up)
          root.scrollBy(-root.lineStep)
        else if (event.text === "d")
          root.scrollBy(contentFlick.height / 2)
        else if (event.text === "u")
          root.scrollBy(-contentFlick.height / 2)
        else if (event.text === " " || event.key === Qt.Key_PageDown)
          root.scrollBy(contentFlick.height)
        else if (event.text === "b" || event.key === Qt.Key_PageUp)
          root.scrollBy(-contentFlick.height)
        else if (event.text === "g" || event.key === Qt.Key_Home)
          contentFlick.contentY = 0
        else if (event.text === "G" || event.key === Qt.Key_End)
          root.scrollBy(contentFlick.contentHeight)
        else
          handled = false

        event.accepted = handled
      }

      Item {
        id: frame
        anchors.centerIn: parent
        width: Math.min(Style.space(1040), keyCatcher.width - Style.space(64))
        height: Math.min(Style.space(720), keyCatcher.height - Style.space(64))

        // Swallow clicks so only the scrim outside the content dismisses.
        MouseArea { anchors.fill: parent; onClicked: {} }

        Text {
          anchors.centerIn: parent
          visible: root.loading || root.failed
          textFormat: Text.PlainText
          text: root.loading ? I18n.t("changelog.loading") : I18n.t("changelog.failed")
          color: root.failed ? root.onScrimUrgent : root.onScrimDim
          font.family: root.fontFamily
          font.pixelSize: Style.font.body
        }

        ListView {
          id: sidebar
          visible: root.rows.length > 0
          anchors.left: parent.left
          anchors.top: parent.top
          anchors.bottom: hint.top
          anchors.bottomMargin: Style.space(16)
          width: Style.space(180)
          clip: true
          boundsBehavior: Flickable.StopAtBounds
          model: root.rows

          delegate: Item {
            id: row

            required property int index
            required property var modelData

            readonly property bool header: modelData.kind === "release"
            readonly property bool selected: index === root.currentRow
            readonly property bool canSelect: root.selectable(index)

            width: ListView.view.width
            height: Style.space(header ? (modelData.first ? 28 : 44) : 26)

            Rectangle {
              visible: row.selected
              anchors.left: parent.left
              anchors.bottom: parent.bottom
              anchors.bottomMargin: Style.space(3)
              width: Style.space(2)
              height: Style.space(row.header ? 22 : 20)
              radius: width / 2
              color: Commons.Color.accent
            }

            Text {
              anchors.left: parent.left
              anchors.leftMargin: Style.space(row.header ? 12 : 24)
              anchors.bottom: parent.bottom
              anchors.bottomMargin: Style.space(row.header ? 6 : 5)
              textFormat: Text.PlainText
              text: row.header ? I18n.t("changelog.version").arg(row.modelData.release).toUpperCase() : row.modelData.label
              color: row.selected ? root.onScrim : row.header && !row.canSelect ? root.onScrimFaint : root.onScrimDim
              font.family: root.fontFamily
              font.pixelSize: row.header ? Style.font.caption : Style.font.bodySmall
              font.bold: row.header || row.selected
              font.letterSpacing: row.header ? 1.5 : 0
            }

            // A release that ships a summary carries the update icon's
            // sparkle; it opens on the summary.
            Text {
              visible: row.header && row.modelData.summary
              anchors.right: parent.right
              anchors.rightMargin: Style.space(8)
              anchors.bottom: parent.bottom
              anchors.bottomMargin: Style.space(5)
              textFormat: Text.PlainText
              text: "\u{f0674}"
              color: row.selected ? Commons.Color.accent : root.onScrimDim
              font.family: root.fontFamily
              font.pixelSize: Style.font.bodySmall
            }

            MouseArea {
              anchors.fill: parent
              enabled: row.canSelect
              cursorShape: Qt.PointingHandCursor
              onClicked: root.selectRow(row.index)
            }
          }
        }

        Rectangle {
          id: divider
          visible: sidebar.visible
          anchors.left: sidebar.right
          anchors.leftMargin: Style.space(24)
          anchors.top: sidebar.top
          anchors.bottom: sidebar.bottom
          width: 1
          color: root.onScrimFaint
        }

        Item {
          id: pane
          visible: sidebar.visible
          anchors.left: divider.right
          anchors.leftMargin: Style.space(40)
          anchors.right: parent.right
          anchors.top: parent.top
          anchors.bottom: sidebar.bottom

          ButtonGroup {
            id: viewSwitch
            visible: root.canSwitch
            anchors.top: parent.top
            anchors.right: parent.right
            focusable: false
            options: [
              { value: "summary", label: I18n.t("changelog.viewSummary") },
              { value: "notes", label: I18n.t("changelog.viewNotes") }
            ]
            value: root.showingSummary ? "summary" : "notes"
            foreground: root.onScrim
            background: Qt.rgba(1, 1, 1, 0.08)
            accent: Commons.Color.accent
            fontSize: Style.font.bodySmall
            onChanged: function(picked) {
              if ((picked === "summary") !== root.showingSummary) root.switchView()
            }
          }

          // The summary: the what's-new tour.
          Item {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.top: viewSwitch.visible ? viewSwitch.bottom : parent.top
            anchors.topMargin: viewSwitch.visible ? Style.space(16) : 0
            visible: root.showingSummary

            Text {
              anchors.centerIn: parent
              visible: root.summary === null || root.summary === undefined
              textFormat: Text.PlainText
              text: root.summary === null ? I18n.t("whatsNew.unavailable") : I18n.t("changelog.loading")
              color: root.summary === null ? root.onScrimUrgent : root.onScrimDim
              font.family: root.fontFamily
              font.pixelSize: Style.font.body
            }

            ColumnLayout {
              anchors.centerIn: parent
              width: Math.min(Style.space(520), parent.width)
              spacing: Style.space(20)
              visible: !!root.summary

              Text {
                textFormat: Text.PlainText
                text: root.showingSummary ? I18n.t("whatsNew.heading").arg(root.shownRow.release).toUpperCase() : ""
                color: root.onScrimDim
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption
                font.bold: true
                font.letterSpacing: 2
                Layout.alignment: Qt.AlignHCenter
              }

              // One page. Its own column, so a page turn slides and fades it as
              // a whole while the heading and the dots stay put.
              Item {
                id: pageFrame
                Layout.fillWidth: true
                // Room for most pages, so the dots below stay put as the pages
                // turn; a longer page pushes them down rather than under it.
                Layout.preferredHeight: Math.max(Style.space(300), tourPage.implicitHeight)

                ColumnLayout {
                  id: tourPage
                  width: parent.width
                  anchors.verticalCenter: parent.verticalCenter
                  spacing: Style.space(12)

                  Text {
                    textFormat: Text.PlainText
                    text: root.item ? String(root.item.icon || "") : "\u{f05e0}"
                    color: Commons.Color.accent
                    font.family: root.fontFamily
                    font.pixelSize: Style.space(44)
                    Layout.alignment: Qt.AlignHCenter
                  }

                  Text {
                    textFormat: Text.PlainText
                    text: root.item ? root.item.title : I18n.t("whatsNew.doneTitle")
                    color: root.onScrim
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.display
                    font.bold: true
                    wrapMode: Text.Wrap
                    horizontalAlignment: Text.AlignHCenter
                    Layout.fillWidth: true
                  }

                  Text {
                    textFormat: Text.PlainText
                    visible: !!(root.item && root.item.changed)
                    text: I18n.t("whatsNew.changed").toUpperCase()
                    color: Commons.Color.accent
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.caption
                    font.bold: true
                    font.letterSpacing: 1.5
                    Layout.alignment: Qt.AlignHCenter
                  }

                  Text {
                    textFormat: Text.PlainText
                    text: root.item ? root.item.body : root.showingSummary ? I18n.t("whatsNew.doneBody").arg(root.shownRow.release) : ""
                    color: root.onScrimDim
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.title
                    lineHeight: 1.25
                    wrapMode: Text.Wrap
                    horizontalAlignment: Text.AlignHCenter
                    Layout.fillWidth: true
                  }

                  // The feature's hotkey, one keycap per key.
                  Row {
                    visible: keycaps.count > 0
                    spacing: Style.space(6)
                    Layout.alignment: Qt.AlignHCenter
                    Layout.topMargin: Style.space(4)

                    Repeater {
                      id: keycaps
                      model: root.item && root.item.keys ? String(root.item.keys).split(" + ") : []

                      Rectangle {
                        required property string modelData
                        width: Math.max(height, keyLabel.implicitWidth + Style.space(16))
                        height: keyLabel.implicitHeight + Style.space(8)
                        radius: Style.cornerRadius
                        color: Qt.rgba(1, 1, 1, 0.08)
                        border.width: 1
                        border.color: root.onScrimFaint

                        Text {
                          id: keyLabel
                          anchors.centerIn: parent
                          textFormat: Text.PlainText
                          text: parent.modelData
                          color: root.onScrim
                          font.family: root.fontFamily
                          font.pixelSize: Style.font.bodySmall
                          font.bold: true
                        }
                      }
                    }
                  }

                  // A feature's Try button; on the last page, the way on to
                  // the release's full notes and its post.
                  Row {
                    spacing: Style.space(8)
                    Layout.alignment: Qt.AlignHCenter
                    Layout.topMargin: Style.space(8)

                    Button {
                      readonly property string label: root.item
                        ? (root.item.try ? String(root.item.try.label || "") : "")
                        : (root.notesRow >= 0 ? I18n.t("changelog.fullNotes") : "")
                      visible: label !== ""
                      text: label
                      bordered: true
                      foreground: root.onScrim
                      fontFamily: root.fontFamily
                      fontSize: Style.font.body
                      horizontalPadding: Style.space(16)
                      verticalPadding: Style.space(6)
                      onClicked: root.activate()
                    }

                    // The release post, outlined in the theme's accent so it
                    // reads as a way on rather than as a disabled button.
                    Button {
                      visible: root.onLastPage && !!(root.summary && root.summary.post)
                      text: I18n.t("whatsNew.readPost")
                      bordered: true
                      borderSpec: Border.flat(Commons.Color.accent, Math.max(1, Style.normalBorderWidth))
                      foreground: root.onScrim
                      fontFamily: root.fontFamily
                      fontSize: Style.font.body
                      horizontalPadding: Style.space(16)
                      verticalPadding: Style.space(6)
                      onClicked: root.openPost()
                    }
                  }
                }

                // Slides in from the side the reader is heading to, so a page
                // turn reads as moving through the release rather than a swap.
                ParallelAnimation {
                  id: pageIn
                  NumberAnimation {
                    target: tourPage; property: "x"
                    from: Style.space(24) * root.direction * (I18n.rightToLeft ? -1 : 1); to: 0
                    duration: Style.duration(200)
                    easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut
                  }
                  NumberAnimation {
                    target: tourPage; property: "opacity"
                    from: 0; to: 1
                    duration: Style.duration(200)
                    easing.type: Easing.OutCubic
                  }
                }

                PageTurn { step: -1 }
                PageTurn { step: 1 }
              }

              // Where you are in the tour; any dot jumps to its page. The row
              // mirrors in a right-to-left language, as the page slide does.
              Row {
                visible: root.pageCount > 1
                spacing: Style.space(4)
                layoutDirection: I18n.rightToLeft ? Qt.RightToLeft : Qt.LeftToRight
                Layout.alignment: Qt.AlignHCenter

                Repeater {
                  model: root.pageCount

                  Item {
                    required property int index
                    width: Style.space(14)
                    height: Style.space(14)

                    Rectangle {
                      anchors.centerIn: parent
                      width: index === root.page ? Style.space(8) : Style.space(6)
                      height: width
                      radius: width / 2
                      color: index === root.page ? root.onScrim : root.onScrimFaint
                    }

                    MouseArea {
                      anchors.fill: parent
                      cursorShape: Qt.PointingHandCursor
                      onClicked: root.go(index)
                    }
                  }
                }
              }
            }

            // The wheel and touchpad turn the tour one page at a time, the way
            // the notes scroll: down goes forward. A mouse turns a page with
            // each notch, counted from angleDelta, as Wayland gives a wheel a
            // pixelDelta too, too small to go by. A touchpad sends a stream of
            // small scrolls, so they add up to one page turn, and the rest of
            // that swipe is let go until it ends.
            WheelHandler {
              id: pageWheel
              property real pending: 0
              property bool turned: false
              acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
              target: null
              enabled: root.pageCount > 1

              function settle() {
                pending = 0
                turned = false
              }

              onWheel: function(event) {
                event.accepted = true
                if (event.phase === Qt.ScrollEnd) {
                  settle()
                  return
                }
                swipeEnd.restart()
                if (turned) return
                var threshold = Style.space(10)
                var touchpad = event.device.type === PointerDevice.TouchPad && event.pixelDelta.y !== 0
                pending += touchpad ? event.pixelDelta.y * Style.touchpadScrollFactor : event.angleDelta.y / 120 * threshold
                if (Math.abs(pending) < threshold) return
                turned = true
                root.go(root.page + (pending < 0 ? 1 : -1))
              }
            }

            // Mice send no end of a swipe, so a pause ends it.
            Timer {
              id: swipeEnd
              interval: 200
              onTriggered: pageWheel.settle()
            }
          }

          // A tag: its full release notes.
          Flickable {
            id: contentFlick
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.top: viewSwitch.visible ? viewSwitch.bottom : parent.top
            anchors.topMargin: viewSwitch.visible ? Style.space(16) : 0
            visible: !!root.shownRelease
            contentWidth: width
            contentHeight: notes.height + Style.space(12)
            flickableDirection: Flickable.VerticalFlick
            boundsBehavior: Flickable.StopAtBounds
            clip: true

            MouseArea {
              width: contentFlick.width
              height: Math.max(contentFlick.height, contentFlick.contentHeight)
              hoverEnabled: true
              acceptedButtons: Qt.NoButton
              cursorShape: root.linkHovered ? Qt.PointingHandCursor : Qt.ArrowCursor
            }

            // The release is a column of blocks from `omarchy-changelog
            // --data`, rebuilt whenever the tag changes: the Repeater drops the
            // old delegates when it gets a new array, so no long-lived Text has
            // a large document swapped and reflowed in place under the render
            // thread. Images are their own items, never inline in the Markdown
            // (see print_data in bin/omarchy-changelog).
            Column {
              id: notes
              width: contentFlick.width
              spacing: Style.spacing.md

              Row {
                width: parent.width
                spacing: Style.spacing.md

                Text {
                  id: releaseTag
                  textFormat: Text.PlainText
                  text: root.shownRelease ? root.shownRelease.tag : ""
                  color: root.onScrim
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.display
                  font.bold: true
                }

                Text {
                  id: releaseDate
                  anchors.baseline: releaseTag.baseline
                  textFormat: Text.PlainText
                  text: root.shownRelease ? root.formatDate(root.shownRelease.date) : ""
                  color: root.onScrimDim
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.body
                }
              }

              Text {
                visible: root.offline
                width: parent.width
                textFormat: Text.PlainText
                text: I18n.t("changelog.offline")
                color: root.onScrimDim
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption
                wrapMode: Text.Wrap
              }

              Repeater {
                model: root.shownRelease ? root.shownRelease.blocks || [] : []

                // The loaded block reads its data as `parent.block`.
                Loader {
                  required property var modelData

                  width: notes.width
                  property var block: modelData
                  sourceComponent: modelData.type === "image" ? imageBlock
                    : modelData.type === "rule" ? ruleBlock
                    : modelData.type === "heading" ? headingBlock
                    : modelData.type === "code" ? codeBlock
                    : markdownBlock
                }
              }
            }
          }
        }

        Text {
          id: hint
          anchors.bottom: parent.bottom
          anchors.horizontalCenter: parent.horizontalCenter
          visible: sidebar.visible
          textFormat: Text.PlainText
          text: (root.showingSummary ? I18n.t("changelog.hintSummary") : I18n.t("changelog.hintNotes"))
            + (root.canSwitch ? "  ·  " + I18n.t("changelog.hintSwitch") : "")
          color: root.onScrimDim
          opacity: 0.8
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
        }
      }
    }
  }

  component Rule: Rectangle {
    width: parent ? parent.width : 0
    height: 1
    color: root.onScrimFaint
  }

  // A chevron beside the tour's page that turns one page back (step -1) or
  // forward (step 1), faint and inert where there's no page that way. It sits
  // outside the page, on the side its turn slides from, which flips right to
  // left, and stays put while the page slides between the two.
  component PageTurn: Item {
    id: turn
    required property int step
    readonly property bool canTurn: step < 0 ? root.page > 0 : root.page < root.pageCount - 1
    readonly property bool leading: (step < 0) !== I18n.rightToLeft
    visible: root.pageCount > 1
    width: Style.space(40)
    height: Style.space(64)
    x: leading ? -width - Style.space(16) : parent.width + Style.space(16)
    y: (parent.height - height) / 2

    Text {
      anchors.centerIn: parent
      textFormat: Text.PlainText
      text: turn.leading ? "" : ""
      color: Commons.Color.accent
      opacity: !turn.canTurn ? 0.25 : turnArea.containsMouse ? 1 : 0.8
      font.family: root.fontFamily
      font.pixelSize: Style.font.display
    }

    MouseArea {
      id: turnArea
      anchors.fill: parent
      enabled: turn.canTurn
      hoverEnabled: true
      cursorShape: turn.canTurn ? Qt.PointingHandCursor : Qt.ArrowCursor
      onClicked: root.go(root.page + turn.step)
    }
  }

  Component {
    id: ruleBlock

    Item {
      height: Style.spacing.md

      Rule { anchors.verticalCenter: parent.verticalCenter }
    }
  }

  // A heading in the shell's type scale: the release's sections (level 1
  // and 2) a step above the text, anything deeper at the text's size, bold.
  Component {
    id: headingBlock

    Text {
      readonly property var block: parent ? parent.block : ({})

      topPadding: Style.space(8)
      textFormat: Text.MarkdownText
      text: root.themedMarkdown(block.text || "", Commons.Color.accent, root.fontFamily)
      color: root.onScrim
      font.family: root.fontFamily
      font.pixelSize: (block.level || 1) <= 2 ? Style.font.heading : root.readingSize
      font.bold: true
      wrapMode: Text.Wrap
      onLinkHovered: function(link) {
        root.linkHovered = link !== ""
      }
      onLinkActivated: function(url) {
        root.openLink(url)
      }
    }
  }

  // A code fence, as written, in the shell's font on a faint tint.
  Component {
    id: codeBlock

    Rectangle {
      readonly property var block: parent ? parent.block : ({})

      height: code.implicitHeight + Style.space(16)
      radius: Style.cornerRadius
      color: Qt.rgba(1, 1, 1, 0.06)

      Text {
        id: code
        x: Style.space(12)
        y: Style.space(8)
        width: parent.width - Style.space(24)
        textFormat: Text.PlainText
        text: parent.block.text || ""
        color: root.onScrim
        font.family: root.fontFamily
        font.pixelSize: Style.font.body
        wrapMode: Text.WrapAnywhere
      }
    }
  }

  Component {
    id: markdownBlock

    Text {
      readonly property var block: parent ? parent.block : ({})

      textFormat: Text.MarkdownText
      text: root.themedMarkdown(block.text || "", Commons.Color.accent, root.fontFamily)
      color: root.onScrim
      font.family: root.fontFamily
      font.pixelSize: root.readingSize
      wrapMode: Text.Wrap
      onLinkHovered: function(link) {
        root.linkHovered = link !== ""
      }
      onLinkActivated: function(url) {
        root.openLink(url)
      }
    }
  }

  // Release notes link screenshots and GIFs from GitHub. AnimatedImage shows
  // both. A GIF plays only while it is on screen and the overlay is open, and
  // frames are decoded as they play rather than all held in memory. The size
  // the notes declare reserves the space before the image arrives, so the text
  // below it doesn't jump; an image wider than the pane is scaled down to fit.
  Component {
    id: imageBlock

    Item {
      id: imageItem

      readonly property var block: parent ? parent.block : ({})
      readonly property real naturalWidth: picture.implicitWidth > 0 ? picture.implicitWidth : (imageItem.block.width || 0)
      readonly property real naturalHeight: picture.implicitHeight > 0 ? picture.implicitHeight : (imageItem.block.height || 0)
      readonly property bool sized: naturalWidth > 0 && naturalHeight > 0
      readonly property bool broken: picture.status === AnimatedImage.Error
      // The block's Loader sits in the notes column, so its y is where the
      // image starts in the notes, and it follows the text above reflowing.
      readonly property real notesY: parent ? parent.y : 0
      readonly property bool inView: notesY + height > contentFlick.contentY
        && notesY < contentFlick.contentY + contentFlick.height

      height: broken ? fallback.implicitHeight
        : sized ? picture.width * naturalHeight / naturalWidth
        : picture.status === AnimatedImage.Ready ? 0 : Style.space(160)

      Rectangle {
        visible: !imageItem.broken && picture.status !== AnimatedImage.Ready
        width: picture.width
        height: parent.height
        radius: Style.cornerRadius
        color: root.placeholder
      }

      AnimatedImage {
        id: picture
        visible: !imageItem.broken
        width: imageItem.naturalWidth > 0 ? Math.min(imageItem.width, imageItem.naturalWidth) : imageItem.width
        height: parent.height
        source: imageItem.block.src || ""
        fillMode: Image.PreserveAspectFit
        asynchronous: true
        cache: false
        smooth: true
        playing: root.opened && imageItem.inView

        MouseArea {
          anchors.fill: parent
          cursorShape: Qt.PointingHandCursor
          onClicked: root.openLink(imageItem.block.src)
        }
      }

      // An image that can't load leaves its link, as the notes would.
      Text {
        id: fallback
        visible: imageItem.broken
        width: parent.width
        textFormat: Text.PlainText
        text: imageItem.block.alt || imageItem.block.src || ""
        color: Commons.Color.accent
        font.family: root.fontFamily
        font.pixelSize: root.readingSize
        font.underline: true
        wrapMode: Text.WrapAnywhere

        MouseArea {
          anchors.fill: parent
          cursorShape: Qt.PointingHandCursor
          onClicked: root.openLink(imageItem.block.src)
        }
      }
    }
  }
}
