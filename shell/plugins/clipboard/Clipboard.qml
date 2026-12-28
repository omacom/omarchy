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
  property var persistableEntry: null
  property string expectingPersistedKey: ""
  property bool textWatcherEmpty: false
  property bool imageWatcherEmpty: false

  property var shell: null

  // The `clipboard` section of shell.json, read live: `history` is "disk" (the
  // default) or "memory", and `expireMinutes` how long an entry stays after it
  // was copied (unset: never on disk, 60 in memory; 0: never). A clone gets
  // the section from its scoped shell as clipboardConfig.
  readonly property var clipboardConfig: root.shell && root.shell.shellConfig && Util.isPlainObject(root.shell.shellConfig.clipboard)
    ? root.shell.shellConfig.clipboard
    : (root.shell && Util.isPlainObject(root.shell.clipboardConfig) ? root.shell.clipboardConfig : ({}))
  readonly property bool configuredInMemory: ClipboardHistory.historyInMemory(root.clipboardConfig)
  // shell.json does not parse, and so reads as defaults. A clone never sees
  // this: plugins are enabled in shell.json, so the built-in replaces it.
  readonly property bool configUnreadable: !!(root.shell && root.shell.userConfigUnreadable)
  // Where the history is kept now: set from configuredInMemory when the history
  // starts, and after that only through modeSwitchTimer, so a shell.json that
  // reads as defaults for a moment (being rewritten, or unparseable) never
  // moves a history kept in memory to disk.
  property bool historyInMemory: false
  property bool historyStarted: false
  // The default follows where the history is now, not a config that may be
  // held back by modeSwitchTimer.
  readonly property real expireMs: ClipboardHistory.expireMinutes({
    history: root.historyInMemory ? "memory" : "disk",
    expireMinutes: root.clipboardConfig.expireMinutes
  }) * 60000

  readonly property string diskHistoryPath: Quickshell.env("HOME") + "/.local/state/omarchy/clipboard-history.json"
  readonly property string diskImageDir: (Quickshell.env("XDG_STATE_HOME") || (Quickshell.env("HOME") + "/.local/state")) + "/omarchy/clipboard-images"
  // In memory, the history lives in the session's runtime directory, a tmpfs
  // that logind removes with the last session; with none, no history is kept.
  readonly property string memoryDir: {
    var dir = Quickshell.env("XDG_RUNTIME_DIR") || ""
    return dir.charAt(0) === "/" ? dir + "/omarchy/clipboard" : ""
  }
  readonly property string memoryHistoryPath: root.memoryDir ? root.memoryDir + "/history.json" : ""
  readonly property string memoryImageDir: root.memoryDir ? root.memoryDir + "/images" : ""
  property string historyPath: root.historyInMemory ? root.memoryHistoryPath : root.diskHistoryPath
  readonly property string imageDir: root.historyInMemory ? root.memoryImageDir : root.diskImageDir
  property string captureScript: root.omarchyPath + "/shell/plugins/clipboard/capture.sh"
  property string initScript: root.omarchyPath + "/shell/plugins/clipboard/init.sh"
  property string clearExpiredScript: root.omarchyPath + "/shell/plugins/clipboard/clear-expired.sh"
  // The history file initProc last prepared; a mode switch while it ran is
  // picked up once it exits.
  property string preparedHistoryPath: ""
  // The file historyFile reads and writes: set only once initProc has prepared
  // it, so a mode switch never reads the new place before the history is there.
  property string loadedHistoryPath: ""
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

  function open(payloadJson) {
    // The expiry timer does not count time spent suspended.
    root.expireHistory()
    root.opened = true
    root.filterText = ""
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
      next = ClipboardHistory.addEntry(next, pending[i].entry, root.historyLimit, undefined, pending[i].reReport)

    root.history = next
    if (pending.length > 0) {
      root.pruneRemovedImages(loaded, next)
      root.saveHistory()
    }
    if (root.opened) root.rebuildDisplay()
  }

  function saveHistory() {
    if (!root.historyLoaded || !root.loadedHistoryPath) return
    historyFile.setText(JSON.stringify(root.history.slice(0, root.historyLimit), null, 2) + "\n")
  }

  // reReport: the selection is reported again, not copied again (see addEntry).
  function addClipboardEntry(entry, reReport) {
    var normalized = ClipboardHistory.normalizeEntry(entry)
    if (!normalized) return

    if (!root.historyLoaded) {
      root.pendingEntries = root.pendingEntries.concat([{ entry: normalized, reReport: !!reReport }])
      return
    }

    var previous = root.history
    var next = ClipboardHistory.addEntry(previous, normalized, root.historyLimit, root.expireMs > 0 ? Date.now() : undefined, !!reReport)
    root.history = next
    root.pruneRemovedImages(previous, next)
    root.saveHistory()
    if (root.opened) root.rebuildDisplay()
  }

  function inHistory(key) {
    return root.history.some(function(entry) { return ClipboardHistory.entryKey(entry) === key })
  }

  // Text goes over stdin as JSON so it stays out of argv and keeps its NUL bytes.
  function persistEntry(entry) {
    var isText = entry.type === "text"
    root.expectingPersistedKey = ClipboardHistory.entryKey(entry)
    persistProc.payload = isText ? JSON.stringify(entry.text) : ""
    persistProc.stdinEnabled = isText
    persistProc.command = isText ? [root.persistScript, "text"] : [root.persistScript, "image", entry.mime, entry.path]
    persistProc.running = true
  }

  function handleWatcherEmpty(source) {
    if (source === "text") root.textWatcherEmpty = true
    else if (source === "image") root.imageWatcherEmpty = true
    else return

    if ((textWatchProc.running && !root.textWatcherEmpty) ||
        (imageWatchProc.running && !root.imageWatcherEmpty)) {
      return
    }

    root.textWatcherEmpty = false
    root.imageWatcherEmpty = false

    // An entry deleted since it was copied is not brought back by its app closing,
    // and a restore cannot start while one is running, so it must not expect an echo.
    var entry = root.persistableEntry
    root.persistableEntry = null
    if (entry && !persistProc.running && root.inHistory(ClipboardHistory.entryKey(entry))) root.persistEntry(entry)
  }

  // reReport: a snapshot of the selection at start, not a copy (see addEntry).
  function addClipboardJson(line, reReport) {
    var raw = String(line || "").trim()
    if (!raw) return

    var parsed
    try { parsed = JSON.parse(raw) } catch (e) { return }
    if (!parsed || typeof parsed !== "object") return

    if (parsed.type === "empty") {
      root.handleWatcherEmpty(parsed.source)
      return
    }

    // A sensitive, blank or failed copy is not an entry, and leaves nothing to restore.
    var normalized = ClipboardHistory.normalizeEntry(parsed)
    if (!normalized) {
      root.persistableEntry = null
      return
    }

    var key = ClipboardHistory.entryKey(normalized)
    if (normalized.type === "text") root.textWatcherEmpty = false
    else if (normalized.type === "image") root.imageWatcherEmpty = false

    // Our own wl-copy comes back through the watchers: it must not re-arm, and an
    // entry deleted while its restore was in flight must not come back into history.
    var isPersistedEcho = key === root.expectingPersistedKey
    root.expectingPersistedKey = ""

    if (!isPersistedEcho) {
      root.persistableEntry = normalized
    } else if (!root.inHistory(key)) {
      root.pruneRemovedImages([normalized], root.history)
      return
    }

    root.addClipboardEntry(normalized, isPersistedEcho || reReport)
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
    var previous = root.history
    root.history = ClipboardHistory.clearHistory()
    root.pruneRemovedImages(previous, root.history)
    root.saveHistory()
    root.selectedIndex = 0
    root.cursorActive = false
    root.disarmPointer()
    root.clearConfirmOpen = false
    root.rebuildDisplay()
    Qt.callLater(function() { keyCatcher.forceActiveFocus() })
  }

  function removeDisplayIndex(index) {
    if (index < 0 || index >= displayModel.count) return

    var row = displayModel.get(index)
    var previous = root.history
    root.history = ClipboardHistory.removeEntryAt(previous, row.historyIndex)
    root.pruneRemovedImages(previous, root.history)
    root.saveHistory()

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
      Quickshell.execDetached([root.omarchyPath + "/bin/omarchy-clipboard-paste-text", "--shift-insert"].concat(root.historyFileArgs(), ["--history-index", String(row.historyIndex)]))
    }
  }

  function copySelected(row) {
    if (!row) return
    root.opened = false
    if (row.entryType === "image") {
      Quickshell.execDetached([root.omarchyPath + "/bin/omarchy-clipboard-paste-file", "--copy-only", row.mime, row.path])
    } else if (row.fullText) {
      Quickshell.execDetached([root.omarchyPath + "/bin/omarchy-clipboard-paste-text", "--copy-only"].concat(root.historyFileArgs(), ["--history-index", String(row.historyIndex)]))
    }
  }

  function sendSelected(row) {
    if (!row || row.entryType === "file" || sendProc.running) return
    var entry = root.history[row.historyIndex]
    if (!entry) return
    var command = [root.omarchyPath + "/bin/omarchy-clipboard-send"]
    if (row.entryType === "image") {
      command.push("image", row.mime, row.path)
    } else {
      command.push("text")
      sendProc.payload = entry.text
      sendProc.stdinEnabled = true
    }
    root.close()
    sendProc.command = command
    sendProc.running = true
  }

  function openSelected(row) {
    if (!row) return
    root.opened = false
    Util.execArgv([root.omarchyPath + "/bin/omarchy-clipboard-open"].concat(root.historyFileArgs(), ["--history-index", String(row.historyIndex)]))
  }

  // The helpers read the history on disk unless told otherwise.
  function historyFileArgs() {
    return root.historyInMemory ? ["--history-file", root.historyPath] : []
  }

  // The history starts once the shell has handed over its config (the Loader
  // sets `shell` after creating the plugin), so it is prepared where shell.json
  // says from the first run. Without a shell, it starts on the defaults.
  // While shell.json is unreadable, its defaults say nothing about where the
  // history belongs: it starts where one already is, in memory if neither has
  // one, and moves nothing until shell.json reads again.
  function beginHistory() {
    if (root.historyStarted || locateProc.running) return
    shellWaitTimer.stop()
    if (root.configUnreadable) {
      locateProc.command = ["bash", "-c", "if [[ -n $1 && -f $1 ]]; then echo memory; elif [[ -f $2 ]]; then echo disk; else echo memory; fi",
        "locate", root.memoryHistoryPath, root.diskHistoryPath]
      locateProc.running = true
      return
    }
    root.historyStarted = true
    root.historyInMemory = root.configuredInMemory
    root.startHistory()
  }

  Process {
    id: locateProc
    stdout: StdioCollector { id: locateOutput }
    onExited: {
      root.historyStarted = true
      root.historyInMemory = locateOutput.text.trim() !== "disk"
      root.startHistory(true)
    }
  }

  onShellChanged: if (root.shell) Qt.callLater(root.beginHistory)

  Timer {
    id: shellWaitTimer
    interval: 5000
    repeat: false
    onTriggered: root.beginHistory()
  }

  // keepOther: prepare only this place, and leave a history in the other alone.
  function startHistory(keepOther) {
    if (initProc.running) return
    root.historyReady = false
    root.historyLoaded = false
    root.loadedHistoryPath = ""
    // Watchers started for the other place would keep saving images there.
    textWatchProc.running = false
    imageWatchProc.running = false
    root.preparedHistoryPath = root.historyPath
    initProc.command = [root.initScript, root.historyPath, root.imageDir, root.sweepScript].concat(keepOther ? [] : [
      root.historyInMemory ? root.diskHistoryPath : root.memoryHistoryPath,
      root.historyInMemory ? root.diskImageDir : root.memoryImageDir])
    initProc.running = true
  }

  // A switch between disk and memory reloads the history from its new place:
  // initProc moves it there, and captures made meanwhile queue until it loads.
  // Every reload of shell.json is checked, not just a change of mode, so a mode
  // held while the file was unreadable is applied once it reads again.
  onClipboardConfigChanged: modeSwitchTimer.restart()
  onConfigUnreadableChanged: modeSwitchTimer.restart()

  Timer {
    id: modeSwitchTimer
    interval: 1000
    repeat: false
    onTriggered: {
      if (root.configUnreadable) return
      if (!root.historyStarted || root.historyInMemory === root.configuredInMemory) return
      root.historyInMemory = root.configuredInMemory
      root.startHistory()
    }
  }

  // Drops what is older than expireMs and wakes up when the next entry is due;
  // nothing runs while expiry is off or the history is empty.
  function expireHistory() {
    if (!root.historyLoaded || !(root.expireMs > 0)) {
      expiryTimer.stop()
      return
    }
    var now = Date.now()
    var previous = root.history
    var next = ClipboardHistory.unexpiredEntries(previous, now, root.expireMs)
    var changed = next.length !== previous.length
    for (var i = 0; !changed && i < next.length; i++) changed = next[i] !== previous[i]
    if (changed) {
      root.history = next
      root.pruneRemovedImages(previous, next)
      root.saveHistory()
      if (root.persistableEntry && !root.inHistory(ClipboardHistory.entryKey(root.persistableEntry)))
        root.persistableEntry = null
      root.clearExpiredSelection(ClipboardHistory.removedTexts(previous, next))
      if (root.opened) root.rebuildDisplay()
    }
    var delay = ClipboardHistory.nextExpiryDelay(root.history, now, root.expireMs)
    if (delay < 0) {
      expiryTimer.stop()
    } else {
      expiryTimer.interval = Math.min(delay + 50, 2147483647)
      expiryTimer.restart()
    }
  }

  // An application may keep offering an expired text long after it left the
  // history, so the live clipboard is emptied when it still holds one.
  function clearExpiredSelection(texts) {
    if (texts.length === 0) return
    clearExpiredComponent.createObject(root, { payload: JSON.stringify(texts), running: true })
  }

  Component {
    id: clearExpiredComponent

    Process {
      required property string payload
      command: [root.clearExpiredScript]
      stdinEnabled: true
      onStarted: {
        write(payload)
        payload = ""
        stdinEnabled = false
      }
      onExited: destroy()
    }
  }

  onHistoryChanged: Qt.callLater(root.expireHistory)
  onExpireMsChanged: Qt.callLater(root.expireHistory)

  Timer {
    id: expiryTimer
    repeat: false
    onTriggered: root.expireHistory()
  }

  Component.onCompleted: if (root.shell) Qt.callLater(root.beginHistory); else shellWaitTimer.start()

  ListModel { id: displayModel }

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
  // own writes or unrelated changes beside it.
  FileView {
    id: historyFile
    path: root.loadedHistoryPath
    atomicWrites: true
    printErrors: false
    onLoaded: if (root.historyReady && path === root.loadedHistoryPath) root.loadHistory(text())
    onLoadFailed: if (root.historyReady && path === root.loadedHistoryPath) root.loadHistory("[]")
  }

  // init.sh prepares the private history file at 0600 where it is kept, moves
  // a history from the other mode's place, and reaps watchers left behind by a
  // previous shell instance; then load history and start our own watchers.
  // The pdeathsig on the watchers makes the kernel kill them whenever the
  // shell exits, however it exits, so no further lifecycle management.
  Process {
    id: initProc
    onExited: function(exitCode) {
      if (root.preparedHistoryPath !== root.historyPath) {
        Qt.callLater(root.startHistory)
        return
      }
      root.historyReady = true
      // A move init.sh could not finish (a full disk or tmpfs) left the history
      // where it was. Recording here would start a second one, which the next
      // move would overwrite, so nothing is recorded until the next start.
      if (exitCode === 3) {
        console.warn("clipboard: could not move the history to " + root.historyPath + "; it was left where it was, and nothing is recorded until the shell restarts")
        root.loadedHistoryPath = ""
        root.loadHistory("[]")
        return
      }
      root.loadedHistoryPath = root.historyPath
      // In memory with no runtime directory, nothing is recorded.
      if (!root.historyPath) {
        console.warn("clipboard: history is set to memory but XDG_RUNTIME_DIR is not an absolute path; keeping no history, and leaving any on disk as it is")
        root.loadHistory("[]")
        return
      }
      currentProc.running = true
      textWatchProc.running = true
      imageWatchProc.running = true
    }
  }

  Process {
    id: currentProc
    command: [root.captureScript]
    environment: ({ OMARCHY_CLIPBOARD_IMAGE_DIR: root.imageDir })
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.addClipboardJson(text, true)
    }
  }

  Process {
    id: textWatchProc
    // wl-paste --watch reports the current selection as soon as it starts.
    property bool fresh: false
    onStarted: fresh = true
    command: ["setpriv", "--pdeathsig", "TERM", "wl-paste", "--type", "text", "--watch", root.captureScript, "text"]
    environment: ({ OMARCHY_CLIPBOARD_IMAGE_DIR: root.imageDir })
    onExited: {
      root.textWatcherEmpty = false
      watchRestartTimer.restart()
    }
    stdout: SplitParser {
      onRead: function(data) {
        var fresh = textWatchProc.fresh
        textWatchProc.fresh = false
        root.addClipboardJson(data, fresh)
      }
    }
  }

  Process {
    id: imageWatchProc
    // wl-paste --watch reports the current selection as soon as it starts.
    property bool fresh: false
    onStarted: fresh = true
    command: ["setpriv", "--pdeathsig", "TERM", "wl-paste", "--type", "image/png", "--watch", root.captureScript, "image/png"]
    environment: ({ OMARCHY_CLIPBOARD_IMAGE_DIR: root.imageDir })
    onExited: {
      root.imageWatcherEmpty = false
      watchRestartTimer.restart()
    }
    stdout: SplitParser {
      onRead: function(data) {
        var fresh = imageWatchProc.fresh
        imageWatchProc.fresh = false
        root.addClipboardJson(data, fresh)
      }
    }
  }

  Process {
    id: sendProc
    property string payload: ""
    onStarted: {
      if (stdinEnabled) {
        write(payload)
        payload = ""
        stdinEnabled = false
      }
    }
  }

  // Re-offers the dropped selection via persist.sh after the source app exits,
  // only when the live Wayland clipboard is still empty. A restore that was
  // skipped or failed has no echo to wait for.
  Process {
    id: persistProc
    property string payload: ""
    onStarted: {
      if (stdinEnabled) {
        write(payload)
        payload = ""
        stdinEnabled = false
      }
    }
    onExited: function(exitCode) { if (exitCode !== 0) root.expectingPersistedKey = "" }
  }

  // A watcher that dies takes clipboard history with it, silently: copying still
  // works, the picker still opens, and the old entries are all still there, so
  // nothing recorded until the next shell reload. Bring it back instead.
  Timer {
    id: watchRestartTimer
    interval: 1000
    repeat: false
    onTriggered: {
      // While initProc runs (a switch between disk and memory) it starts them
      // itself; with no history loaded (no runtime directory, or a move that
      // failed), they stay off.
      if (!root.historyReady || !root.loadedHistoryPath) return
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
      shadowSection: "menu"
      width: root.cardWidth
      height: root.cardHeight
      radius: root.cornerRadius
      anchors.centerIn: parent
      color: root.background
      fillGradient: Commons.Color.menu.backgroundGradient
      texture: Border.texture("menu")
      borderSpec: root.borderSpec
      padding: root.contentMargin

      MouseArea { anchors.fill: parent; onClicked: {} }

      Item {
        id: keyCatcher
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
            if ((event.modifiers & ~Qt.KeypadModifier) === Qt.ControlModifier) {
              if (root.cursorActive && root.selectedIndex < displayModel.count) root.sendSelected(displayModel.get(root.selectedIndex))
            } else if (root.cursorActive && (event.modifiers & Qt.AltModifier)) root.openIndex(root.selectedIndex)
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

        CornerRectangle {
          width: parent.width
          height: root.headerHeight
          radius: root.cornerRadius
          color: "transparent"

          Text {
            textFormat: Text.PlainText
            anchors.left: parent.left
            anchors.right: clearHistoryButton.left
            anchors.rightMargin: Style.spacing.sm
            anchors.verticalCenter: parent.verticalCenter
            text: root.filterText || Commons.I18n.t("clipboard.search")
            color: root.foreground
            opacity: root.filterText ? 1 : 0.58
            font.family: root.fontFamily
            font.pixelSize: Style.font.heading
            elide: Text.ElideRight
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
          height: parent.height - root.headerHeight - root.contentSpacing

          Row {
            anchors.fill: parent
            spacing: 0

            Item {
              width: parent.width / 2
              height: parent.height
              clip: true

              ListView {
                id: resultList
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

                delegate: CornerRectangle {
                  id: row
                  required property int index
                  required property string entryType
                  required property string previewText
                  required property string fullText
                  required property string previewImage

                  readonly property bool hasCursor: root.cursorActive && index === root.selectedIndex

                  width: ListView.view.width
                  height: root.rowHeight
                  radius: root.cornerRadius
                  color: hasCursor ? root.selectedBackground : "transparent"
                  fillGradient: hasCursor ? Commons.Color.menu.selectedBackgroundGradient : null

                  HoverHandler { id: rowHover }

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
                      width: parent.width - (parent.parent.previewImage.length > 0 ? parent.height + parent.spacing : 0)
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
                  }

                  MouseArea {
                    anchors.fill: parent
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

                PreviewAction {
                  id: sendAction
                  visible: previewPane.activeRow !== null && previewPane.activeRow.entryType !== "file"
                  enabled: !sendProc.running
                  iconText: "󰒊"
                  text: Commons.I18n.t("clipboard.send")
                  onClicked: root.sendSelected(previewPane.activeRow)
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
      }
    }
  }
}
