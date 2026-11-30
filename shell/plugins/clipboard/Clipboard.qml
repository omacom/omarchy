import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "ClipboardHistory.js" as ClipboardHistory

Item {
  id: root

  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  property bool opened: false
  property string filterText: ""
  property int selectedIndex: 0
  property bool cursorActive: false
  property bool clearConfirmOpen: false
  property var history: []
  property bool historyReady: false
  property bool historyLoaded: false
  property var pendingEntries: []
  property string statusMessageKey: ""
  property var persistableEntry: null
  property string expectingPersistedKey: ""
  property string suppressedPersistedKey: ""
  property bool textWatcherEmpty: false
  property bool imageWatcherEmpty: false

  property string historyPath: (Quickshell.env("XDG_STATE_HOME") || Quickshell.env("HOME") + "/.local/state") + "/omarchy/clipboard-history.json"
  readonly property string imageDir: (Quickshell.env("XDG_STATE_HOME") || (Quickshell.env("HOME") + "/.local/state")) + "/omarchy/clipboard-images"
  property string captureScript: root.omarchyPath + "/shell/plugins/clipboard/capture.sh"
  property string persistScript: root.omarchyPath + "/shell/plugins/clipboard/persist.sh"
  property string sweepScript: root.omarchyPath + "/shell/plugins/clipboard/sweep.sh"
  // Shares the [menu] surface tokens — themes that style the menu also
  // style the clipboard. Selected-row colors composed in the
  // singleton so consumers drop them straight into Rectangle bindings.
  property color background: Commons.Color.menu.background
  property color foreground: Commons.Color.menu.text
  property color border: Commons.Color.menu.border
  property var borderSpec: Border.surfaceSpec("menu", "border", border, Math.max(1, Style.space(2)))
  property color scrim: Commons.Color.menu.scrim
  property color selectedBackground: Commons.Color.menu.selectedBackground
  property color selectedText: Commons.Color.menu.selectedText
  readonly property int cornerRadius: Style.cornerRadius
  property string fontFamily: Style.font.menuFamily
  property int contentMargin: Style.spacing.panelPadding
  property int headerHeight: Math.max(Style.space(34), Style.font.title + Style.spacing.controlPaddingY * 2)
  property int contentSpacing: Style.spacing.md
  property int cardWidth: Math.min(Style.space(875), panel.width - Style.gapsOut * 2)
  property int cardHeight: Math.min(Style.space(600), panel.height - Style.gapsOut * 2)
  property int rowHeight: Math.max(Style.space(50), Style.font.body + Style.font.caption + Style.spacing.rowPaddingX * 2)
  property int historyLimit: 500
  readonly property int pinCount: ClipboardHistory.pinnedCount(root.history)
  readonly property int footerHeight: Math.max(Style.space(24), Style.font.caption * 2 + Style.spacing.sm)

  function open(payloadJson) {
    root.opened = true
    root.filterText = ""
    root.statusMessageKey = ""
    root.selectedIndex = 0
    root.cursorActive = true
    root.disarmPointer()
    root.rebuildDisplay()
    Qt.callLater(function() { keyCatcher.forceActiveFocus() })
  }

  function close() {
    root.cancelClearHistory()
    root.opened = false
  }

  function toggle() {
    if (root.opened) root.close()
    else root.open("{}")
  }

  function normalizeEntry(value) {
    return ClipboardHistory.normalizeEntry(value)
  }

  function entryKey(entry) {
    return ClipboardHistory.entryKey(entry)
  }

  function pruneRemovedImages(previousHistory, nextHistory) {
    var removed = ClipboardHistory.removedImageEntries(previousHistory, nextHistory, root.imageDir)
    if (removed.length === 0) return

    var args = []
    for (var i = 0; i < removed.length; i++)
      args.push(removed[i].path, removed[i].inode)

    // Serialize with capture.sh on the same lock and check the recorded inode
    // so a delayed prune can never unlink a freshly re-captured copy of the
    // same image hash.
    Quickshell.execDetached([
      "bash", "-c",
      "dir=$1; shift\n" +
      "[[ -d $dir ]] || exit 0\n" +
      "(\n" +
      "  flock 9 || exit 0\n" +
      "  while (( $# >= 2 )); do\n" +
      "    path=$1; expected_inode=$2; shift 2\n" +
      "    [[ -f $path && ! -L $path ]] || continue\n" +
      "    if [[ -n $expected_inode && $(stat -c '%i' -- \"$path\" 2>/dev/null) == \"$expected_inode\" ]]; then\n" +
      "      rm -f -- \"$path\"\n" +
      "    fi\n" +
      "  done\n" +
      ") 9>\"$dir/.lock\"\n",
      "omarchy-clipboard-prune",
      root.imageDir
    ].concat(args))
  }

  function loadHistory(raw) {
    if (root.historyLoaded) return
    root.historyLoaded = true

    var loaded = ClipboardHistory.parseHistory(raw)
    var pending = root.pendingEntries
    root.pendingEntries = []

    var next = loaded
    for (var i = 0; i < pending.length; i++)
      next = ClipboardHistory.addEntry(next, pending[i], root.historyLimit)

    root.history = next
    if (pending.length > 0) {
      root.pruneRemovedImages(loaded, next)
      root.saveHistory()
    }
    if (root.opened) root.rebuildDisplay()
  }

  function saveHistory() {
    if (!root.historyLoaded) return
    historyFile.setText(JSON.stringify(ClipboardHistory.trimHistory(root.history, root.historyLimit), null, 2) + "\n")
  }

  // A fresh reader keeps IPC payloads out of command-line arguments and reads
  // this request before the CLI removes its private temporary file.
  function pinClipboardFile(path) {
    historyFile.waitForJob()
    if (!root.historyLoaded) return "not-ready"
    var request = pinRequestComponent.createObject(root, { path: path })
    var entry = ClipboardHistory.parseEntryJson(request.text())
    request.destroy()
    var result = ClipboardHistory.pinEntry(root.history, entry, root.historyLimit)
    return root.finishPin(result)
  }

  function finishPin(result) {
    if (result.status === "limit") {
      root.statusMessageKey = "limit"
      return result.status
    }
    if (result.status !== "pinned" && result.status !== "unpinned" && result.status !== "already-pinned") return result.status
    if (!root.persistHistory(result.history)) return "save-failed"
    if (root.opened) root.rebuildDisplay()
    return result.status
  }

  function persistHistory(nextHistory) {
    // Drain ordinary history writes before confirming a pin. A fresh writer
    // also avoids FileView skipping an identical payload after a failed save.
    historyFile.waitForJob()
    var serialized = JSON.stringify(ClipboardHistory.trimHistory(nextHistory, root.historyLimit), null, 2) + "\n"
    var writer = pinWriterComponent.createObject(root, { path: root.historyPath })
    writer.setText(serialized)
    var saved = writer.savedSuccessfully
    writer.destroy()
    // Check the committed file too: a failed final atomic commit must never
    // leave an in-memory pin looking persistent.
    if (saved) {
      var stored = pinRequestComponent.createObject(root, { path: root.historyPath })
      saved = stored.text() === serialized
      stored.destroy()
    }
    if (!saved) {
      root.statusMessageKey = "saveFailedRetry"
      return false
    }
    // historyFile still caches the text from before this write and skips a
    // save that matches it, so re-read the committed file into its cache.
    historyFile.reload()
    historyFile.waitForJob()

    var previous = root.history
    root.history = nextHistory
    root.pruneRemovedImages(previous, nextHistory)
    root.statusMessageKey = ""
    return true
  }

  function togglePinDisplayIndex(index) {
    historyFile.waitForJob()
    if (index < 0 || index >= displayModel.count) return
    var historyIndex = displayModel.get(index).historyIndex
    var key = ClipboardHistory.entryKey(root.history[historyIndex])
    var result = ClipboardHistory.togglePinnedAt(root.history, historyIndex, root.historyLimit)
    root.finishPin(result)
    // Keep the same entry selected after it moves between the two groups.
    for (var i = 0; i < displayModel.count; i++) {
      if (ClipboardHistory.entryKey(root.history[displayModel.get(i).historyIndex]) === key) {
        root.selectedIndex = i
        break
      }
    }
    root.cursorActive = true
    root.disarmPointer()
    Qt.callLater(function() { keyCatcher.forceActiveFocus() })
  }

  function addClipboardEntry(entry) {
    var normalized = ClipboardHistory.normalizeEntry(entry)
    if (!normalized) return

    if (!root.historyLoaded) {
      root.pendingEntries = root.pendingEntries.concat([normalized])
      return
    }

    var previous = root.history
    var next = ClipboardHistory.addEntry(previous, normalized, root.historyLimit)
    root.history = next
    root.pruneRemovedImages(previous, next)
    root.saveHistory()
    if (root.opened) root.rebuildDisplay()
  }

  function resetEmptyWatchers() {
    root.textWatcherEmpty = false
    root.imageWatcherEmpty = false
  }

  function clearSuppressedPersist() {
    root.suppressedPersistedKey = ""
    suppressPersistTimer.stop()
  }

  function cancelPersist(suppressPending) {
    if (suppressPending && root.expectingPersistedKey !== "") {
      root.suppressedPersistedKey = root.expectingPersistedKey
      suppressPersistTimer.restart()
    } else if (!suppressPending) {
      root.clearSuppressedPersist()
    }
    root.persistableEntry = null
    root.expectingPersistedKey = ""
    root.resetEmptyWatchers()
    if (persistProc.running) persistProc.running = false
  }

  function persistEntry(entry) {
    if (!entry) return

    if (persistProc.running) persistProc.running = false

    if (entry.type === "image") {
      if (!entry.path || !entry.mime) return
      persistProc.activeKey = ClipboardHistory.entryKey(entry)
      persistProc.payload = ""
      persistProc.sendStdin = false
      persistProc.stdinEnabled = false
      persistProc.command = [root.persistScript, "image", entry.mime, entry.path]
      persistProc.running = true
    } else if (entry.type === "text" && entry.text) {
      persistProc.activeKey = ClipboardHistory.entryKey(entry)
      persistProc.payload = JSON.stringify(entry.text)
      persistProc.sendStdin = true
      persistProc.stdinEnabled = true
      persistProc.command = [root.persistScript, "text"]
      persistProc.running = true
    }
  }

  function finishPersist(key, exitCode) {
    if (exitCode !== 0 && key !== "") {
      if (root.expectingPersistedKey === key) root.expectingPersistedKey = ""
      if (root.suppressedPersistedKey === key) root.clearSuppressedPersist()
    }
  }

  function handleWatcherEmpty(source) {
    if (source === "text") root.textWatcherEmpty = true
    else if (source === "image") root.imageWatcherEmpty = true
    else return

    if ((textWatchProc.running && !root.textWatcherEmpty) ||
        (imageWatchProc.running && !root.imageWatcherEmpty)) {
      return
    }

    root.resetEmptyWatchers()
    if (!root.persistableEntry) return

    var entry = root.persistableEntry
    root.persistableEntry = null
    root.expectingPersistedKey = ClipboardHistory.entryKey(entry)
    root.persistEntry(entry)
  }

  function addClipboardJson(line) {
    var raw = String(line || "").trim()
    if (!raw) return

    var parsed
    try { parsed = JSON.parse(raw) } catch (e) { return }
    if (!parsed || typeof parsed !== "object") return

    if (parsed.type === "sensitive" || parsed.type === "clear" || parsed.type === "disarm") {
      root.cancelPersist(true)
      return
    }

    if (parsed.type === "empty") {
      root.handleWatcherEmpty(parsed.source)
      return
    }

    var normalized = ClipboardHistory.normalizeEntry(parsed)
    if (!normalized) {
      root.cancelPersist(true)
      return
    }

    var key = ClipboardHistory.entryKey(normalized)
    if (normalized.type === "text") root.textWatcherEmpty = false
    else if (normalized.type === "image") root.imageWatcherEmpty = false

    if (root.suppressedPersistedKey !== "" && key === root.suppressedPersistedKey) {
      root.clearSuppressedPersist()
      if (normalized.type === "image") root.pruneRemovedImages([normalized], root.history)
      return
    }
    root.clearSuppressedPersist()

    var isPersistedEcho = root.expectingPersistedKey !== "" && key === root.expectingPersistedKey
    root.expectingPersistedKey = ""

    if (isPersistedEcho) {
      if (normalized.type === "text" && root.history.length > 0 && ClipboardHistory.entryKey(root.history[0]) === key) {
        return
      }
    } else {
      if (persistProc.running) persistProc.running = false
      root.persistableEntry = normalized
    }

    root.addClipboardEntry(normalized)
  }

  function requestClearHistory() {
    if (root.history.length === 0) return
    clearConfirm.selectedIndex = 1
    root.clearConfirmOpen = true
  }

  function cancelClearHistory() {
    root.clearConfirmOpen = false
    root.disarmPointer()
    Qt.callLater(function() { keyCatcher.forceActiveFocus() })
  }

  function confirmClearHistory() {
    if (!root.persistHistory(ClipboardHistory.clearHistory())) return
    root.cancelPersist(true)
    root.selectedIndex = 0
    root.cursorActive = false
    root.disarmPointer()
    root.clearConfirmOpen = false
    root.rebuildDisplay()
    Qt.callLater(function() { keyCatcher.forceActiveFocus() })
  }

  function removeDisplayIndex(index) {
    historyFile.waitForJob()
    if (index < 0 || index >= displayModel.count) return

    var row = displayModel.get(index)
    var removed = root.history[row.historyIndex]
    var removedKey = removed ? ClipboardHistory.entryKey(removed) : ""
    if (!root.persistHistory(ClipboardHistory.removeEntryAt(root.history, row.historyIndex))) return
    if (removedKey && ((root.persistableEntry && ClipboardHistory.entryKey(root.persistableEntry) === removedKey) ||
                       root.expectingPersistedKey === removedKey)) {
      root.cancelPersist(root.expectingPersistedKey === removedKey)
    }

    if (displayModel.count <= 1) {
      root.selectedIndex = 0
      root.cursorActive = false
    } else if (root.selectedIndex >= displayModel.count - 1) {
      root.selectedIndex = displayModel.count - 2
    }

    root.disarmPointer()
    root.rebuildDisplay(true)
  }

  function rebuildDisplay(preserveScroll) {
    var savedY = resultList.contentY
    var rows = ClipboardHistory.displayRows(root.history, root.filterText, 50, Commons.I18n.t, Commons.I18n.tn, Commons.I18n.formatNumber)

    displayModel.clear()
    for (var i = 0; i < rows.length; i++) {
      var row = rows[i]
      displayModel.append({
        entryType: row.entryType,
        fullText: row.fullText,
        previewText: row.previewText,
        previewImage: row.previewImage ? Util.fileUrl(row.previewImage) : "",
        path: row.path,
        mime: row.mime,
        pinned: row.pinned,
        historyIndex: row.index
      })
    }

    if (displayModel.count === 0) selectedIndex = 0
    else if (selectedIndex >= displayModel.count) selectedIndex = displayModel.count - 1
    else if (selectedIndex < 0) selectedIndex = 0

    Qt.callLater(function() {
      if (displayModel.count === 0) return
      if (preserveScroll) Util.clampContentY(resultList, savedY)
      resultList.positionViewAtIndex(root.selectedIndex, ListView.Contain)
    })
  }

  // Preview text is composed imperatively, so rebuild it when the
  // language (and with it the string catalog) changes under an open panel.
  Connections {
    target: Commons.I18n
    function onStringsChanged() { if (root.opened) root.rebuildDisplay() }
  }

  function select(delta) {
    if (displayModel.count === 0) return
    root.disarmPointer()
    if (!cursorActive) {
      cursorActive = true
      selectedIndex = delta < 0 ? displayModel.count - 1 : 0
    } else {
      selectedIndex = (selectedIndex + delta + displayModel.count) % displayModel.count
    }
    resultList.positionViewAtIndex(selectedIndex, ListView.Contain)
  }

  function selectAbsolute(index) {
    if (displayModel.count === 0) return
    root.disarmPointer()
    root.cursorActive = true
    root.selectedIndex = Math.max(0, Math.min(index, displayModel.count - 1))
    resultList.positionViewAtIndex(root.selectedIndex, ListView.Contain)
  }

  function setFilter(nextFilter) {
    root.filterText = nextFilter
    root.selectedIndex = 0
    root.cursorActive = true
    root.disarmPointer()
    root.rebuildDisplay()
  }

  function disarmPointer() {
    pointerGate.reset()
  }

  function selectFromPointer(index, item, mouse) {
    if (!pointerGate.moved(item, mouse)) return
    root.cursorActive = true
    root.selectedIndex = index
  }

  function activateIndex(index) {
    if (index < 0 || index >= displayModel.count) return
    var row = displayModel.get(index)
    root.applySelected(row)
  }

  function copyIndex(index) {
    if (index < 0 || index >= displayModel.count) return
    var row = displayModel.get(index)
    root.copySelected(row)
  }

  function openIndex(index) {
    if (index < 0 || index >= displayModel.count) return
    var row = displayModel.get(index)
    root.openSelected(row)
  }

  function applySelected(row) {
    if (!row) return
    root.opened = false
    if (row.entryType === "image") {
      Quickshell.execDetached([root.omarchyPath + "/bin/omarchy-clipboard-paste-file", row.mime, row.path])
    } else if (row.fullText) {
      Quickshell.execDetached([root.omarchyPath + "/bin/omarchy-clipboard-paste-text", "--shift-insert", "--history-index", String(row.historyIndex)])
    }
  }

  function copySelected(row) {
    if (!row) return
    root.opened = false
    if (row.entryType === "image") {
      Quickshell.execDetached([root.omarchyPath + "/bin/omarchy-clipboard-paste-file", "--copy-only", row.mime, row.path])
    } else if (row.fullText) {
      Quickshell.execDetached([root.omarchyPath + "/bin/omarchy-clipboard-paste-text", "--copy-only", "--history-index", String(row.historyIndex)])
    }
  }

  function openSelected(row) {
    if (!row) return
    root.opened = false
    Quickshell.execDetached([root.omarchyPath + "/bin/omarchy-clipboard-open", "--history-index", String(row.historyIndex)])
  }

  Component.onCompleted: initProc.running = true

  ListModel { id: displayModel }

  Component {
    id: pinRequestComponent
    FileView { blockLoading: true; printErrors: false }
  }

  Component {
    id: pinWriterComponent
    FileView {
      preload: false
      atomicWrites: true
      blockWrites: true
      printErrors: false
      property bool savedSuccessfully: false
      onSaved: savedSuccessfully = true
    }
  }

  component PreviewAction: Button {
    foreground: root.foreground
    accent: root.selectedText
    fontFamily: root.fontFamily
    fontSize: Style.font.bodySmall
    iconSize: Style.font.bodySmall
  }

  PointerMoveGate {
    id: pointerGate
    referenceItem: card
  }

  // Sole writer: atomicWrites preserves the 0600 mode prepared by initProc,
  // and omitting watchChanges avoids re-reading and re-parsing history on our
  // own writes or unrelated changes under ~/.local/state/omarchy.
  FileView {
    id: historyFile
    path: root.historyReady ? root.historyPath : ""
    atomicWrites: true
    printErrors: false
    onLoaded: if (root.historyReady) root.loadHistory(text())
    onLoadFailed: if (root.historyReady) root.loadHistory("[]")
    onSaveFailed: root.statusMessageKey = "saveFailed"
  }

  // Prepare the private history file at 0600, reap watchers left behind by a
  // previous shell instance, then load history and start our own watchers.
  // The pdeathsig on the watchers makes the kernel kill them whenever the
  // shell exits, however it exits, so no further lifecycle management.
  Process {
    id: initProc
    command: ["bash", "-c",
      "umask 077\n" +
      "file=$1; dir=$2; sweep=$3; legacy=$4\n" +
      "mkdir -p -- \"$(dirname -- \"$file\")\" || true\n" +
      // History always lived under ~/.local/state before it followed
      // XDG_STATE_HOME; carry it over once instead of starting empty.
      "if [[ ! -e $file && -f $legacy && ! -L $legacy ]]; then mv -- \"$legacy\" \"$file\" || true; fi\n" +
      "if [[ -L $file ]]; then rm -f -- \"$file\"; fi\n" +
      "had_history=0\n" +
      "if [[ -f $file ]]; then chmod 600 -- \"$file\"; had_history=1; elif [[ ! -e $file ]]; then printf '[]\\n' >\"$file\"; fi\n" +
      "pkill -f 'wl-paste .*--watch .*/shell/plugins/clipboard/capture\\.sh' || true\n" +
      "if (( had_history )) && [[ -d $dir ]]; then \"$sweep\" \"$file\" \"$dir\" || true; fi\n",
      "omarchy-clipboard-init", root.historyPath, root.imageDir, root.sweepScript,
      Quickshell.env("HOME") + "/.local/state/omarchy/clipboard-history.json"]
    onExited: {
      root.historyReady = true
      currentProc.running = true
      textWatchProc.running = true
      imageWatchProc.running = true
    }
  }

  Process {
    id: currentProc
    command: [root.captureScript]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.addClipboardJson(text)
    }
  }

  Process {
    id: textWatchProc
    command: ["setpriv", "--pdeathsig", "TERM", "wl-paste", "--type", "text", "--watch", root.captureScript, "text"]
    onExited: {
      root.textWatcherEmpty = false
      watchRestartTimer.restart()
    }
    stdout: SplitParser {
      onRead: function(data) { root.addClipboardJson(data) }
    }
  }

  Process {
    id: imageWatchProc
    command: ["setpriv", "--pdeathsig", "TERM", "wl-paste", "--type", "image/png", "--watch", root.captureScript, "image/png"]
    onExited: {
      root.imageWatcherEmpty = false
      watchRestartTimer.restart()
    }
    stdout: SplitParser {
      onRead: function(data) { root.addClipboardJson(data) }
    }
  }

  // Re-offers the dropped selection via persist.sh after the source app exits,
  // only when the live Wayland clipboard is still empty. Managing both text
  // and image restores here lets deletion or a newer copy cancel an in-flight
  // restore.
  Process {
    id: persistProc
    property string activeKey: ""
    property string payload: ""
    property bool sendStdin: false
    onStarted: {
      if (sendStdin) {
        write(payload)
        payload = ""
        sendStdin = false
        stdinEnabled = false
      }
    }
    onExited: function(exitCode) {
      var key = activeKey
      activeKey = ""
      root.finishPersist(key, exitCode)
    }
  }

  Timer {
    id: suppressPersistTimer
    interval: 500
    repeat: false
    onTriggered: root.suppressedPersistedKey = ""
  }

  // A watcher that dies takes clipboard history with it, silently: copying still
  // works, the picker still opens, and the old entries are all still there, so
  // nothing recorded until the next shell reload. Bring it back instead.
  Timer {
    id: watchRestartTimer
    interval: 1000
    repeat: false
    onTriggered: {
      if (!textWatchProc.running) textWatchProc.running = true
      if (!imageWatchProc.running) imageWatchProc.running = true
    }
  }

  OverlayWindow {
    id: panel
    shown: root.opened
    WlrLayershell.namespace: "omarchy-clipboard"

    Rectangle {
      anchors.fill: parent
      color: root.scrim
    }

    MouseArea {
      anchors.fill: parent
      onClicked: root.close()
    }

    BorderSurface {
      id: card
      objectName: "clipboardCard"
      width: root.cardWidth
      height: root.cardHeight
      radius: root.cornerRadius
      anchors.centerIn: parent
      color: root.background
      borderSpec: root.borderSpec
      padding: root.contentMargin

      MouseArea { anchors.fill: parent; onClicked: {} }

      Item {
        id: keyCatcher
        objectName: "clipboardKeyCatcher"
        anchors.fill: parent
        z: root.clearConfirmOpen ? 20 : 0
        focus: true

        Keys.priority: Keys.BeforeItem
        Keys.onPressed: function(event) {
          if (root.clearConfirmOpen) {
            if (clearConfirm.handleKey(event)) event.accepted = true
            return
          }

          if (event.key === Qt.Key_Escape) {
            if (root.filterText) root.setFilter("")
            else root.close()
            event.accepted = true
          } else if (event.key === Qt.Key_P && event.modifiers === Qt.ControlModifier) {
            root.togglePinDisplayIndex(root.selectedIndex)
            event.accepted = true
          } else if (Util.editsFilter(event, root.filterText)) {
            root.setFilter(Util.editedFilter(event, root.filterText))
            event.accepted = true
          } else if (event.key === Qt.Key_Delete) {
            if (event.modifiers & Qt.ShiftModifier) root.requestClearHistory()
            else root.removeDisplayIndex(root.selectedIndex)
            event.accepted = true
          } else if (event.key === Qt.Key_Up) {
            root.select(-1)
            event.accepted = true
          } else if (event.key === Qt.Key_Down) {
            root.select(1)
            event.accepted = true
          } else if (event.key === Qt.Key_PageUp) {
            root.select(-6)
            event.accepted = true
          } else if (event.key === Qt.Key_PageDown) {
            root.select(6)
            event.accepted = true
          } else if (event.key === Qt.Key_Home) {
            root.selectAbsolute(0)
            event.accepted = true
          } else if (event.key === Qt.Key_End) {
            root.selectAbsolute(displayModel.count - 1)
            event.accepted = true
          } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
            if (root.cursorActive && (event.modifiers & Qt.AltModifier)) root.openIndex(root.selectedIndex)
            else if (root.cursorActive && (event.modifiers & Qt.ShiftModifier)) root.copyIndex(root.selectedIndex)
            else if (root.cursorActive) root.activateIndex(root.selectedIndex)
            else if (displayModel.count > 0) root.cursorActive = true
            event.accepted = true
          } else if (event.text && event.text.length === 1 && event.text.charCodeAt(0) >= 32 && event.text.charCodeAt(0) !== 127) {
            root.setFilter(root.filterText + event.text)
            event.accepted = true
          }
        }

        ConfirmDialog {
          id: clearConfirm

          anchors.fill: parent
          opened: root.clearConfirmOpen
          z: 10
          message: Commons.I18n.t("clipboard.deleteHistory")
          confirmText: Commons.I18n.t("common.delete")
          background: root.background
          foreground: root.foreground
          scrim: root.scrim
          selectedBackground: root.selectedBackground
          selectedText: root.selectedText
          fontFamily: root.fontFamily
          cornerRadius: root.cornerRadius
          onCanceled: root.cancelClearHistory()
          onConfirmed: root.confirmClearHistory()
        }
      }

      Column {
        anchors.fill: parent
        anchors.topMargin: card.contentTopInset
        anchors.rightMargin: card.contentRightInset
        anchors.bottomMargin: card.contentBottomInset
        anchors.leftMargin: card.contentLeftInset
        spacing: root.contentSpacing

        Rectangle {
          width: parent.width
          height: root.headerHeight
          radius: root.cornerRadius
          color: "transparent"

          Text {
            textFormat: Text.PlainText
            anchors.left: parent.left
            anchors.right: pinCounter.left
            anchors.rightMargin: Style.spacing.md
            anchors.verticalCenter: parent.verticalCenter
            text: root.filterText || Commons.I18n.t("clipboard.search")
            color: root.foreground
            opacity: root.filterText ? 1 : 0.58
            font.family: root.fontFamily
            font.pixelSize: Style.font.heading
            elide: Text.ElideRight
          }

          Text {
            id: pinCounter
            textFormat: Text.PlainText
            anchors.right: clearHistoryButton.visible ? clearHistoryButton.left : parent.right
            anchors.rightMargin: clearHistoryButton.visible ? Style.spacing.sm : 0
            anchors.verticalCenter: parent.verticalCenter
            text: Commons.I18n.t("clipboard.pinCount").arg(Commons.I18n.formatNumber(root.pinCount)).arg(Commons.I18n.formatNumber(ClipboardHistory.pinLimit))
            color: root.foreground
            opacity: 0.58
            font.family: root.fontFamily
            font.pixelSize: Style.font.caption
          }

          PanelActionButton {
            id: clearHistoryButton
            visible: root.history.length > 0
            enabled: !root.clearConfirmOpen
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            iconText: "󰆴"
            tooltipText: Commons.I18n.t("clipboard.clearHistory")
            foreground: Util.alpha(root.foreground, 0.55)
            hoverColor: Commons.Color.urgent
            fontFamily: root.fontFamily
            onClicked: root.requestClearHistory()
          }
        }

        Item {
          width: parent.width
          height: parent.height - root.headerHeight - root.footerHeight - root.contentSpacing * 2

          Row {
            anchors.fill: parent
            spacing: 0

            Item {
              width: parent.width / 2
              height: parent.height
              clip: true

              ListView {
                id: resultList
                objectName: "clipboardResults"
                anchors.fill: parent
                anchors.rightMargin: root.contentMargin
                model: displayModel
                clip: true
                spacing: Style.space(4)
                boundsBehavior: Flickable.StopAtBounds

                WheelHandler {
                  acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
                  target: null
                  onWheel: function(event) { Util.wheelScroll(resultList, event, root.rowHeight * 3) }
                }

                delegate: Rectangle {
                  id: row
                  required property int index
                  required property string entryType
                  required property string previewText
                  required property string fullText
                  required property string previewImage
                  required property bool pinned

                  readonly property bool hasCursor: root.cursorActive && index === root.selectedIndex

                  width: ListView.view.width
                  height: root.rowHeight
                  radius: root.cornerRadius
                  color: hasCursor ? root.selectedBackground : "transparent"

                  HoverHandler { id: rowHover }

                  // Declared below the pin control so the pin button sits on
                  // top: its clicks never fall through to paste the entry.
                  MouseArea {
                    anchors.fill: parent
                    anchors.rightMargin: Style.space(66)
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onPositionChanged: function(mouse) {
                      root.selectFromPointer(row.index, row, mouse)
                    }
                    onClicked: {
                      root.cursorActive = true
                      root.selectedIndex = row.index
                      root.activateIndex(row.index)
                    }
                  }

                  Row {
                    anchors.fill: parent
                    anchors.leftMargin: Style.space(12)
                    anchors.rightMargin: deleteButton.width + Style.space(14)
                    anchors.topMargin: Style.space(8)
                    anchors.bottomMargin: Style.space(8)
                    spacing: Style.space(10)

                    SizedImage {
                      visible: parent.parent.previewImage.length > 0
                      width: visible ? parent.height : 0
                      height: parent.height
                      url: parent.parent.previewImage
                      asynchronous: true
                      smooth: true
                    }

                    Text {
                      textFormat: Text.PlainText
                      width: parent.width - Style.space(54) - parent.spacing - (parent.parent.previewImage.length > 0 ? parent.height + parent.spacing : 0)
                      height: parent.height
                      text: parent.parent.previewText
                      color: parent.parent.hasCursor ? root.selectedText : root.foreground
                      font.family: root.fontFamily
                      font.pixelSize: Style.font.title
                      opacity: parent.parent.entryType === "image" || parent.parent.entryType === "file" ? 0.72 : 1.0
                      elide: Text.ElideRight
                      wrapMode: Text.NoWrap
                      verticalAlignment: Text.AlignVCenter
                    }

                    Item {
                      width: Style.space(54)
                      height: parent.height

                      Text {
                        textFormat: Text.PlainText
                        anchors.centerIn: parent
                        text: row.pinned ? Commons.I18n.t("clipboard.unpin") : Commons.I18n.t("clipboard.pin")
                        color: row.hasCursor ? root.selectedText : root.foreground
                        opacity: row.pinned || pinMouse.containsMouse ? 1 : 0.5
                        font.family: root.fontFamily
                        font.pixelSize: Style.font.caption
                      }

                      MouseArea {
                        id: pinMouse
                        objectName: "clipboardPinButton"
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.togglePinDisplayIndex(row.index)
                      }
                    }
                  }

                  PanelActionButton {
                    id: deleteButton
                    visible: row.hasCursor && rowHover.hovered && !root.clearConfirmOpen
                    anchors.right: parent.right
                    anchors.rightMargin: Style.space(8)
                    anchors.verticalCenter: parent.verticalCenter
                    iconText: "✕"
                    tooltipText: Commons.I18n.t("common.delete")
                    foreground: Util.alpha(root.selectedText, 0.55)
                    hoverColor: Commons.Color.urgent
                    fontFamily: root.fontFamily
                    fontSize: Style.font.body
                    onClicked: root.removeDisplayIndex(row.index)
                  }
                }
              }
            }

            Item {
              id: previewPane
              width: parent.width / 2
              height: parent.height
              clip: true

              property var activeRow: displayModel.count > 0 && root.selectedIndex >= 0 && root.selectedIndex < displayModel.count ? displayModel.get(root.selectedIndex) : null
              readonly property bool hasPreviewImage: activeRow !== null && activeRow.previewImage.length > 0

              Rectangle {
                visible: displayModel.count > 0
                anchors.left: parent.left
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                width: Style.normalBorderWidth
                color: Util.alpha(root.border, 0.28)
              }

              Flickable {
                id: previewFlick
                visible: previewPane.activeRow !== null && !previewPane.hasPreviewImage
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.bottom: previewActions.top
                anchors.leftMargin: root.contentMargin
                anchors.bottomMargin: Style.spacing.md
                clip: true
                boundsBehavior: Flickable.StopAtBounds
                contentWidth: width
                contentHeight: previewTextItem.implicitHeight

                WheelHandler {
                  acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
                  target: null
                  onWheel: function(event) { Util.wheelScroll(previewFlick, event, Style.font.title * 4) }
                }

                Text {
                  id: previewTextItem
                  textFormat: Text.PlainText
                  width: previewFlick.width
                  text: previewPane.activeRow ? previewPane.activeRow.fullText : ""
                  color: root.foreground
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.title
                  wrapMode: Text.WrapAnywhere
                  onTextChanged: previewFlick.contentY = 0
                }
              }

              SizedImage {
                visible: previewPane.hasPreviewImage
                anchors.fill: previewFlick
                url: previewPane.activeRow ? previewPane.activeRow.previewImage : ""
                verticalAlignment: Image.AlignTop
                asynchronous: true
                smooth: true
              }

              Row {
                id: previewActions
                visible: previewPane.activeRow !== null
                enabled: !root.clearConfirmOpen
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                spacing: Style.spacing.sm

                PreviewAction {
                  iconText: "󰆏"
                  text: Commons.I18n.t("common.copy")
                  onClicked: root.copyIndex(root.selectedIndex)
                }

                PreviewAction {
                  iconText: "󰏌"
                  text: Commons.I18n.t("common.open")
                  onClicked: root.openIndex(root.selectedIndex)
                }
              }
            }
          }

          Column {
            anchors.centerIn: parent
            width: parent.width - 2 * root.contentMargin
            spacing: Style.space(8)
            visible: displayModel.count === 0

            Text {
              text: "󰅌"
              color: root.selectedText
              opacity: 0.8
              font.family: root.fontFamily
              font.pixelSize: Style.font.displayLarge
              horizontalAlignment: Text.AlignHCenter
              anchors.horizontalCenter: parent.horizontalCenter
            }

            Text {
              textFormat: Text.PlainText
              text: root.history.length === 0 ? Commons.I18n.t("clipboard.empty") : Commons.I18n.t("common.noMatchesFor").arg(root.filterText)
              color: root.foreground
              opacity: 0.7
              font.family: root.fontFamily
              font.pixelSize: Style.font.title
              horizontalAlignment: Text.AlignHCenter
              width: parent.width
              elide: Text.ElideRight
            }
          }
        }

        Text {
          objectName: "clipboardFooterMessage"
          textFormat: Text.PlainText
          width: parent.width
          height: root.footerHeight
          text: {
            if (root.statusMessageKey === "limit") return Commons.I18n.t("clipboard.pinLimit").arg(Commons.I18n.formatNumber(ClipboardHistory.pinLimit))
            if (root.statusMessageKey === "saveFailedRetry") return Commons.I18n.t("clipboard.saveFailedRetry")
            if (root.statusMessageKey === "saveFailed") return Commons.I18n.t("clipboard.saveFailed")
            return Commons.I18n.t("clipboard.pinShortcut")
          }
          color: root.foreground
          opacity: root.statusMessageKey ? 1 : 0.58
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
          maximumLineCount: 2
          wrapMode: Text.Wrap
          elide: Text.ElideRight
        }
      }
    }
  }
}
