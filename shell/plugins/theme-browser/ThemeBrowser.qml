import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "ThemeCatalog.js" as ThemeCatalog

// A wall of theme previews with the selected one written out beside it. The
// catalog, the previews, the install and the switch are all omarchy-theme-*
// commands; this only draws them and says how each one went.
Item {
  id: root

  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  property var shell: null
  property var manifest: null

  property bool opened: false
  property var filters: ThemeCatalog.emptyFilters()
  property string sort: "featured"
  property int selectedIndex: 0
  // A still pointer gets hover events whenever tiles move under it, and each
  // would steal the selection from the arrow keys. Only real movement claims
  // it; -1 means the next event only records where the pointer is.
  property real lastPointerX: -1
  property real lastPointerY: -1
  property bool loading: false
  property string loadError: ""

  // A refresh that redraws the same grid looks like a key that did nothing, so
  // the footer says what it is doing and then what came of it.
  property bool refreshing: false
  property string statusMessage: ""
  property string generatedAt: ""
  property string catalogWarning: ""

  property var themes: []
  property var filtered: []
  property var installedNames: []
  // Every theme folder there is, the marketplace's and the user's own alike. A
  // folder without the marketplace's marker is the user's own copy: it can be
  // used, but the browser never installs over it or removes it.
  property var localNames: []
  readonly property string themesDir: Quickshell.env("HOME") + "/.config/omarchy/themes"
  // How many themes each filter would leave, shown beside it.
  property var counts: ({})
  // Mutated in place as tiles arrive one line at a time; bindings depend on the
  // revision counter instead.
  property var previewPaths: ({})
  property int previewRevision: 0

  // One install, switch or removal at a time; the pane shows which theme it is
  // for, so moving the selection meanwhile does not lose track of it.
  property string busyName: ""
  property string busyKind: ""
  property string busyTitle: ""

  // The theme in use, as omarchy-theme-set records it. Watched rather than
  // asked for, so a switch made from here or anywhere else shows at once.
  property WatchedFile activeThemeFile: WatchedFile {
    path: Quickshell.env("HOME") + "/.local/state/omarchy/current/theme.name"
  }
  readonly property string activeName: String(activeThemeFile.text || "").trim()

  // The [menu] surface tokens, so the browser looks like the desktop it is
  // about to change.
  property color background: Commons.Color.menu.background
  property color foreground: Commons.Color.menu.text
  property color border: Commons.Color.menu.border
  property var borderSpec: Border.surfaceSpec("menu", "border", border, Math.max(1, Style.space(2)))
  property color scrim: Commons.Color.menu.scrim
  property color selectedBackground: Commons.Color.menu.selectedBackground
  property color accent: Commons.Color.menu.selectedText
  property color hairline: Util.alpha(foreground, 0.12)
  property color fieldBackground: Util.alpha(foreground, 0.04)
  readonly property int cornerRadius: Style.cornerRadius
  readonly property int innerRadius: Math.max(2, cornerRadius - 2)
  property string fontFamily: Style.font.menuFamily

  // Nerd Font glyphs: search, refresh, close, star, check.
  readonly property string glyphSearch: ""
  readonly property string glyphRefresh: ""
  readonly property string glyphClose: ""
  readonly property string glyphStar: ""
  readonly property string glyphCheck: ""

  property int contentMargin: Style.spacing.panelPadding
  property int contentSpacing: Style.spacing.xxl
  property int paneGap: Style.spacing.huge
  property int controlHeight: Math.max(Style.space(32), Style.font.body + Style.spacing.controlPaddingY * 2 + Style.spacing.md)
  property int cardWidth: Math.min(panel.width - Style.gapsOut * 2,
    Math.max(Style.space(820), Math.round(panel.width * 0.86)))
  property int cardHeight: Math.min(panel.height - Style.gapsOut * 2,
    Math.max(Style.space(520), Math.round(panel.height * 0.86)))
  // The pane grows with the card so its preview stays larger than a tile.
  property int detailWidth: Math.round(Math.max(Style.space(300), Math.min(Style.space(460), cardWidth * 0.28)))
  property int headerHeight: Math.max(controlHeight, Style.font.heading + Style.font.bodySmall + Style.spacing.xs * 3)
  property int detailLabelWidth: Math.round(detailWidth * 0.34)
  // Room on either side of the pane's content, so it does not run into the
  // divider or the card's edge.
  property int detailPadding: Style.spacing.xxl

  // Tiles keep the previews' 16:9 with a title and artist under them. They aim
  // at 280px and take whatever count divides the width: two at the narrowest,
  // six at most so a wide monitor gets bigger previews rather than more of
  // them.
  property int gridWidth: cardWidth - contentMargin * 2 - detailWidth - paneGap
  property int columns: Math.max(2, Math.min(6, Math.round(gridWidth / Style.space(280))))
  property int cellWidth: Math.floor(gridWidth / columns)
  // Explicit label heights, so the cell height is arithmetic rather than a
  // guess at a Text's implicit height; guessing low clips the artist's name.
  property int tileInset: Style.spacing.md
  property int tileTitleHeight: Style.font.body + Style.spacing.sm
  property int tileArtistHeight: Style.font.bodySmall + Style.spacing.xs
  property int tileLabelHeight: tileTitleHeight + tileArtistHeight + Style.spacing.md
  property int tileGapX: Style.spacing.sm
  property int tileGapY: Style.spacing.md
  property int cellHeight: Math.round((cellWidth - tileGapX * 2 - tileInset * 2) * 9 / 16)
    + tileLabelHeight + tileInset * 2 + Style.spacing.md + tileGapY * 2

  readonly property var modeChoices: [
    { key: "all", label: I18n.t("themeBrowser.filterAll") },
    { key: "dark", label: I18n.t("themeBrowser.filterDark") },
    { key: "light", label: I18n.t("themeBrowser.filterLight") }
  ]
  readonly property string mode: filters.dark ? "dark" : filters.light ? "light" : "all"

  readonly property var shortcutHints: [
    { keys: I18n.t("themeBrowser.keyType"), action: I18n.t("themeBrowser.hintSearch") },
    { keys: "↑ ↓ ← →", action: I18n.t("themeBrowser.hintMove") },
    { keys: "Enter", action: I18n.t("themeBrowser.hintPrimary") },
    { keys: "Ctrl+O", action: I18n.t("themeBrowser.hintOpenPage") },
    { keys: "Ctrl+S", action: I18n.t("themeBrowser.hintSort") },
    { keys: "Alt+1–5", action: I18n.t("themeBrowser.hintFilters") },
    { keys: "Ctrl+R", action: I18n.t("themeBrowser.hintRefresh") },
    { keys: "Esc", action: I18n.t("themeBrowser.hintClose") }
  ]

  readonly property var current: selectedIndex >= 0 && selectedIndex < filtered.length
    ? filtered[selectedIndex] : null

  // What the main button does for the selected theme.
  readonly property string currentState: {
    if (!current) return ""
    if (busyName === current.name) return "busy"
    if (activeName === current.name) return "inUse"
    if (isInstalled(current.name)) return "installed"
    return "available"
  }

  function pointerMovedTo(x, y) {
    var moved = root.lastPointerX >= 0 && (x !== root.lastPointerX || y !== root.lastPointerY)
    root.lastPointerX = x
    root.lastPointerY = y
    return moved
  }

  function open(payloadJson) {
    var payload = {}
    try {
      payload = JSON.parse(String(payloadJson || "{}")) || {}
    } catch (e) {
      payload = {}
    }

    root.opened = true
    root.filters = ThemeCatalog.filtersFromPayload(payload)
    root.selectedIndex = 0
    root.lastPointerX = -1
    root.lastPointerY = -1
    root.loadError = ""
    root.refresh(payload.refresh === true)
    Qt.callLater(function() { keyCatcher.forceActiveFocus() })
  }

  function close() {
    root.opened = false
  }

  function dismiss() {
    root.opened = false
    if (root.shell && typeof root.shell.hide === "function")
      root.shell.hide((root.manifest && root.manifest.id) || "omarchy.theme-browser")
  }

  function toggle() {
    if (root.opened) root.dismiss()
    else root.open("{}")
  }

  function refresh(force) {
    root.loading = true
    installedProc.running = true
    localProc.running = true

    if (force === true) {
      root.refreshing = true
      root.catalogWarning = ""
      root.statusMessage = I18n.t("themeBrowser.refreshing")
      statusTimer.stop()
    }

    // The full catalog: it carries the description, licence and dates the
    // detail pane shows, and it is read from a local cache.
    catalogProc.command = [root.omarchyPath + "/bin/omarchy-theme-catalog", "--full"]
    if (force === true) catalogProc.command = catalogProc.command.concat(["--refresh"])
    catalogProc.running = true
  }

  function loadCatalog(raw) {
    var previous = root.generatedAt

    root.themes = ThemeCatalog.parseCatalog(raw)
    root.generatedAt = ThemeCatalog.generatedAt(raw)
    root.loading = false

    if (root.themes.length === 0) {
      root.loadError = I18n.t("themeBrowser.unreadable")
      root.reportRefresh(previous)
      return
    }

    root.loadError = ""
    root.reportRefresh(previous)
    root.rebuild()
    root.scrollToSelection()
    root.requestTiles()
  }

  // omarchy-theme-catalog serves the cached copy when it cannot reach the
  // registry and says so on stderr rather than failing, so success is not an
  // exit code here: the build stamp says whether anything newer arrived.
  readonly property string cacheFallbackMessage: I18n.t("themeBrowser.cachedCopy")

  function fellBackToCache() {
    return root.catalogWarning.indexOf("could not refresh") !== -1
  }

  function reportRefresh(previous) {
    if (!root.refreshing) return

    root.refreshing = false

    if (root.fellBackToCache()) {
      root.showStatus(root.cacheFallbackMessage)
    } else if (root.loadError) {
      root.showStatus(root.loadError)
    } else if (previous && root.generatedAt === previous) {
      root.showStatus(I18n.t("themeBrowser.upToDate"))
    } else {
      root.showStatus(I18n.t("themeBrowser.updated"))
    }
  }

  function showStatus(message) {
    root.statusMessage = message
    statusTimer.restart()
  }

  Timer {
    id: statusTimer
    interval: 4000
    onTriggered: root.statusMessage = ""
  }

  function rebuild() {
    var previous = root.current ? root.current.name : ""
    var before = root.selectedIndex
    root.filtered = ThemeCatalog.filterThemes(root.themes, root.filters, root.localNames, undefined, root.sort)
    root.recount()

    // Keep the selection on the same theme when it survived the change.
    var index = 0
    for (var i = 0; i < root.filtered.length; i++) {
      if (root.filtered[i].name === previous) {
        index = i
        break
      }
    }
    root.selectedIndex = root.filtered.length > 0 ? index : 0

    // The catalog and the installed list arrive separately; a rebuild from the
    // second must not scroll the grid out from under the reader.
    if (root.selectedIndex !== before) root.scrollToSelection()
  }

  function recount() {
    function count(patch) {
      return ThemeCatalog.countWith(root.themes, root.filters, root.localNames, patch)
    }

    root.counts = {
      all: count({ dark: false, light: false }),
      dark: count({ dark: true, light: false }),
      light: count({ dark: false, light: true }),
      featured: count({ featured: true }),
      onlyNew: count({ onlyNew: true }),
      installed: count({ installed: true })
    }
  }

  function scrollToSelection() {
    Qt.callLater(function() {
      if (root.filtered.length > 0) grid.positionViewAtIndex(root.selectedIndex, GridView.Contain)
    })
  }

  // Tiles are asked for in one batch and land as they arrive; the large preview
  // is only fetched for the theme being read.
  function requestTiles() {
    var names = []
    for (var i = 0; i < root.themes.length; i++) names.push(root.themes[i].name)
    if (names.length === 0) return
    tileProc.command = [root.omarchyPath + "/bin/omarchy-theme-catalog", "--previews", "--size", "480"].concat(names)
    tileProc.running = true
  }

  // The large preview is held per theme, and a theme that moved to a new
  // commit has a new one: the cached file is named after its commit, so a path
  // for another commit is an old picture rather than this one.
  function fullPreview(theme) {
    var path = root.previewPaths["full:" + theme.name] || ""
    return path && theme.commit && path.indexOf("/" + theme.commit + "-") !== -1 ? path : ""
  }

  function requestPreview(theme) {
    if (!theme || root.fullPreview(theme)) return
    previewProc.command = [root.omarchyPath + "/bin/omarchy-theme-catalog", "--previews", "--size", "1200", theme.name]
    previewProc.running = true
  }

  function notePreview(line, prefix) {
    var parts = String(line || "").split("\t")
    if (parts.length < 2 || !parts[0]) return
    root.previewPaths[prefix + parts[0]] = "file://" + parts[1]
    root.previewRevision++
  }

  function tileFor(name) {
    if (root.previewRevision < 0) return ""
    return root.previewPaths["tile:" + name] || ""
  }

  function previewFor(theme) {
    if (root.previewRevision < 0) return ""
    return root.fullPreview(theme) || root.previewPaths["tile:" + theme.name] || ""
  }

  function listedDate(addedAt) {
    if (!addedAt) return ""
    var date = new Date(addedAt + "T00:00:00")
    if (isNaN(date.getTime())) return addedAt
    return Qt.locale(I18n.formatLocale).toString(date, I18n.t("themeBrowser.dateFormat"))
  }

  // Label/value pairs for the facts under the actions.
  function detailRows(theme) {
    var style = theme.mode === "light" ? I18n.t("themeBrowser.filterLight") : I18n.t("themeBrowser.filterDark")
    if (theme.hue) style += " · " + theme.hue

    var wallpapers = I18n.t("themeBrowser.none")
    if (theme.backgroundCount > 0) {
      wallpapers = I18n.tn("themeBrowser.wallpaperCount", theme.backgroundCount).arg(I18n.formatNumber(theme.backgroundCount))
        + " · " + ThemeCatalog.humanBytes(theme.backgroundBytes, I18n.formatNumber)
        + (theme.hasVideo ? " · " + I18n.t("themeBrowser.video") : "")
    }

    var rows = [
      { label: I18n.t("themeBrowser.detailStyle"), value: style },
      { label: I18n.t("themeBrowser.detailWallpapers"), value: wallpapers }
    ]

    // Videos that play into a wallpaper when it is set, and loop behind it.
    // Only a few themes ship them, so the row is there when there is any.
    var motion = []
    if (theme.introCount > 0)
      motion.push(I18n.tn("themeBrowser.introCount", theme.introCount).arg(I18n.formatNumber(theme.introCount)))
    if (theme.loopCount > 0)
      motion.push(I18n.tn("themeBrowser.loopCount", theme.loopCount).arg(I18n.formatNumber(theme.loopCount)))
    if (motion.length > 0)
      rows.push({ label: I18n.t("themeBrowser.detailMotion"), value: motion.join(" · ") })

    rows.push({ label: I18n.t("themeBrowser.detailLicence"), value: theme.license || I18n.t("themeBrowser.licenceNotStated") })
    rows.push({ label: I18n.t("themeBrowser.detailListed"), value: root.listedDate(theme.addedAt) || "—" })
    return rows
  }

  function isInstalled(name) {
    return root.localNames.indexOf(name) !== -1 || root.installedNames.indexOf(name) !== -1
  }

  function isOwnCopy(name) {
    return root.localNames.indexOf(name) !== -1 && root.installedNames.indexOf(name) === -1
  }

  function setSearch(next) {
    var filters = {}
    for (var key in root.filters) filters[key] = root.filters[key]
    filters.search = next
    root.filters = filters
    root.rebuild()
  }

  function applyToggle(key) {
    root.filters = ThemeCatalog.toggleFilter(root.filters, key)
    root.rebuild()
  }

  function setMode(mode) {
    var filters = {}
    for (var key in root.filters) filters[key] = root.filters[key]
    filters.dark = mode === "dark"
    filters.light = mode === "light"
    root.filters = filters
    root.rebuild()
  }

  function cycleSort() {
    root.sort = ThemeCatalog.nextSort(root.sort)
    root.rebuild()
    root.scrollToSelection()
  }

  function clearFilters() {
    root.filters = ThemeCatalog.emptyFilters()
    root.rebuild()
  }

  function move(delta, wrap) {
    if (root.filtered.length === 0) return
    root.selectedIndex = ThemeCatalog.movedIndex(root.selectedIndex, root.filtered.length, delta, wrap)
    grid.positionViewAtIndex(root.selectedIndex, GridView.Contain)
    root.lastPointerX = -1
    root.lastPointerY = -1
  }

  function visibleRows() {
    return Math.max(1, Math.floor(grid.height / root.cellHeight))
  }

  // Enter and the main button: install a theme that is not here yet, switch to
  // one that is, and do nothing for the one already in use.
  function primaryAction() {
    if (root.currentState === "available") root.runOnCurrent("install")
    else if (root.currentState === "installed") root.runOnCurrent("use")
  }

  function runOnCurrent(kind) {
    if (!root.current || root.busyName) return

    var commands = {
      install: "omarchy-theme-install",
      use: "omarchy-theme-set",
      remove: "omarchy-theme-remove"
    }

    root.busyName = root.current.name
    root.busyTitle = root.current.title
    root.busyKind = kind
    root.statusMessage = ""
    actionProc.command = [root.omarchyPath + "/bin/" + commands[kind], root.current.name]
    actionProc.running = true
  }

  function finishAction(exitCode) {
    var kind = root.busyKind
    var title = root.busyTitle

    root.busyName = ""
    root.busyKind = ""
    root.busyTitle = ""
    installedProc.running = true
    localProc.running = true

    if (exitCode === 0) {
      if (kind === "install") root.showStatus(I18n.t("themeBrowser.installedStatus").arg(title))
      return
    }

    if (kind === "install") root.showStatus(I18n.t("themeBrowser.installFailed").arg(title))
    else if (kind === "use") root.showStatus(I18n.t("themeBrowser.useFailed").arg(title))
    else root.showStatus(I18n.t("themeBrowser.removeFailed").arg(title))
  }

  function openThemePage() {
    if (!root.current) return
    Quickshell.execDetached([root.omarchyPath + "/bin/omarchy-launch-browser",
      "https://themes.omarchy.org/themes/" + root.current.name])
  }

  onCurrentChanged: if (root.current) root.requestPreview(root.current)

  Process {
    id: catalogProc
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.loadCatalog(text)
    }
    // stdout finishes first, so the report goes out on the build stamp and the
    // specific reason replaces it once the warning lands.
    stderr: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        root.catalogWarning = String(text || "")
        if (root.statusMessage !== "" && root.fellBackToCache()) root.showStatus(root.cacheFallbackMessage)
      }
    }
  }

  Process {
    id: localProc
    command: ["find", root.themesDir, "-mindepth", "1", "-maxdepth", "1", "-printf", "%f\n"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        var names = String(text || "").trim()
        root.localNames = names ? names.split("\n") : []
        if (root.themes.length > 0) root.rebuild()
      }
    }
  }

  Process {
    id: installedProc
    command: [root.omarchyPath + "/bin/omarchy-theme-pinned", "--names"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        var names = String(text || "").trim()
        root.installedNames = names ? names.split("\n") : []
        if (root.themes.length > 0) root.rebuild()
      }
    }
  }

  // Install, switch and remove run here rather than in a terminal, so the
  // browser stays open and shows each step. Nothing may stop to ask: git is
  // told not to prompt, and a theme named on the command line skips gum.
  Process {
    id: actionProc
    environment: ({ GIT_TERMINAL_PROMPT: "0" })
    onExited: function(exitCode) { root.finishAction(exitCode) }
  }

  Process {
    id: tileProc
    stdout: SplitParser {
      onRead: function(line) { root.notePreview(line, "tile:") }
    }
  }

  Process {
    id: previewProc
    stdout: SplitParser {
      onRead: function(line) { root.notePreview(line, "full:") }
    }
  }

  PanelWindow {
    id: panel
    visible: root.opened
    anchors { top: true; bottom: true; left: true; right: true }
    color: "transparent"
    WlrLayershell.namespace: "omarchy-theme-browser"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
    exclusionMode: ExclusionMode.Ignore

    Rectangle {
      anchors.fill: parent
      color: root.scrim
    }

    MouseArea {
      anchors.fill: parent
      onClicked: root.dismiss()
    }

    BorderSurface {
      id: card
      width: root.cardWidth
      height: root.cardHeight
      radius: root.cornerRadius
      anchors.centerIn: parent
      color: root.background
      borderSpec: root.borderSpec
      padding: root.contentMargin
      // Right-to-left languages read the browser mirrored, grid and pane alike.
      LayoutMirroring.enabled: I18n.rightToLeft
      LayoutMirroring.childrenInherit: true

      MouseArea { anchors.fill: parent; onClicked: {} }

      Item {
        id: keyCatcher
        anchors.fill: parent
        focus: true

        Keys.priority: Keys.BeforeItem
        Keys.onPressed: function(event) {
          // Plain keys type into the search; Alt is what the toggles get.
          if (event.modifiers & Qt.AltModifier) {
            var slot = event.key - Qt.Key_1
            if (slot >= 0 && slot < ThemeCatalog.TOGGLES.length) root.applyToggle(ThemeCatalog.TOGGLES[slot].key)
            else return
          } else if (event.key === Qt.Key_Escape) {
            if (root.filters.search) root.setSearch("")
            else if (ThemeCatalog.activeCount(root.filters) > 0) root.clearFilters()
            else root.dismiss()
          } else if (Util.editsFilter(event, root.filters.search)) {
            root.setSearch(Util.editedFilter(event, root.filters.search))
          } else if (Util.readingKey(event) === Qt.Key_Left) {
            root.move(-1, true)
          } else if (Util.readingKey(event) === Qt.Key_Right) {
            root.move(1, true)
          } else if (event.key === Qt.Key_Up) {
            root.move(-root.columns, false)
          } else if (event.key === Qt.Key_Down) {
            root.move(root.columns, false)
          } else if (event.key === Qt.Key_PageUp) {
            root.move(-root.columns * root.visibleRows(), false)
          } else if (event.key === Qt.Key_PageDown) {
            root.move(root.columns * root.visibleRows(), false)
          } else if (event.key === Qt.Key_Home) {
            root.move(-root.filtered.length, false)
          } else if (event.key === Qt.Key_End) {
            root.move(root.filtered.length, false)
          } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
            root.primaryAction()
          } else if (event.key === Qt.Key_O && (event.modifiers & Qt.ControlModifier)) {
            root.openThemePage()
          } else if (event.key === Qt.Key_S && (event.modifiers & Qt.ControlModifier)) {
            root.cycleSort()
          } else if (event.key === Qt.Key_R && (event.modifiers & Qt.ControlModifier)) {
            root.refresh(true)
          } else if (event.text && event.text.length === 1 && event.text.charCodeAt(0) >= 32 && event.text.charCodeAt(0) !== 127) {
            root.setSearch(root.filters.search + event.text)
          } else {
            return
          }
          event.accepted = true
        }
      }

      Column {
        anchors.fill: parent
        anchors.topMargin: card.contentTopInset
        anchors.rightMargin: card.contentRightInset
        anchors.bottomMargin: card.contentBottomInset
        anchors.leftMargin: card.contentLeftInset
        spacing: root.contentSpacing

        // ------------------------------------------------------------ header
        Item {
          width: parent.width
          height: root.headerHeight

          Column {
            id: titleBlock
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            spacing: Style.spacing.xs

            Text {
              textFormat: Text.PlainText
              text: I18n.t("themeBrowser.title")
              color: root.foreground
              font.family: root.fontFamily
              font.pixelSize: Style.font.heading
              font.bold: true
            }

            Text {
              textFormat: Text.PlainText
              text: I18n.tn("themeBrowser.countOf", root.themes.length)
                .arg(I18n.formatNumber(root.filtered.length)).arg(I18n.formatNumber(root.themes.length))
              color: root.foreground
              opacity: 0.6
              font.family: root.fontFamily
              font.pixelSize: Style.font.bodySmall
            }
          }

          // Every key the browser does not use types here, so the field is
          // drawn rather than focused: there is nothing to click into.
          Rectangle {
            id: searchField
            anchors.left: titleBlock.right
            anchors.leftMargin: Style.spacing.huge
            anchors.right: controls.left
            anchors.rightMargin: Style.spacing.xxl
            anchors.verticalCenter: parent.verticalCenter
            height: root.controlHeight
            radius: root.innerRadius
            color: root.fieldBackground
            border.width: 1
            border.color: root.filters.search ? Util.alpha(root.accent, 0.6) : root.hairline

            Text {
              id: searchGlyph
              textFormat: Text.PlainText
              anchors.left: parent.left
              anchors.leftMargin: Style.spacing.xl
              anchors.verticalCenter: parent.verticalCenter
              text: root.glyphSearch
              color: root.foreground
              opacity: 0.6
              font.family: root.fontFamily
              font.pixelSize: Style.font.body
            }

            Text {
              id: searchText
              textFormat: Text.PlainText
              anchors.left: searchGlyph.right
              anchors.leftMargin: Style.spacing.lg
              anchors.verticalCenter: parent.verticalCenter
              width: Math.min(implicitWidth, parent.width - searchGlyph.width - Style.spacing.xl * 3)
              text: root.filters.search || I18n.t("themeBrowser.searchPlaceholder")
              color: root.foreground
              opacity: root.filters.search ? 1 : 0.55
              font.family: root.fontFamily
              font.pixelSize: Style.font.subtitle
              elide: Text.ElideLeft
            }

            Rectangle {
              visible: root.filters.search !== ""
              anchors.left: searchText.right
              anchors.leftMargin: 1
              anchors.verticalCenter: parent.verticalCenter
              width: Math.max(1, Style.space(2))
              height: Style.font.subtitle + Style.spacing.xs
              color: root.accent
            }
          }

          Row {
            id: controls
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            spacing: Style.spacing.md

            // All, Dark and Light are one choice, so one control.
            Rectangle {
              height: root.controlHeight
              width: modeRow.width + Style.spacing.xs * 2
              radius: root.innerRadius
              color: root.fieldBackground
              border.width: 1
              border.color: root.hairline

              Row {
                id: modeRow
                anchors.centerIn: parent
                spacing: Style.spacing.xxs

                Repeater {
                  model: root.modeChoices

                  Chip {
                    required property var modelData

                    height: root.controlHeight - Style.spacing.xs * 2
                    label: modelData.label
                    count: root.counts[modelData.key]
                    active: root.mode === modelData.key
                    outlined: false
                    onPicked: root.setMode(modelData.key)
                  }
                }
              }
            }

            Repeater {
              model: ["featured", "onlyNew", "installed"]

              Chip {
                required property string modelData

                height: root.controlHeight
                glyph: modelData === "featured" ? root.glyphStar : ""
                label: ThemeCatalog.toggleLabel(modelData, I18n.t)
                count: root.counts[modelData]
                active: root.filters[modelData] === true
                onPicked: root.applyToggle(modelData)
              }
            }

            Chip {
              height: root.controlHeight
              label: I18n.t("themeBrowser.sortBy").arg(ThemeCatalog.sortLabel(root.sort, I18n.t))
              onPicked: root.cycleSort()
            }

            IconButton {
              glyph: root.glyphRefresh
              onPicked: root.refresh(true)
            }

            IconButton {
              glyph: root.glyphClose
              onPicked: root.dismiss()
            }
          }
        }

        Rectangle {
          width: parent.width
          height: 1
          color: root.hairline
        }

        // ------------------------------------------------- grid + detail pane
        Item {
          width: parent.width
          height: parent.height - root.headerHeight - footer.height - 2 - root.contentSpacing * 4

          Item {
            id: gridHolder
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            width: root.gridWidth

            GridView {
              id: grid
              anchors.fill: parent
              model: root.filtered
              clip: true
              cellWidth: root.cellWidth
              cellHeight: root.cellHeight
              boundsBehavior: Flickable.StopAtBounds
              visible: root.filtered.length > 0

              delegate: Item {
                id: cell
                required property int index
                required property var modelData

                readonly property bool hasCursor: index === root.selectedIndex
                readonly property bool inUse: root.activeName === modelData.name
                readonly property bool installed: root.isInstalled(modelData.name)
                readonly property bool ownCopy: root.isOwnCopy(modelData.name)

                width: root.cellWidth
                height: root.cellHeight

                Rectangle {
                  anchors.fill: parent
                  anchors.leftMargin: root.tileGapX
                  anchors.rightMargin: root.tileGapX
                  anchors.topMargin: root.tileGapY
                  anchors.bottomMargin: root.tileGapY
                  radius: root.cornerRadius
                  color: cell.hasCursor ? root.selectedBackground : "transparent"
                  border.width: cell.hasCursor ? Math.max(1, Style.space(2)) : 0
                  border.color: root.accent

                  Column {
                    anchors.fill: parent
                    anchors.margins: root.tileInset
                    spacing: Style.spacing.md

                    Rectangle {
                      width: parent.width
                      height: Math.round(width * 9 / 16)
                      radius: root.innerRadius
                      clip: true
                      // The theme's own background until its preview lands.
                      color: cell.modelData.background || root.background

                      Image {
                        anchors.fill: parent
                        source: root.tileFor(cell.modelData.name)
                        fillMode: Image.PreserveAspectCrop
                        asynchronous: true
                        cache: false
                        sourceSize.width: root.cellWidth * 2
                        visible: status === Image.Ready
                      }

                      Row {
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.margins: Style.spacing.md
                        spacing: Style.spacing.sm

                        Badge {
                          visible: cell.modelData.featured
                          glyph: root.glyphStar
                          label: ThemeCatalog.toggleLabel("featured", I18n.t) // i18n: ignore
                        }

                        Badge {
                          visible: ThemeCatalog.isNew(cell.modelData)
                          label: ThemeCatalog.toggleLabel("onlyNew", I18n.t) // i18n: ignore
                        }
                      }

                      Badge {
                        anchors.right: parent.right
                        anchors.top: parent.top
                        anchors.margins: Style.spacing.md
                        visible: cell.inUse || cell.installed
                        glyph: cell.inUse ? "" : root.glyphCheck
                        label: cell.inUse ? I18n.t("themeBrowser.badgeInUse")
                          : cell.ownCopy ? I18n.t("themeBrowser.yourCopy") : I18n.t("themeBrowser.installed")
                        filled: cell.inUse
                      }
                    }

                    Item {
                      width: parent.width
                      height: root.tileLabelHeight - Style.spacing.md

                      Column {
                        anchors.left: parent.left
                        anchors.right: swatchStrip.left
                        anchors.rightMargin: Style.spacing.md
                        anchors.top: parent.top

                        Text {
                          textFormat: Text.PlainText
                          width: parent.width
                          height: root.tileTitleHeight
                          verticalAlignment: Text.AlignVCenter
                          text: cell.modelData.title
                          color: root.foreground
                          font.family: root.fontFamily
                          font.pixelSize: Style.font.body
                          font.bold: true
                          elide: Text.ElideRight
                        }

                        Text {
                          textFormat: Text.PlainText
                          width: parent.width
                          height: root.tileArtistHeight
                          verticalAlignment: Text.AlignVCenter
                          text: cell.modelData.artist
                          color: root.foreground
                          opacity: 0.6
                          font.family: root.fontFamily
                          font.pixelSize: Style.font.bodySmall
                          elide: Text.ElideRight
                        }
                      }

                      // A glance at the palette, so two themes with similar
                      // screenshots can still be told apart.
                      Rectangle {
                        id: swatchStrip
                        anchors.right: parent.right
                        anchors.top: parent.top
                        anchors.topMargin: Style.spacing.xs
                        width: swatchRow.width + 2
                        height: Style.font.body + 2
                        radius: Style.spacing.xs
                        color: root.hairline
                        visible: cell.modelData.palette.length > 0

                        Row {
                          id: swatchRow
                          x: 1
                          y: 1

                          Repeater {
                            model: cell.modelData.palette.slice(0, 6)

                            Rectangle {
                              required property string modelData

                              width: Math.round(Style.font.body * 0.8)
                              height: Style.font.body
                              color: modelData
                            }
                          }
                        }
                      }
                    }
                  }
                }

                MouseArea {
                  anchors.fill: parent
                  hoverEnabled: true
                  cursorShape: Qt.PointingHandCursor
                  onPositionChanged: function(mouse) {
                    var global = mapToGlobal(mouse.x, mouse.y)
                    if (root.pointerMovedTo(global.x, global.y)) root.selectedIndex = cell.index
                  }
                  // A click chooses; the pane says what Enter or a second
                  // click will do before it happens.
                  onClicked: root.selectedIndex = cell.index
                  onDoubleClicked: {
                    root.selectedIndex = cell.index
                    root.primaryAction()
                  }
                }
              }
            }

            Column {
              anchors.centerIn: parent
              width: parent.width
              spacing: Style.spacing.lg
              visible: root.filtered.length === 0

              Text {
                textFormat: Text.PlainText
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                text: root.loading ? I18n.t("themeBrowser.loading")
                  : root.loadError ? root.loadError
                  : I18n.t("themeBrowser.noMatches")
                color: root.foreground
                opacity: 0.8
                font.family: root.fontFamily
                font.pixelSize: Style.font.title
              }

              Text {
                textFormat: Text.PlainText
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                visible: !root.loading && !root.loadError
                text: I18n.t("themeBrowser.emptyHint")
                color: root.foreground
                opacity: 0.55
                font.family: root.fontFamily
                font.pixelSize: Style.font.bodySmall
              }
            }
          }

          // Runs through the column's spacing to meet the header's and the
          // footer's lines, so the three read as one frame.
          Rectangle {
            anchors.left: gridHolder.right
            anchors.leftMargin: Math.round(root.paneGap / 2)
            anchors.top: parent.top
            anchors.topMargin: -root.contentSpacing
            anchors.bottom: parent.bottom
            anchors.bottomMargin: -root.contentSpacing
            width: 1
            color: root.hairline
          }

          // ----------------------------------------------------- detail pane
          Flickable {
            anchors.right: parent.right
            anchors.top: parent.top
            // Level with the first row's previews, which sit a row gutter and a
            // card inset below the top of the grid.
            anchors.topMargin: root.tileGapY + root.tileInset
            anchors.bottom: parent.bottom
            width: root.detailWidth
            contentWidth: width
            contentHeight: detail.height
            clip: true
            boundsBehavior: Flickable.StopAtBounds
            visible: root.current !== null

            Column {
              id: detail
              x: root.detailPadding
              width: parent.width - root.detailPadding * 2
              spacing: Style.spacing.xxl

              Rectangle {
                width: parent.width
                height: Math.round(width * 9 / 16)
                radius: root.innerRadius
                clip: true
                color: root.current ? (root.current.background || root.background) : root.background

                Image {
                  anchors.fill: parent
                  source: root.current ? root.previewFor(root.current) : ""
                  fillMode: Image.PreserveAspectCrop
                  asynchronous: true
                  cache: false
                  sourceSize.width: root.detailWidth * 2
                  visible: status === Image.Ready
                }
              }

              Column {
                width: parent.width
                spacing: Style.spacing.sm

                Item {
                  width: parent.width
                  height: detailTitle.implicitHeight

                  Text {
                    id: detailTitle
                    textFormat: Text.PlainText
                    anchors.left: parent.left
                    anchors.right: starRow.left
                    anchors.rightMargin: Style.spacing.lg
                    text: root.current ? root.current.title : ""
                    color: root.foreground
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.display
                    font.bold: true
                    elide: Text.ElideRight
                  }

                  Row {
                    id: starRow
                    anchors.right: parent.right
                    anchors.verticalCenter: detailTitle.verticalCenter
                    spacing: Style.spacing.sm
                    visible: root.current !== null && root.current.stars > 0

                    Text {
                      textFormat: Text.PlainText
                      text: root.glyphStar
                      color: root.accent
                      font.family: root.fontFamily
                      font.pixelSize: Style.font.body
                    }

                    Text {
                      textFormat: Text.PlainText
                      text: root.current ? I18n.formatNumber(root.current.stars) : ""
                      color: root.foreground
                      opacity: 0.8
                      font.family: root.fontFamily
                      font.pixelSize: Style.font.body
                    }
                  }
                }

                Text {
                  textFormat: Text.PlainText
                  width: parent.width
                  visible: text !== ""
                  text: root.current && root.current.artist ? I18n.t("themeBrowser.byArtist").arg(root.current.artist) : ""
                  color: root.foreground
                  opacity: 0.6
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.body
                  elide: Text.ElideRight
                }

                Text {
                  textFormat: Text.PlainText
                  width: parent.width
                  topPadding: Style.spacing.xs
                  visible: text !== ""
                  wrapMode: Text.WordWrap
                  maximumLineCount: 4
                  elide: Text.ElideRight
                  lineHeight: 1.25
                  text: root.current ? root.current.description : ""
                  color: root.foreground
                  opacity: 0.8
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.body
                }
              }

              // The palette as one bar, the way it will sit across the desktop.
              Rectangle {
                width: parent.width
                height: Style.space(26)
                radius: root.innerRadius
                color: root.hairline
                visible: root.current !== null && root.current.palette.length > 0

                Row {
                  x: 1
                  y: 1

                  Repeater {
                    id: paletteRepeater
                    model: root.current ? root.current.palette : []

                    // Each edge rounded on its own, so the swatches meet the
                    // frame exactly instead of leaving the remainder as a gap.
                    Rectangle {
                      required property string modelData
                      required property int index

                      readonly property real step: (detail.width - 2) / Math.max(1, paletteRepeater.count)
                      width: Math.round((index + 1) * step) - Math.round(index * step)
                      height: Style.space(26) - 2
                      color: modelData
                    }
                  }
                }
              }

              Column {
                width: parent.width
                spacing: Style.spacing.md

                // The main action: what Enter does, written on the button.
                Rectangle {
                  id: primaryButton
                  width: parent.width
                  height: root.controlHeight + Style.spacing.lg
                  radius: root.innerRadius
                  clip: true
                  color: root.currentState === "available" || root.currentState === "installed"
                    ? root.accent : root.fieldBackground
                  border.width: root.currentState === "inUse" ? 1 : 0
                  border.color: root.accent

                  Row {
                    anchors.centerIn: parent
                    spacing: Style.spacing.lg

                    Text {
                      textFormat: Text.PlainText
                      anchors.verticalCenter: parent.verticalCenter
                      text: {
                        if (!root.current) return ""
                        if (root.currentState === "busy") {
                          if (root.busyKind === "install") return I18n.t("themeBrowser.installing")
                          if (root.busyKind === "use") return I18n.t("themeBrowser.applying")
                          return I18n.t("themeBrowser.removing")
                        }
                        if (root.currentState === "inUse") return I18n.t("themeBrowser.inUse")
                        if (root.currentState === "installed") return I18n.t("themeBrowser.use").arg(root.current.title)
                        return I18n.t("themeBrowser.install").arg(root.current.title)
                      }
                      color: root.currentState === "available" || root.currentState === "installed"
                        ? root.background : root.currentState === "inUse" ? root.accent : root.foreground
                      font.family: root.fontFamily
                      font.pixelSize: Style.font.subtitle
                      font.bold: true
                    }

                    Keycap {
                      anchors.verticalCenter: parent.verticalCenter
                      visible: root.currentState === "available" || root.currentState === "installed"
                      label: "Enter" // i18n: ignore
                      ink: root.background
                    }
                  }

                  // Indeterminate: the commands report no progress, only
                  // that they are still running.
                  Rectangle {
                    id: progress
                    visible: root.currentState === "busy"
                    anchors.bottom: parent.bottom
                    height: Math.max(2, Style.space(3))
                    width: parent.width * 0.4
                    color: root.accent

                    NumberAnimation on x {
                      from: -progress.width
                      to: primaryButton.width
                      duration: Style.duration(1100)
                      loops: Animation.Infinite
                      easing.type: Easing.Linear
                      running: progress.visible && root.opened && !Style.reduceMotion
                    }
                  }

                  MouseArea {
                    anchors.fill: parent
                    enabled: root.currentState === "available" || root.currentState === "installed"
                    cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
                    onClicked: root.primaryAction()
                  }
                }

                Row {
                  width: parent.width
                  spacing: Style.spacing.md

                  ActionButton {
                    width: removeButton.visible ? (parent.width - parent.spacing) / 2 : parent.width
                    label: I18n.t("themeBrowser.themePage")
                    keys: "Ctrl+O"
                    onPicked: root.openThemePage()
                  }

                  ActionButton {
                    id: removeButton
                    width: (parent.width - parent.spacing) / 2
                    visible: root.currentState === "installed" && !root.isOwnCopy(root.current.name)
                    label: I18n.t("themeBrowser.remove")
                    onPicked: root.runOnCurrent("remove")
                  }
                }

                Text {
                  textFormat: Text.PlainText
                  width: parent.width
                  visible: root.current !== null && root.isOwnCopy(root.current.name)
                  wrapMode: Text.WordWrap
                  text: I18n.t("themeBrowser.ownCopyNote")
                  color: root.foreground
                  opacity: 0.6
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.bodySmall
                }
              }

              DetailTable {
                Repeater {
                  model: root.current ? root.detailRows(root.current) : []

                  DetailRow {
                    required property var modelData
                    required property int index

                    label: modelData.label
                    value: modelData.value
                    divided: index > 0
                  }
                }
              }
            }
          }
        }

        Rectangle {
          width: parent.width
          height: 1
          color: root.hairline
        }

        // ------------------------------------------------------------ footer
        Item {
          id: footer
          width: parent.width
          height: Math.max(statusLine.implicitHeight, hints.height)
          clip: true

          Text {
            id: statusLine
            textFormat: Text.PlainText
            anchors.left: parent.left
            anchors.right: hints.left
            anchors.rightMargin: Style.spacing.xxl
            anchors.verticalCenter: parent.verticalCenter
            text: root.statusMessage
            color: root.accent
            font.family: root.fontFamily
            font.pixelSize: Style.font.bodySmall
            elide: Text.ElideRight
          }

          // A Row, not a Flow: binding a Flow's width to its implicitWidth
          // collapses it to one hint per line. The footer clips instead.
          Row {
            id: hints
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            spacing: Style.spacing.xxl

            Repeater {
              model: root.shortcutHints

              Row {
                required property var modelData

                spacing: Style.spacing.md

                Keycap {
                  anchors.verticalCenter: parent.verticalCenter
                  label: modelData.keys
                }

                Text {
                  textFormat: Text.PlainText
                  anchors.verticalCenter: parent.verticalCenter
                  text: modelData.action
                  color: root.foreground
                  opacity: 0.6
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.bodySmall
                }
              }
            }
          }
        }
      }
    }
  }

  // A filter, mode or sort control: a label, sometimes a glyph before it and a
  // count after it, filled with the accent's tint while it is on.
  component Chip: Rectangle {
    id: chip

    property string glyph: ""
    property string label: ""
    property var count: undefined
    property bool active: false
    property bool outlined: true
    signal picked()

    width: chipRow.width + Style.spacing.controlPaddingX * 2
    radius: root.innerRadius
    color: active ? Util.alpha(root.accent, 0.16) : chipMouse.containsMouse ? root.selectedBackground : "transparent"
    border.width: outlined ? 1 : 0
    border.color: active ? Util.alpha(root.accent, 0.7) : root.hairline

    Row {
      id: chipRow
      anchors.centerIn: parent
      spacing: Style.spacing.sm

      Text {
        textFormat: Text.PlainText
        visible: chip.glyph !== ""
        text: chip.glyph
        color: chip.active ? root.accent : root.foreground
        opacity: chip.active ? 1 : 0.7
        font.family: root.fontFamily
        font.pixelSize: Style.font.bodySmall
      }

      Text {
        textFormat: Text.PlainText
        text: chip.label
        color: root.foreground
        opacity: chip.active ? 1 : 0.75
        font.family: root.fontFamily
        font.pixelSize: Style.font.bodySmall
        font.bold: chip.active
      }

      Text {
        textFormat: Text.PlainText
        visible: chip.count !== undefined
        text: chip.count !== undefined ? I18n.formatNumber(chip.count) : ""
        color: root.foreground
        opacity: 0.45
        font.family: root.fontFamily
        font.pixelSize: Style.font.bodySmall
      }
    }

    MouseArea {
      id: chipMouse
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onClicked: chip.picked()
    }
  }

  component IconButton: Rectangle {
    id: iconButton

    property string glyph: ""
    signal picked()

    width: root.controlHeight
    height: root.controlHeight
    radius: root.innerRadius
    color: iconMouse.containsMouse ? root.selectedBackground : "transparent"
    border.width: 1
    border.color: root.hairline

    Text {
      textFormat: Text.PlainText
      anchors.centerIn: parent
      text: iconButton.glyph
      color: root.foreground
      opacity: 0.8
      font.family: root.fontFamily
      font.pixelSize: Style.font.body
    }

    MouseArea {
      id: iconMouse
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onClicked: iconButton.picked()
    }
  }

  component ActionButton: Rectangle {
    id: actionButton

    property string label: ""
    property string keys: ""
    signal picked()

    height: root.controlHeight
    radius: root.innerRadius
    color: actionMouse.containsMouse ? root.selectedBackground : "transparent"
    border.width: 1
    border.color: root.hairline

    Row {
      anchors.centerIn: parent
      spacing: Style.spacing.md

      Text {
        textFormat: Text.PlainText
        anchors.verticalCenter: parent.verticalCenter
        text: actionButton.label
        color: root.foreground
        font.family: root.fontFamily
        font.pixelSize: Style.font.body
      }

      Text {
        textFormat: Text.PlainText
        anchors.verticalCenter: parent.verticalCenter
        visible: actionButton.keys !== ""
        text: actionButton.keys
        color: root.foreground
        opacity: 0.5
        font.family: root.fontFamily
        font.pixelSize: Style.font.bodySmall
      }
    }

    MouseArea {
      id: actionMouse
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onClicked: actionButton.picked()
    }
  }

  // A small label laid over a preview: featured, new, installed, in use.
  component Badge: Rectangle {
    id: badge

    property string glyph: ""
    property string label: ""
    property bool filled: false

    width: badgeRow.width + Style.spacing.md * 2
    height: Style.font.caption + Style.spacing.sm * 2
    radius: Style.spacing.xs
    color: filled ? root.accent : Util.alpha(root.background, 0.85)

    Row {
      id: badgeRow
      anchors.centerIn: parent
      spacing: Style.spacing.xs

      Text {
        textFormat: Text.PlainText
        visible: badge.glyph !== ""
        text: badge.glyph
        color: badge.filled ? root.background : root.accent
        font.family: root.fontFamily
        font.pixelSize: Style.font.caption
      }

      Text {
        textFormat: Text.PlainText
        text: badge.label
        color: badge.filled ? root.background : root.foreground
        font.family: root.fontFamily
        font.pixelSize: Style.font.caption
        font.bold: true
      }
    }
  }

  component Keycap: Rectangle {
    id: keycap

    property string label: ""
    property color ink: root.foreground

    width: keycapText.implicitWidth + Style.spacing.md * 2
    height: Style.font.bodySmall + Style.spacing.sm * 2
    radius: Style.spacing.xs
    color: "transparent"
    border.width: 1
    border.color: Util.alpha(keycap.ink, 0.35)

    Text {
      id: keycapText
      textFormat: Text.PlainText
      anchors.centerIn: parent
      text: keycap.label
      color: keycap.ink
      opacity: 0.9
      font.family: root.fontFamily
      font.pixelSize: Style.font.caption
    }
  }

  // The catalog's facts as a bordered table: hairlines between rows, the label
  // dimmed on the left, the value on the right.
  component DetailTable: Rectangle {
    default property alias rows: tableRows.data

    width: parent ? parent.width : 0
    height: tableRows.height
    radius: root.innerRadius
    color: Util.alpha(root.foreground, 0.03)
    border.width: 1
    border.color: root.hairline

    Column {
      id: tableRows
      width: parent.width
    }
  }

  component DetailRow: Item {
    id: row

    property string label: ""
    property string value: ""
    property bool divided: true

    width: parent ? parent.width : 0
    height: Math.max(rowLabel.implicitHeight, rowValue.implicitHeight) + Style.spacing.md * 2

    Rectangle {
      visible: row.divided
      width: parent.width
      height: 1
      color: Util.alpha(root.foreground, 0.08)
    }

    Text {
      id: rowLabel
      textFormat: Text.PlainText
      anchors.left: parent.left
      anchors.leftMargin: Style.spacing.lg
      anchors.verticalCenter: parent.verticalCenter
      width: root.detailLabelWidth
      text: row.label
      color: root.foreground
      opacity: 0.55
      font.family: root.fontFamily
      font.pixelSize: Style.font.bodySmall
      elide: Text.ElideRight
    }

    Text {
      id: rowValue
      textFormat: Text.PlainText
      anchors.left: rowLabel.right
      anchors.right: parent.right
      anchors.leftMargin: Style.spacing.md
      anchors.rightMargin: Style.spacing.lg
      anchors.verticalCenter: parent.verticalCenter
      horizontalAlignment: Text.AlignRight
      text: row.value
      color: root.foreground
      opacity: 0.9
      font.family: root.fontFamily
      font.pixelSize: Style.font.bodySmall
      wrapMode: Text.WrapAtWordBoundaryOrAnywhere
      maximumLineCount: 3
      elide: Text.ElideRight
    }
  }
}
