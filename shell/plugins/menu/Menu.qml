import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import QtQuick.Effects
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "MenuModel.js" as MenuModel

Item {
  id: root

  // Injected by omarchy-shell when this plugin is summoned.
  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  // Bundled vector icons for query-plugin rows (calc / search). Rendered as
  // SVG so they never depend on a font glyph or theme icon (which can render
  // as a generic "file"/gear on some setups).
  property string iconRoot: omarchyPath + "/shell/plugins/menu/assets"
  // Keys that map to a bundled SVG under iconRoot.
  property var bundledIcons: ({ "calc": "calc", "search": "search" })
  // Resolve a query-plugin icon to an image source, or "" if it should be
  // drawn as a font glyph instead. Accepts: a bundled key ("calc"/"search"),
  // an absolute/relative path (expands ~), or a bare filename with an image
  // extension (resolved under iconRoot). Anything else is treated as a glyph.
  function queryIconSource(icon) {
    if (!icon) return ""
    if (root.bundledIcons[icon]) {
      // Bundled icons ship two stroke variants: white (default, for dark
      // themes) and -dark (for light themes). Pick by menu background
      // luminance so the icon always contrasts the card. Shipping both spares
      // each row a layer and a shader pass just to tint a small icon.
      var c = root.background
      var lum = 0.299 * c.r + 0.587 * c.g + 0.114 * c.b
      var suffix = lum > 0.5 ? "-dark" : ""
      return root.iconRoot + "/" + icon + suffix + ".svg"
    }
    if (icon.charAt(0) === "/" || icon.slice(0, 2) === "~/" || icon.slice(0, 2) === "./")
      return icon.replace("~", Quickshell.env("HOME"))
    if (/\.(svg|png|jpg|jpeg|ico)$/i.test(icon)) return root.iconRoot + "/" + icon
    return ""  // glyph → drawn as Text
  }
  function queryIconIsImage(icon) {
    return root.queryIconSource(icon) !== ""
  }
  property var shell: null
  property var manifest: null

  // Plugin lifecycle hooks. The host calls open(payloadJson) after
  // `omarchy-shell shell summon omarchy.menu ...` and close() when hidden.
  property string pendingInitialMenu: "root"

  function open(payloadJson) {
    var payload = ({})
    try { payload = JSON.parse(payloadJson || "{}") } catch (e) { payload = ({}) }

    if (payload.fontFamily) root.fontFamily = payload.fontFamily
    // A shell that started mid-update may never have read the shipped menu
    // whole; reading it again here keeps the menu from opening empty.
    if (root.defaultMenuItems.length === 0) defaultMenuFile.reload()

    if (payload.mode === "keybindings") {
      root.openKeybindings()
    } else if (payload.mode === "select" || payload.mode === "input") {
      root.openDmenu(payload)
    } else {
      root.rebuildQueryPluginMap()
      root.openRoute(payload.initialMenu || payload.menu || "root")
    }
  }

  function close() {
    root.cancel()
  }

  function refresh() {
    defaultMenuFile.reload()
    userMenuFile.reload()
    languageFile.reload()
    menuCatalogFile.reload()
    root.refreshKeybindings()
    return "ok"
  }

  function ping() { return "ok" }

  property string fontFamily: Style.font.menuFamily
  // JSONC menu definitions. The shell parses both at startup and merges
  // the user file on top of the defaults, so the keybind → IPC → visible
  // path doesn't have to shell out to bash + jq on every open.
  property string defaultMenuPath: omarchyPath + "/default/omarchy/omarchy-menu.jsonc"
  property string userMenuPath: Quickshell.env("HOME") + "/.config/omarchy/extensions/omarchy-menu.jsonc"
  // Display language for the shipped rows. The code lives in
  // ~/.config/omarchy/language (omarchy-language owns it); a missing file
  // means English. The catalog at default/i18n/<code>/menu.json is applied
  // to the default items before the user extension merges on top, so a
  // user's own rows and retitles always win.
  property string language: "en"
  property var menuCatalog: ({})
  readonly property string languagePath: Quickshell.env("OMARCHY_LANGUAGE_FILE") || ((Quickshell.env("XDG_CONFIG_HOME") || (Quickshell.env("HOME") + "/.config")) + "/omarchy/language")
  property var defaultMenuItems: []
  property var userMenuItems: []
  // Whether each file has answered once, loaded or (the user's) missing. At
  // startup both arrive separately, and evaluating guards for the first alone
  // would run the whole batch twice; an open before then evaluates anyway.
  property bool defaultMenuSettled: false
  property bool userMenuSettled: false
  property bool opened: false
  property string mode: "menu"
  readonly property bool dmenuActive: mode === "select" || mode === "input" || mode === "keybindings"
  property string dmenuPrompt: ""
  property var dmenuOptions: []
  property string keybindingsRaw: ""
  property var keybindingsEntries: []
  property var keybindingsOptions: []
  property bool keybindingsLoaded: false
  property bool keybindingsRefreshPending: false
  property var displayRows: []
  property bool dmenuMultiple: false
  property var dmenuSelected: []
  // What the last confirmed change applied; a failed change returns the checks here.
  property var dmenuSaved: []
  property string dmenuChangeKey: ""
  property var dmenuOnChange: []
  property string selectionFile: ""
  property string doneFile: ""
  property int dmenuWidth: 300
  property int dmenuMaxHeight: 0
  // An input for a password: shown as bullets, which don't say what they are, so
  // the prompt stays above them. Never handed to an input method.
  readonly property bool dmenuSecret: mode === "input" && dmenuSecretRequested
  property bool dmenuSecretRequested: false
  property bool requestActive: false
  property bool rowsLoaded: false
  property string activeMenu: "root"
  property string filterText: ""
  // Resets of filterText reach the search line; its edits come back through setFilter.
  onFilterTextChanged: if (filterInput.text !== filterText) filterInput.text = filterText
  property int selectedIndex: 0
  property bool cursorActive: false
  // Rows with an `alt:` or `ctrl:` stand-in show and run it while held.
  property int heldModifiers: 0
  property int requestSerial: 0
  property int applySerial: 0
  property var items: ({})
  property var itemOrder: []
  property var navStack: []
  property var providersLoaded: ({})
  property var providerQueue: []
  property int providerRevision: 0

  // Shared application engine (entries, hidden filters, icons, launch,
  // removal), owned by the shell and also used by the standalone launcher.
  readonly property var appLibrary: root.shell ? root.shell.appLibrary : null
  property bool deleteConfirmOpen: false
  property var deleteTarget: null
  // Every way the menu closes (dismiss, pick, close()) lands here, so query
  // commands still running for it stop with it.
  onOpenedChanged: {
    heldModifiers = 0
    if (!opened) { deleteConfirmOpen = false; deleteTarget = null; cancelQueryPlugins() }
  }
  // Bound to the central [menu] section in shell.toml via Commons.Color.qml.
  // Each color already includes its alpha companion (composed in the
  // singleton), so consumers can drop them straight into a Rectangle.
  property color background: Commons.Color.menu.background
  property color foreground: Commons.Color.menu.text
  property color border: Commons.Color.menu.border
  property var borderSpec: Border.surfaceSpec("menu", "border", border, Math.max(1, Style.space(2)))
  property color scrim: Commons.Color.menu.scrim
  property color selectedBackground: Commons.Color.menu.selectedBackground
  property color selectedText: Commons.Color.menu.selectedText
  property color selectedBorder: Commons.Color.menu.selectedBorder
  property var selectedBorderSpec: Border.surfaceSpec("menu", "selected-border", selectedBorder, 0)
  readonly property real rowReservedBorderLeft: Border.left(selectedBorderSpec)
  readonly property real rowReservedBorderRight: Border.right(selectedBorderSpec)
  readonly property int cornerRadius: Style.cornerRadius
  property int contentMargin: Style.spacing.panelPadding
  property int headerHeight: Math.max(Style.space(34), Style.font.title + Style.spacing.controlPaddingY * 2)
  property int contentSpacing: Style.spacing.md
  // A theme's picture over the menu, from [menu] art.
  readonly property string art: root.dmenuActive ? "" : String(Border.value("menu", "art"))
  readonly property int artHeight: root.art === "" ? 0 : Style.space(Number(Border.value("menu", "art-height")))
  // What the card holds besides its rows.
  readonly property int cardChrome: contentMargin * 2 + Border.top(borderSpec) + Border.bottom(borderSpec) + headerHeight + (artHeight > 0 ? artHeight + contentSpacing : 0)
  property int baseRowHeight: Math.max(Style.space(50), Style.font.body + Style.spacing.rowPaddingX * 2)
  property int detailRowHeight: Math.max(Style.space(58), Style.font.body + Style.font.caption + Style.spacing.rowPaddingX * 2)
  // Rows with a two-line query result (heading label + bodySmall detail) need
  // more vertical room than a normal detail row, whose height only budgets for
  // body + caption. Otherwise the content overflows the card.
  property int queryRowHeight: Math.max(Style.space(62), Style.font.heading + Style.font.bodySmall + Style.spacing.rowPaddingX * 2 + Style.space(3))
  // How much of the first hidden row stays visible at the fold — enough to
  // read as a cut-off row rather than a bottom border.
  property int rowPeek: Math.round(baseRowHeight * 0.55)
  property int rowSpacing: Style.spacing.xs
  property int dividerHeight: Style.space(17)
  property bool searchDivider: false
  property int layoutSerial: 0
  readonly property var menuWidths: ({ "trigger.capture.screenrecord": 520, "appearance.font": 520, "update.kernel": 520, "setup.security.ssh": 360 })
  // The card grows with the typed query up to 80% of the monitor width (and
  // never past the layer), then the text inside elides with "…". Static menus
  // keep their configured widths.
  property int cardWidth: Math.min(root.baseCardWidth(), panel.roomAcross)
  function baseCardWidth() {
    if (root.dmenuActive) return Style.space(root.dmenuWidth)
    if (root.menuWidths[root.activeMenu]) return Style.space(root.menuWidths[root.activeMenu])
    var minW = Style.space(300)
    if (!root.filterText) return minW
    // Grow only once the query no longer fits the base width, so the card does
    // not jump wider on the first keystroke. The cap uses the monitor width,
    // not the layer width, so the card never resizes with its own result rows.
    var est = root.filterText.length * Math.round(Style.font.heading * 0.8) + Style.space(80)
    var monitorW = (panel.screen && panel.screen.width) ? panel.screen.width : panel.width
    var cap = isNaN(monitorW) ? Style.space(1200) : Math.round(monitorW * 0.8)
    return Math.min(cap, Math.max(minW, est))
  }
  property int visibleRowsHeight: root.dmenuActive ? dmenuRowListHeight(layoutSerial, filterText) : rowListHeight(layoutSerial, filterText, searchDivider)
  property int cardHeight: root.dmenuActive
    ? Math.min(cardChrome + (dmenuSecret ? secretLabel.height + contentSpacing : 0) + (mode === "input" ? 0 : contentSpacing + visibleRowsHeight), panel.room)
    : Math.min(cardChrome + contentSpacing + visibleRowsHeight, panel.room)

  function finishRequest(selection) {
    if (!root.requestActive || !root.doneFile) {
      root.opened = false
      return
    }

    var activeSelectionFile = root.selectionFile
    var activeDoneFile = root.doneFile
    root.requestActive = false
    root.selectionFile = ""
    root.doneFile = ""

    if (selection === null || selection === undefined) {
      resultProc.answer = ""
      resultProc.command = ["bash", "-c", ": > " + Util.shellQuote(activeDoneFile)]
    } else {
      // Over stdin, since any process can read another's arguments.
      resultProc.answer = String(selection) + "\n"
      resultProc.command = ["bash", "-c", "cat > " + Util.shellQuote(activeSelectionFile) + "; : > " + Util.shellQuote(activeDoneFile)]
    }
    resultProc.stdinEnabled = true
    resultProc.running = true
  }

  function runAction(action) {
    var command = String(action || "")
    if (!command) return

    var summon = MenuModel.summonAction(command)
    if (summon) {
      if (summon.id === "omarchy.menu") {
        root.open(summon.payload)
        return
      }
      if (root.shell && root.shell.summon(summon.id, summon.payload)) return
    }

    Util.execDetached(command)
  }

  function isSnapshotRow(itemId) {
    var entry = root.item(itemId)
    return !!(entry && entry.snapshotTitle)
  }

  function showsDetail(itemId, detail) {
    return !!detail && (root.filterText || root.dmenuActive || root.isSnapshotRow(itemId))
  }

  // Menu rows only surface their detail while a search is narrowing them;
  // dmenu rows and snapshots carry subtext that must always be visible.
  function rowHeightForDetail(row) {
    if (row && row.kind === "query") return root.queryRowHeight
    return row && root.showsDetail(row.itemId, row.detail) ? root.detailRowHeight : root.baseRowHeight
  }

  // Sections that open with a divider: drill-down matches under the current
  // menu's own, and the web fallback under the rows above it. rowListHeight
  // and the list's section delegate both count them through here.
  function sectionHasDivider(section) {
    return section === "drilldown" || section === "fallback"
  }

  // Height the card can devote to rows before running off the screen — or
  // past the frozen top edge once a search has pinned the card in place.
  // Uses panel.cardTop rather than effectiveCardTop: the centered top is
  // derived from the card height, which this value feeds.
  function availableRowsHeight() {
    var room = panel.cardTop >= 0 && !panel.button ? panel.height - panel.cardTop - Style.gapsOut : panel.room
    var available = room - root.cardChrome - root.contentSpacing
    // The starting menu sets the ceiling along with the offset: drilling into
    // a longer submenu scrolls behind the fold instead of growing the card.
    if (panel.maxRowsHeight >= 0) available = Math.min(available, panel.maxRowsHeight)
    // A card that swallows the whole screen reads as a page, not a menu.
    return Math.min(available, Math.round(panel.height * 0.7))
  }

  // When every row fits, the list gets its full height. When they don't,
  // the card must end mid-row: a clipped row is what tells the eye there is
  // more below the fold, so never come out even on a row boundary.
  function foldedListHeight(totals, available) {
    var count = totals.length
    if (count === 0) return root.baseRowHeight
    if (totals[count - 1] <= available) return totals[count - 1]

    var peek = root.rowPeek
    var full = 0
    while (full < count && totals[full] <= available) full++
    while (full > 1 && totals[full - 1] + root.rowSpacing + peek > available) full--
    if (full < 1) return Math.max(available, root.baseRowHeight)

    return totals[full - 1] + root.rowSpacing + peek
  }

  function rowListHeight(_serial, _filter, _divider) {
    var rows = root.displayRows
    if (rows.length === 0) return root.baseRowHeight

    var totals = []
    var total = 0
    var previousSection = ""

    for (var i = 0; i < rows.length; i++) {
      var row = rows[i]
      if (i > 0) total += root.rowSpacing
      if (root.sectionHasDivider(row.section) && previousSection !== row.section) total += root.dividerHeight
      total += root.rowHeightForDetail(row)
      previousSection = row.section
      totals.push(total)
    }

    return foldedListHeight(totals, availableRowsHeight())
  }

  function dmenuRowListHeight(_serial, _filter) {
    if (root.mode === "input") return 0
    var rows = root.displayRows
    if (rows.length === 0) return root.baseRowHeight

    var available = availableRowsHeight()
    if (root.dmenuMaxHeight > 0) available = Math.min(available, Style.space(root.dmenuMaxHeight))

    var totals = []
    var total = 0
    for (var i = 0; i < rows.length; i++) {
      if (i > 0) total += root.rowSpacing
      total += root.rowHeightForDetail(rows[i])
      totals.push(total)
    }

    return foldedListHeight(totals, available)
  }

  function item(id) {
    return root.items[id] || null
  }

  // ------------------------------------------------------------------
  // JSONC → normalized item array. Mirrors the bash bin's jq pipeline so
  // the on-disk authoring format stays untouched.
  // ------------------------------------------------------------------

  function stripJsonc(raw) {
    return MenuModel.stripJsonc(raw)
  }

  function normalizeAliases(value) {
    return MenuModel.normalizeAliases(value)
  }

  function normalizeItem(id, raw) {
    return MenuModel.normalizeItem(id, raw)
  }

  function parseMenuJsonc(raw) {
    return MenuModel.parseMenuJsonc(raw)
  }

  function parseCatalog(raw) {
    try {
      var parsed = JSON.parse(raw || "{}")
      return (parsed && typeof parsed === "object" && !Array.isArray(parsed)) ? parsed : ({})
    } catch (e) {
      return ({})
    }
  }

  function setLanguage(raw) {
    var code = String(raw || "").trim()
    if (!/^[a-z]{2,3}(-[A-Za-z]{2})?$/.test(code)) code = "en"
    if (root.language === code) return
    root.language = code
    menuCatalogFile.reload()
    keybindingsPreloadTimer.stop()
    keybindingsRefreshTimer.restart()
  }

  // Merge defaults + user extension. Later entries override earlier ones
  // on a per-key basis (so the user can tweak label/icon/action without
  // re-declaring the whole row).
  // Catalog-only rebuilds pass skipGuards: retitling rows cannot change any
  // when/checked answer, so re-running the guard batch would be pure waste.
  function rebuildItemsFromSources(skipGuards) {
    var translatedDefaults = MenuModel.applyTranslations(root.defaultMenuItems, root.menuCatalog)
    // The root row is injected by the merge (it has no JSONC entry), so its
    // "Go" label comes from the catalog's root entry; the merge only uses
    // it for the injected row, never over a user-supplied heading.
    var rootCatalog = root.menuCatalog.root
    var mergedMenu = MenuModel.mergeMenuSources(translatedDefaults, root.userMenuItems, rootCatalog && rootCatalog.label)
    root.providerRevision += 1
    root.providersLoaded = ({})
    root.providerQueue = []
    root.items = mergedMenu.items
    root.itemOrder = mergedMenu.itemOrder
    root.rowsLoaded = true
    if (!skipGuards && root.defaultMenuSettled && root.userMenuSettled) root.evaluateGuards()
    if (root.opened) {
      root.rebuildDisplay()
      if (!root.dmenuActive) {
        if (root.filterText.trim()) root.loadProvidersForSearch()
        else root.loadProviderForMenu(root.activeMenu)
      }
    }
  }

  // Each known provider is a tiny bash one-liner that enumerates a list and
  // emits one tab-delimited row per item: `label\tvalue\tcurrent`. The shell
  // turns those into menu items children of `menuId`. A `volatile` provider
  // re-runs every time its submenu is entered, so a font installed since the
  // shell started shows up without restarting it.
  readonly property var providers: ({
    "fonts": {
      script: "current=$(omarchy-font-current 2>/dev/null); omarchy-font-list 2>/dev/null | while read -r f; do [[ -z $f ]] && continue; printf '%s\\t%s\\t%s\\n' \"$f\" \"$f\" \"$current\"; done",
      icon: "",
      volatile: true,
      actionFor: function(value) { return "omarchy-font-set " + Util.shellQuote(value) }
    },
    "power-profiles": {
      script: "current=$(powerprofilesctl get 2>/dev/null); omarchy-powerprofiles-list 2>/dev/null | while read -r p; do [[ -z $p ]] && continue; printf '%s\\t%s\\t%s\\n' \"$p\" \"$p\" \"$current\"; done",
      icon: "\udb81\udc0b",
      // Profile names are powerprofilesctl ids; only the label is translated,
      // and the id stays searchable through searchTerms.
      labelFor: function(value) {
        if (value === "power-saver") return Commons.I18n.t("menu.powerProfilePowerSaver")
        if (value === "balanced") return Commons.I18n.t("menu.powerProfileBalanced")
        if (value === "performance") return Commons.I18n.t("menu.powerProfilePerformance")
        return value
      },
      actionFor: function(value) { return "omarchy-powerprofiles-set autodetect " + Util.shellQuote(value) }
    },
    // Terminal Effects is the screensaver Omarchy draws itself; the rest are
    // named after their folders, as themes are.
    "screensavers": {
      script: "current=$(omarchy-screensaver-current); omarchy-screensaver-list | while read -r s; do printf '%s\\t%s\\t%s\\n' \"$s\" \"$s\" \"$current\"; done",
      icon: "\udb84\udd04",
      volatile: true,
      labelFor: function(value) {
        if (value === "terminal-effects") return Commons.I18n.t("menu.screensaverTerminalEffects")
        return value.split("-").map(function(word) { return word.charAt(0).toUpperCase() + word.slice(1) }).join(" ")
      },
      actionFor: function(value) { return "omarchy-screensaver-set " + Util.shellQuote(value) }
    },
    // Kernel names are package names, the same in every language.
    "kernels": {
      script: "current=$(omarchy-kernel get 2>/dev/null); omarchy-kernel list 2>/dev/null | while read -r k; do [[ -z $k ]] && continue; printf '%s\\t%s\\t%s\\n' \"$k\" \"$k\" \"$current\"; done",
      icon: "\uf17c",
      volatile: true,
      actionFor: function(value) { return "omarchy-kernel set " + Util.shellQuote(value) }
    },
    // systemd-boot's snapshot entries, newest first, as omarchy-boot-sync
    // published them. Picking one boots it once; it can be restored from there.
    // On Limine, omarchy-snapshot list asks sudo for snapper's table, which a
    // menu has no terminal for.
    "snapshots": {
      script: "[[ $(omarchy-boot-backend) == systemd-boot ]] || exit 0; omarchy-snapshot list 2>/dev/null | while IFS=$'\\t' read -r n title; do [[ -z $n ]] && continue; printf '%s\\t%s\\t\\n' \"$title\" \"$n\"; done",
      icon: "\udb80\udc6f",
      volatile: true,
      actionFor: function(value) { return "omarchy-launch-floating-terminal-with-presentation omarchy-snapshot boot " + Util.shellQuote(value) }
    },
    // Rows carry a fourth field (the English name) so searching "danish"
    // finds the row labeled with its native name; mergeProviderRows turns
    // it into an alias.
    "languages": {
      script: "current=$(omarchy-language 2>/dev/null); omarchy-language list 2>/dev/null | while IFS=$'\\t' read -r name code english; do [[ -z $code ]] && continue; printf '%s\\t%s\\t%s\\t%s\\n' \"$name\" \"$code\" \"$current\" \"$english\"; done",
      icon: "\uf1ab",
      volatile: true,
      actionFor: function(value) { return "omarchy-language " + Util.shellQuote(value) }
    },
    "users": {
      script: "me=$(id -un); omarchy-user-list | while read -r u; do printf '%s\\t%s\\t%s\\n' \"$u\" \"$u\" \"$me\"; done",
      icon: "\uf007",
      volatile: true,
      actionFor: function(value) { return "omarchy-user-manage " + Util.shellQuote(value) }
    }
  })

  function slugify(value) {
    return MenuModel.slugify(value)
  }

  // The apps provider is QML-native: rows come from the shared AppLibrary
  // (DesktopEntries) instead of a bash enumeration, so they carry image
  // icons, launch feedback, and uninstall support like the launcher.
  function mergeAppRows() {
    if (!root.appLibrary) return

    var rows = root.appLibrary.sortedEntries("")
    var appRows = []
    for (var j = 0; j < rows.length; j++) {
      var entry = rows[j].entry
      var appId = String(entry.id || "")
      if (!appId) continue
      var subtext = root.appLibrary.entrySubtext(entry)
      var aliases = subtext ? [subtext] : []
      try {
        if (entry.keywords && typeof entry.keywords.join === "function") aliases = aliases.concat(entry.keywords)
      } catch (e) { }
      appRows.push({
        id: "apps." + appId,
        parent: "apps",
        kind: "app",
        icon: "",
        appIcon: String(entry.icon || ""),
        appId: appId,
        label: root.appLibrary.entryName(entry),
        title: "",
        target: "",
        description: subtext,
        action: "",
        provider: "",
        aliases: aliases,
        searchTerms: [],
        when: "",
        checked: "",
        disabled: "",
        order: 0
      })
    }

    var merged = MenuModel.mergeAppRows(root.items, root.itemOrder, appRows)
    root.items = merged.items
    root.itemOrder = merged.itemOrder
    if (root.opened) root.rebuildDisplay()
  }

  function startProviderForMenu(id) {
    var entry = root.item(id)
    if (!entry || !entry.provider || root.providersLoaded[id]) return
    if (entry.provider === "apps") {
      root.providersLoaded[id] = true
      root.mergeAppRows()
      return
    }
    var spec = root.providers[entry.provider]
    if (!spec) return

    root.providersLoaded[id] = true
    providerProc.menuId = id
    providerProc.providerKey = entry.provider
    providerProc.revision = root.providerRevision
    providerProc.collected = ""
    providerProc.command = ["bash", "-lc", spec.script]
    providerProc.running = true
  }

  function mergeProviderRows(rows, menuId, providerKey) {
    var spec = root.providers[providerKey]
    if (!spec) return
    var lines = String(rows || "").split("\n")
    var providerRows = []
    var takenIds = ({})
    for (var i = 0; i < lines.length; i++) {
      var line = lines[i].trim()
      if (!line) continue
      var parts = line.split("\t")
      var rawLabel = parts[0] || ""
      var titleParts = providerKey === "snapshots" ? MenuModel.snapshotTitleParts(rawLabel) : [rawLabel, ""]
      var label = spec.labelFor ? spec.labelFor(titleParts[0]) : titleParts[0]
      var value = parts[1] || parts[0] || ""
      var current = parts[2] || ""
      if (!label) continue
      // Distinct values can slugify alike — Fira Code and Fira-Code both give
      // fira-code — and a repeated id is dropped, which would silently lose a
      // row from the list. Nudge it until it is the row's own.
      var rowId = menuId + "." + root.slugify(value)
      while (takenIds[rowId]) rowId += "-"
      takenIds[rowId] = true

      providerRows.push({
        id: rowId,
        parent: menuId,
        kind: "action",
        icon: (value === current) ? "✓" : (spec.icon || ""),
        label: label,
        title: "",
        target: "",
        description: titleParts[1],
        snapshotTitle: providerKey === "snapshots" ? rawLabel : "",
        action: spec.actionFor(value),
        provider: "",
        aliases: [],
        searchTerms: (parts[3] ? [parts[3]] : []).concat(label !== rawLabel ? [rawLabel] : []),
        when: "",
        checked: "",
        disabled: "",
        order: 0
      })
    }
    var merged = MenuModel.swapProviderRows(root.items, root.itemOrder, menuId, providerRows)
    root.items = merged.items
    root.itemOrder = merged.itemOrder
    if (root.opened) root.rebuildDisplay()
  }

  function startNextProvider() {
    if (providerProc.running) return

    while (root.providerQueue.length > 0) {
      var id = root.providerQueue.shift()
      var entry = root.item(id)
      if (!entry || !entry.provider || root.providersLoaded[id]) continue

      root.startProviderForMenu(id)
      return
    }
  }

  // Entering a submenu is the one moment a volatile list is worth paying for
  // again: it may have been reshaped by the last pick from it. Search doesn't
  // invalidate, or every keystroke would restart the same enumeration.
  function invalidateVolatileProvider(id) {
    var entry = root.item(id)
    var spec = entry && entry.provider ? root.providers[entry.provider] : null
    if (spec && spec.volatile) root.providersLoaded[id] = false
  }

  function loadProviderForMenu(id) {
    var entry = root.item(id)
    if (!entry || !entry.provider || root.providersLoaded[id]) return

    // Native providers don't touch providerProc, so they never need to queue.
    if (entry.provider === "apps") {
      root.startProviderForMenu(id)
      return
    }

    if (providerProc.running) {
      if (root.providerQueue.indexOf(id) < 0) root.providerQueue = root.providerQueue.concat([id])
      return
    }

    root.startProviderForMenu(id)
  }

  function loadProvidersForSearch() {
    var active = root.item(root.activeMenu) ? root.activeMenu : "root"

    for (var i = 0; i < root.itemOrder.length; i++) {
      var entry = root.item(root.itemOrder[i])
      if (!entry || !entry.provider || root.providersLoaded[entry.id]) continue
      if (active !== "root" && entry.id !== active && !root.isDescendantOf(entry.id, active)) continue
      // A submenu its guard hides has no rows to search.
      if (!root.isVisible(entry)) continue

      root.loadProviderForMenu(entry.id)
    }
  }

  function depthFor(id) {
    return MenuModel.depthFor(root.items, id)
  }

  function pathFor(id) {
    return MenuModel.pathFor(root.items, id)
  }

  function parentPathFor(id) {
    return MenuModel.parentPathFor(root.items, id)
  }

  function isDescendantOf(id, ancestorId) {
    return MenuModel.isDescendantOf(root.items, id, ancestorId)
  }

  function childCount(id) {
    return MenuModel.childCount(root.items, root.itemOrder, id)
  }

  // Guarded items are hidden when their `when:` evaluates false. Static
  // submenus are also hidden when none of their descendants are visible;
  // provider-backed menus stay visible because their rows load on demand.
  function isVisible(entry) {
    return MenuModel.isVisible(root.items, root.itemOrder, root.whenResults, entry)
  }

  // Label with the ✓ marker baked in when `checked:` or `disabled:` evaluated
  // truthy.
  function labelFor(entry) {
    return MenuModel.labelFor(entry, root.checkedResults, root.disabledResults)
  }

  function searchableToken(value) {
    return MenuModel.searchableToken(value)
  }

  function leafIdFor(id) {
    return MenuModel.leafIdFor(id)
  }

  function nameSearchText(entry) {
    return MenuModel.nameSearchText(entry)
  }

  function termInSearchWords(term, text) {
    return MenuModel.termInSearchWords(term, text)
  }

  function descriptionTextMatches(query, text) {
    return MenuModel.descriptionTextMatches(query, text)
  }

  // Rows whose `disabled:` evaluated truthy stay listed but dimmed, and the
  // cursor steps over them.
  function isDisabled(entry) {
    return MenuModel.isDisabled(root.disabledResults, entry)
  }

  // A disabled row earns its place in the submenu it belongs to, where the
  // list around it is the point. Search is a list of what you can do, so it
  // leaves them out.
  function matchesQuery(entry, query, activeMenu) {
    return MenuModel.matchesQuery(root.items, entry, query, root.isVisible(entry) && !root.isDisabled(entry), activeMenu)
  }

  function searchScore(entry, query) {
    return MenuModel.searchScore(root.items, entry, query)
  }

  function displayRow(entry, detail, score, section) {
    return MenuModel.displayRow(root.items, root.itemOrder, root.checkedResults, root.disabledResults, entry, detail, score, section)
  }

  function rowSelectable(index) {
    if (index < 0 || index >= displayModel.count) return false
    return !displayModel.get(index).disabled
  }

  // First selectable row at or past `from`, continuing in the direction of
  // travel and wrapping. -1 when every row is disabled, which leaves the menu
  // with no cursor at all rather than one parked on a row Enter won't run.
  function nextSelectable(from, direction) {
    var count = displayModel.count
    if (count === 0) return -1

    var step = direction < 0 ? -1 : 1
    var index = ((from % count) + count) % count
    for (var i = 0; i < count; i++) {
      if (root.rowSelectable(index)) return index
      index = (index + step + count) % count
    }

    return -1
  }

  // Park the cursor on a selectable row after the rows underneath it changed.
  // A menu with nothing selectable in it -- every app in it already installed
  // -- shows no cursor at all, and grows one the moment a row can take it.
  function settleCursor() {
    var target = root.nextSelectable(root.selectedIndex, 1)
    root.selectedIndex = target >= 0 ? target : 0
    root.cursorActive = target >= 0
  }

  function rebuildDmenuDisplay() {
    displayModel.clear()
    root.searchDivider = false

    if (root.mode === "input") {
      root.displayRows = []
      layoutSerial += 1
      return
    }

    var rows = []
    if (root.dmenuMultiple && root.dmenuOnChange.length === 0) {
      rows.push({
        itemId: "dmenu.apply", disabled: false, kind: "dmenu", icon: "", iconFont: "",
        appIcon: "", appId: "", label: Commons.I18n.t("common.apply"), target: "",
        detail: Commons.I18n.tn("menu.selectedCount", root.dmenuSelected.length).arg(Commons.I18n.formatNumber(root.dmenuSelected.length)), path: "", childCount: 0,
        action: "", provider: "", score: -1, section: ""
      })
    }
    var query = root.filterText.trim().toLowerCase()
    for (var i = 0; i < root.dmenuOptions.length; i++) {
      // An option is "<label>", "<glyph>\t<label>", or
      // "<glyph>\t<label>\t<subtext>". The glyph never comes back with the
      // selection; the subtext renders under the label, filters alongside it,
      // and returns with the selection as a stable key for same-named rows.
      var parts = String(root.dmenuOptions[i] || "").split("\t")
      var icon = parts.length > 1 ? parts.shift() : ""
      var label = parts.shift() || ""
      var detail = parts.join("\t")
      if (query && label.toLowerCase().indexOf(query) < 0
          && detail.toLowerCase().indexOf(query) < 0) continue
      rows.push({
        itemId: "dmenu." + i,
        disabled: false,
        kind: "dmenu",
        icon: root.dmenuMultiple ? (root.dmenuSelected.indexOf(MenuModel.dmenuValue(root.dmenuOptions[i])) !== -1 ? "✓" : "○") : icon,
        iconFont: "",
        appIcon: "",
        appId: "",
        label: label,
        target: "",
        detail: detail,
        path: "",
        childCount: 0,
        action: "",
        provider: "",
        score: i,
        section: ""
      })
    }

    root.displayRows = rows
    if (rows.length > 0) displayModel.append(rows)
    layoutSerial += 1

    if (displayModel.count === 0) selectedIndex = 0
    else if (selectedIndex >= displayModel.count) selectedIndex = displayModel.count - 1
    else if (selectedIndex < 0) selectedIndex = 0

    Qt.callLater(function() {
      if (displayModel.count > 0) root.revealCursor()
    })
  }

  function updateDmenuChecks() {
    for (var i = 0; i < displayModel.count; i++) {
      var row = displayModel.get(i)
      if (row.itemId === "dmenu.apply") {
        displayModel.setProperty(i, "detail", Commons.I18n.tn("menu.selectedCount", root.dmenuSelected.length).arg(Commons.I18n.formatNumber(root.dmenuSelected.length)))
      } else if (row.kind === "dmenu") {
        var value = MenuModel.dmenuValue(root.dmenuOptions[Number(row.itemId.substring(6))])
        displayModel.setProperty(i, "icon", root.dmenuSelected.indexOf(value) !== -1 ? "✓" : "○")
      }
    }
  }

  function rebuildDisplay() {
    if (root.dmenuActive) {
      root.rebuildDmenuDisplay()
      return
    }

    displayModel.clear()

    if (!root.rowsLoaded) return

    var active = root.item(root.activeMenu) ? root.activeMenu : "root"
    root.activeMenu = active
    var rows = []
    var query = root.filterText.trim()
    root.searchDivider = false

    if (query) {
      var currentRows = []
      var drilldownRows = []

      for (var i = 0; i < root.itemOrder.length; i++) {
        var entry = root.item(root.itemOrder[i])
        if (!entry || entry.id === "root") continue
        if (!root.isDescendantOf(entry.id, active)) continue
        if (!root.matchesQuery(entry, query, active)) continue

        var detail = root.isSnapshotRow(entry.id) && entry.description ? entry.description : root.parentPathFor(entry.id)
        var row = root.displayRow(entry, detail, root.searchScore(entry, query))
        if (entry.parent === active) currentRows.push(row)
        else drilldownRows.push(row)
      }

      var searchSort = function(a, b) {
        if (a.score !== b.score) return a.score - b.score
        return a.path.localeCompare(b.path)
      }

      currentRows.sort(searchSort)
      drilldownRows.sort(searchSort)
      root.searchDivider = currentRows.length > 0 && drilldownRows.length > 0
      if (root.searchDivider) {
        for (var d = 0; d < drilldownRows.length; d++) drilldownRows[d].section = "drilldown"
      }
      rows = currentRows.concat(drilldownRows)
    } else {
      // A Alt stand-in shows in place of its row, never beside it.
      var altVariants = MenuModel.altVariantIds(root.items, root.itemOrder)
      for (var j = 0; j < root.itemOrder.length; j++) {
        var child = root.item(root.itemOrder[j])
        if (!child || child.parent !== active) continue
        if (altVariants[child.id]) continue
        if (!root.isVisible(child)) continue
        rows.push(root.displayRow(child, child.description, child.order))
      }

      // DesktopEntries can reorder its values when an application starts.
      // Keep the Apps menu alphabetical independently of provider refreshes.
      if (active === "apps") {
        rows.sort(function(a, b) {
          var aLabel = String(a.label || "").toLowerCase()
          var bLabel = String(b.label || "").toLowerCase()
          if (aLabel < bLabel) return -1
          if (aLabel > bLabel) return 1
          var aId = String(a.itemId || "")
          var bId = String(b.itemId || "")
          if (aId < bId) return -1
          if (aId > bId) return 1
          return 0
        })
      }
    }

    // Query-plugin rows: math and keyword results above the matches, the web
    // fallback below them behind a divider (none when it is the only row).
    var queryRows = root.queryRowsForDisplay(query)
    var topRows = []
    var fallbackRows = []
    for (var q = 0; q < queryRows.length; q++) {
      var queryRow = Object.assign({}, queryRows[q])
      if (queryRow.section === "fallback") fallbackRows.push(queryRow)
      else topRows.push(queryRow)
    }
    rows = topRows.concat(rows)
    if (rows.length === 0 && fallbackRows.length > 0) fallbackRows[0].section = ""
    rows = rows.concat(fallbackRows)

    root.displayRows = rows
    if (rows.length > 0) displayModel.append(rows)
    layoutSerial += 1

    root.settleCursor()

    Qt.callLater(function() {
      if (displayModel.count > 0) root.revealCursor()
    })
  }

  // Contain alone parks the cursor row flush with the viewport edge, hiding
  // the neighbor entirely and losing the fold affordance. Keep the next
  // hidden row peeking past the cursor in the direction of travel.
  function revealCursor() {
    if (displayModel.count === 0) return
    resultList.positionViewAtIndex(root.selectedIndex, ListView.Contain)

    var item = resultList.itemAtIndex(root.selectedIndex)
    if (!item) return

    var reach = root.rowPeek + root.rowSpacing
    if (root.selectedIndex < displayModel.count - 1) {
      var maxY = Math.max(resultList.originY, resultList.originY + resultList.contentHeight - resultList.height)
      var overhang = item.y + item.height + reach - (resultList.contentY + resultList.height)
      if (overhang > 0) resultList.contentY = Math.min(resultList.contentY + overhang, maxY)
    }
    if (root.selectedIndex > 0) {
      var underhang = resultList.contentY - (item.y - reach)
      if (underhang > 0) resultList.contentY = Math.max(resultList.contentY - underhang, resultList.originY)
    }
  }

  function select(delta) {
    if (displayModel.count === 0) return

    root.disarmPointer()
    var from = cursorActive ? selectedIndex + delta : (delta < 0 ? displayModel.count - 1 : 0)
    var target = root.nextSelectable(from, delta)
    if (target < 0) return

    cursorActive = true
    queryCursorAuto = false
    selectedIndex = target
    revealCursor()
  }

  function setFilter(nextFilter) {
    panel.freezeCardTop()
    root.filterText = nextFilter
    root.selectedIndex = 0
    root.cursorActive = root.mode !== "input"
    root.disarmPointer()
    root.queryCursorAuto = true
    root.rebuildDisplay()
    if (!root.dmenuActive && root.filterText.trim()) root.loadProvidersForSearch()
  }

  function setActiveMenu(id, pushHistory, fromPointer) {
    panel.freezeCardTop()
    if (!root.item(id)) id = "root"
    if (pushHistory && id !== root.activeMenu) root.navStack = root.navStack.concat([root.activeMenu])
    root.activeMenu = id
    root.filterText = ""
    root.selectedIndex = 0
    root.cursorActive = true
    if (fromPointer) pointerGate.allowInitialSample()
    else root.disarmPointer()
    root.rebuildDisplay()
    // A pointer that jumps onto a row and clicks in one event gets no hover on
    // the new row under it, so select that row from the click's own point.
    if (fromPointer && fromPointer.x !== undefined) root.selectUnderPointer(fromPointer)
    root.invalidateVolatileProvider(id)
    root.loadProviderForMenu(id)
  }

  function goBack() {
    if (root.activeMenu === "root") return false

    if (root.navStack.length > 0) {
      var previous = root.navStack[root.navStack.length - 1]
      root.navStack = root.navStack.slice(0, root.navStack.length - 1)
      root.setActiveMenu(previous, false)
      return true
    }

    var active = root.item(root.activeMenu)
    root.setActiveMenu((active && active.parent) ? active.parent : "root", false)
    return true
  }

  function activateIndex(index, fromPointer) {
    if (root.deleteConfirmOpen) return
    if (root.dmenuActive) {
      if (root.mode === "input") {
        root.applyDmenuSelection(root.filterText)
        return
      }
      if (index < 0 || index >= displayModel.count) return
      var picked = displayModel.get(index)
      if (root.mode === "keybindings") {
        var kbEntry = root.keybindingsEntries[Number(picked.itemId.substring(6))]
        applySerial = requestSerial
        opened = false
        filterText = ""
        if (kbEntry && kbEntry.dispatcher)
          Util.execArgv(["omarchy-menu-keybindings", "--dispatch", kbEntry.dispatcher, kbEntry.arg])
        return
      }
      if (root.dmenuMultiple) {
        if (picked.itemId === "dmenu.apply") {
          root.applyDmenuSelection(JSON.stringify(MenuModel.dmenuSelections(root.dmenuOptions, root.dmenuSelected)))
        } else {
          var value = MenuModel.dmenuValue(root.dmenuOptions[Number(picked.itemId.substring(6))])
          var selected = MenuModel.toggleDmenuSelection(selectionProc.requestedSelection(), value)
          if (root.dmenuOnChange.length > 0) {
            selectionProc.enqueue(selected)
          } else {
            root.dmenuSelected = selected
            root.updateDmenuChecks()
          }
        }
      } else {
        root.applyDmenuSelection(picked.detail ? picked.label + "\t" + picked.detail : picked.label)
      }
      return
    }

    if (!root.rowSelectable(index)) return

    var row = displayModel.get(index)
    if (row.kind === "menu" || row.kind === "link") {
      root.setActiveMenu(row.target || row.itemId, true, fromPointer)
    } else if (row.kind === "query") {
      // Live query-plugin result: copy or run per the plugin's action, then
      // close the menu the same way a normal action does.
      root.applySelected(row.itemId, row.action)
    } else if (row.kind === "app") {
      var appId = row.appId
      var label = row.label
      applySerial = requestSerial
      opened = false
      filterText = ""
      if (root.appLibrary) root.appLibrary.launch(appId, label)
    } else {
      var variant = root.heldVariantFor(row.itemId)
      if (variant) root.applySelected(variant.id, variant.action)
      else root.applySelected(row.itemId, row.action)
    }
  }

  // The stand-in for a row under the modifier held now: Alt first, then Ctrl.
  function heldVariantFor(id) {
    var entry = root.item(id)
    if (root.heldModifiers & Qt.AltModifier) {
      var alt = MenuModel.altVariant(root.items, root.whenResults, root.disabledResults, entry, "alt")
      if (alt) return alt
    }
    if (root.heldModifiers & Qt.ControlModifier)
      return MenuModel.altVariant(root.items, root.whenResults, root.disabledResults, entry, "ctrl")
    return null
  }

  function requestDeleteSelected() {
    if (!root.cursorActive || root.selectedIndex < 0 || root.selectedIndex >= displayModel.count) return
    var row = displayModel.get(root.selectedIndex)
    if (!row || row.kind !== "app") return
    root.deleteTarget = { appId: row.appId, label: row.label }
    deleteConfirm.selectedIndex = 1
    root.deleteConfirmOpen = true
  }

  function cancelDelete() {
    root.deleteConfirmOpen = false
    root.deleteTarget = null
    deleteConfirm.selectedIndex = 1
    root.disarmPointer()
    Qt.callLater(function() { filterInput.forceActiveFocus() })
  }

  function confirmDelete() {
    var target = root.deleteTarget
    root.deleteConfirmOpen = false
    root.deleteTarget = null
    if (!target) return
    // The menu stays open: the app drops out of the list once it is gone, and
    // only an uninstall that asks for a password closes it.
    deleteConfirm.selectedIndex = 1
    root.disarmPointer()
    Qt.callLater(function() { filterInput.forceActiveFocus() })
    if (root.appLibrary) root.appLibrary.remove(target.appId, target.label)
  }

  function applyDmenuSelection(value) {
    applySerial = requestSerial
    opened = false
    filterText = ""
    root.finishRequest(value)
  }

  function applySelected(id, action) {
    if (!id) { cancel(); return }

    applySerial = requestSerial
    opened = false
    filterText = ""
    root.runAction(action)
  }

  function cancel() {
    if (root.dmenuActive) root.finishRequest(null)
    opened = false
    filterText = ""
  }

  // ------------------------------------------------------------------
  // Live query plugins (Alfred/Raycast-style inline results)
  //
  // While the user types a free-text query, registered plugins run a command
  // and surface a row each. Math and keyword plugins sit above the normal
  // search matches, so the calculator result is the default row; web search is
  // the fallback below them (on top when nothing else matches). Plugins come
  // from three sources, lowest precedence first:
  //   1. the built-in definitions below
  //   2. user plugins in $HOME/.config/omarchy/query-plugins.json
  //   3. enabled/language preferences in
  //      $HOME/.config/omarchy/extensions/query-plugins-prefs.jsonc
  // The pure decision/row logic lives in MenuModel.js so the test suite can
  // exercise it under Node; this file owns the processes and displayModel.
  // ------------------------------------------------------------------

  readonly property string queryPluginsPath: Quickshell.env("HOME") + "/.config/omarchy/query-plugins.json"
  readonly property string queryPluginPrefsPath: Quickshell.env("HOME") + "/.config/omarchy/extensions/query-plugins-prefs.jsonc"
  // A plugin command that has not answered by then is killed and its row dropped.
  readonly property int queryPluginTimeoutSeconds: 5

  // `builtin: true` resolves `command` under $OMARCHY_PATH/bin; user plugins
  // run their command as configured (absolute path or a name on PATH).
  readonly property var queryPlugins: ([
    {
      id: "omarchy.query.calc",
      kind: "math",
      icon: "calc",
      enabled: true,
      action: "copy",
      command: "omarchy-query-calc",
      builtin: true
    },
    {
      id: "omarchy.query.web",
      kind: "web",
      icon: "search",
      enabled: true,
      action: "run",
      command: "omarchy-query-web",
      args: "url",
      builtin: true
    }
  ])

  // id -> { enabled?, language } from the user prefs file; enabled only when set there.
  property var queryPluginPrefs: ({})
  property var userQueryPlugins: []
  // id -> plugin definition merged from built-ins + user file + prefs.
  property var queryPluginMap: ({})
  // Bumped on every cancel, so a runner from an older query is ignored.
  property int queryPluginRevision: 0
  // id -> Process for the current query.
  property var queryRunners: ({})
  // Ranked rows for the current query: disabled placeholders until their
  // command answers. rebuildDisplay places them around the search matches, so
  // provider merges that rebuild the list mid-query keep them.
  property var queryRows: []
  // The query queryRows belong to ("" when none are active).
  property string queryRowsFor: ""
  // While the user has not moved the cursor since typing, a result that lands
  // takes the cursor, so one Enter acts on it.
  property bool queryCursorAuto: true

  function loadQueryPluginPrefs(raw) {
    var parsed
    try {
      parsed = JSON.parse(root.stripJsonc(raw))
    } catch (e) {
      return
    }
    if (!parsed || typeof parsed !== "object" || Array.isArray(parsed)) return
    root.queryPluginPrefs = MenuModel.queryPluginPrefs(parsed)
    root.rebuildQueryPluginMap()
  }

  function loadUserQueryPlugins(raw) {
    var arr
    try {
      arr = JSON.parse(root.stripJsonc(raw))
    } catch (e) {
      return
    }
    if (!Array.isArray(arr)) return
    var list = []
    for (var i = 0; i < arr.length; i++) {
      var p = arr[i]
      if (p && p.id && p.kind && p.command) list.push(p)
    }
    root.userQueryPlugins = list
    root.rebuildQueryPluginMap()
  }

  function rebuildQueryPluginMap() {
    var map = ({})
    var sources = root.queryPlugins.concat(root.userQueryPlugins)
    for (var i = 0; i < sources.length; i++) map[sources[i].id] = JSON.parse(JSON.stringify(sources[i]))
    var ids = Object.keys(map)
    for (var m = 0; m < ids.length; m++) {
      var pref = root.queryPluginPrefs[ids[m]]
      if (!pref) continue
      if (typeof pref.enabled === "boolean") map[ids[m]].enabled = pref.enabled
      if (pref.language) map[ids[m]].language = pref.language
    }
    var changed = JSON.stringify(map) !== JSON.stringify(root.queryPluginMap)
    root.queryPluginMap = map
    // Rows and runs for the current query came from the old definitions: a
    // plugin disabled mid-query must not stay selectable or finish into a row.
    if (changed && root.queryRowsFor) {
      root.cancelQueryPlugins()
      if (root.opened) root.rebuildDisplay()
    }
  }

  function queryPluginsForQuery(query) {
    return MenuModel.queryPluginsForQuery(root.queryPluginMap, query)
  }

  function queryTranslate(key, english) {
    return Commons.I18n.t(key, english)
  }

  function queryPluginLanguage(plugin) {
    return plugin.language || root.language || "en"
  }

  function queryPluginBin(plugin) {
    return plugin.builtin ? (root.omarchyPath + "/bin/" + plugin.command) : plugin.command
  }

  // Query rows to place around the search matches for `query`, starting the
  // plugins when the query changed. Same-query rebuilds (provider merges)
  // reuse the rows and runs already in flight.
  function queryRowsForDisplay(query) {
    if (root.dmenuActive || !query) {
      if (root.queryRowsFor) root.cancelQueryPlugins()
      return []
    }
    if (query !== root.queryRowsFor) root.startQueryPlugins(query)
    return root.queryRows
  }

  function startQueryPlugins(query) {
    root.cancelQueryPlugins()
    root.queryRowsFor = query
    var plugins = root.queryPluginsForQuery(query)
    var rows = []
    var runners = ({})
    for (var i = 0; i < plugins.length; i++) {
      var p = plugins[i]
      var runner = root.makeQueryRunner(p, query, root.queryPluginRevision)
      if (!runner) continue
      runners[p.id] = runner
      var placeholder = MenuModel.queryPluginRow(p, query, "", root.queryPluginLanguage(p), root.queryTranslate)
      placeholder.disabled = true
      rows.push(placeholder)
    }
    root.queryRunners = runners
    root.queryRows = rows
  }

  function makeQueryRunner(plugin, query, revision) {
    // Per-runner state travels as properties: closures can't cross the
    // createQmlObject string boundary. SplitParser drops each newline, so the
    // handler puts it back to keep multi-line output intact.
    var proc = Qt.createQmlObject(
      "import Quickshell.Io; import QtQuick; Process { " +
      "property string collected: \"\"; " +
      "property string pluginId: \"\"; " +
      "property string queryText: \"\"; " +
      "property int rev: 0; " +
      "stdout: SplitParser { onRead: function(d) { collected += d + \"\\n\" } } " +
      "onExited: function(exitCode) { root.finishQueryRunner(pluginId, queryText, collected, rev, exitCode) } }",
      root, "queryRunner"
    )
    if (!proc) return null
    proc.pluginId = plugin.id
    proc.queryText = query
    proc.rev = revision
    // The web plugin only computes the URL while typing (--print); the browser
    // opens on Enter through the row's action.
    var args = plugin.args === "url" ? ["--print", query] : [query]
    proc.command = ["timeout", String(root.queryPluginTimeoutSeconds), root.queryPluginBin(plugin)].concat(args)
    proc.running = true
    return proc
  }

  function queryRowAction(plugin, query, value) {
    if (plugin.action === "copy") return "printf '%s' " + Util.shellQuote(value) + " | wl-copy"
    if (plugin.action !== "run") return ""
    // Web plugins print a URL; Enter opens it as a web app. Other run plugins
    // execute their own command again with the same query.
    if (plugin.kind === "web") return Util.shellQuote(root.omarchyPath + "/bin/omarchy-launch-webapp") + " " + Util.shellQuote(value)
    return Util.shellQuote(root.queryPluginBin(plugin)) + " " + Util.shellQuote(query)
  }

  // A runner finished: fill its placeholder in place, or drop it when the
  // command failed or printed nothing useful.
  function finishQueryRunner(pluginId, query, out, rev, exitCode) {
    var runner = root.queryRunners[pluginId]
    if (rev !== root.queryPluginRevision) return
    if (runner) {
      delete root.queryRunners[pluginId]
      runner.destroy()
    }

    var plugin = root.queryPluginMap[pluginId]
    var value = String(out || "").replace(/\s+$/, "").replace(/^\n+/, "")
    var failed = !plugin || exitCode !== 0 || !value.trim() || value === "Error" || value.indexOf("Error:") === 0
    var itemId = pluginId + ".result"
    var rows = root.queryRows.slice()
    var rowIndex = -1
    for (var i = 0; i < rows.length; i++) {
      if (rows[i].itemId === itemId) { rowIndex = i; break }
    }
    if (rowIndex < 0) return

    var filled = null
    if (failed) {
      rows.splice(rowIndex, 1)
    } else {
      filled = MenuModel.queryPluginRow(plugin, query, value, root.queryPluginLanguage(plugin), root.queryTranslate)
      filled.action = root.queryRowAction(plugin, query, value)
      rows[rowIndex] = filled
    }
    root.queryRows = rows

    var nextDisplayRows = root.displayRows.slice()
    for (var j = 0; j < displayModel.count; j++) {
      var shown = displayModel.get(j)
      if (shown.kind !== "query" || shown.itemId !== itemId) continue
      if (filled) {
        // Show it in the section it was placed with (a lone fallback has
        // none), leaving the stored row's own section for later rebuilds.
        var display = Object.assign({}, filled)
        display.section = shown.section
        displayModel.set(j, display)
        if (j < nextDisplayRows.length) nextDisplayRows[j] = display
      } else {
        displayModel.remove(j)
        if (j < nextDisplayRows.length) nextDisplayRows.splice(j, 1)
        if (j < root.selectedIndex) root.selectedIndex -= 1
        if (displayModel.count > 0 && displayModel.get(0).section === "fallback") {
          displayModel.setProperty(0, "section", "")
          if (nextDisplayRows.length > 0) nextDisplayRows[0] = Object.assign({}, nextDisplayRows[0], { section: "" })
        }
      }
      break
    }
    root.displayRows = nextDisplayRows
    root.layoutSerial += 1

    if (root.queryCursorAuto) root.selectedIndex = 0
    if (root.queryCursorAuto || !root.cursorActive) root.settleCursor()
  }

  function cancelQueryPlugins() {
    root.queryPluginRevision += 1
    var ids = Object.keys(root.queryRunners)
    for (var i = 0; i < ids.length; i++) {
      var r = root.queryRunners[ids[i]]
      try { r.running = false; r.destroy() } catch (e) { }
    }
    root.queryRunners = ({})
    root.queryRows = []
    root.queryRowsFor = ""
  }

  function openExistingMenu(initialMenu) {
    requestSerial += 1
    mode = "menu"
    requestActive = false
    selectionFile = ""
    doneFile = ""
    activeMenu = root.item(initialMenu) ? initialMenu : "root"
    navStack = []
    filterText = ""
    selectedIndex = 0
    cursorActive = true
    root.disarmPointer()
    root.evaluateGuards()
    opened = true
    rebuildDisplay()
    invalidateVolatileProvider(activeMenu)
    loadProviderForMenu(activeMenu)
    // The shell may start before first-install packages have finished placing
    // their icons. Refresh here even when the desktop entry list did not change.
    if (root.appLibrary) root.appLibrary.refreshIcons()

    Qt.callLater(function() { filterInput.forceActiveFocus() })
  }

  function openDmenu(payload) {
    requestSerial += 1
    mode = payload.mode === "input" ? "input" : "select"
    dmenuPrompt = String(payload.prompt || (mode === "input" ? Commons.I18n.t("menu.inputPrompt") : Commons.I18n.t("menu.selectPrompt")))
    dmenuOptions = Array.isArray(payload.options) ? payload.options : []
    dmenuMultiple = mode === "select" && payload.multiple === true
    dmenuOnChange = dmenuMultiple && Array.isArray(payload.onChange)
      && payload.onChange.every(function(arg) { return typeof arg === "string" }) ? payload.onChange : []
    dmenuChangeKey = String(payload.changeKey || JSON.stringify(dmenuOnChange))
    dmenuSelected = MenuModel.dmenuSelections(dmenuOptions, Array.isArray(payload.selected) ? payload.selected : [], dmenuOnChange.length > 0)
    dmenuSaved = dmenuSelected
    if (dmenuOnChange.length > 0)
      dmenuSelected = MenuModel.dmenuSelections(dmenuOptions, selectionProc.requestedSelection(), true)
    selectionFile = String(payload.selectionFile || "")
    doneFile = String(payload.doneFile || "")
    requestActive = !!doneFile
    dmenuWidth = Math.max(1, Number(payload.width || 300))
    dmenuMaxHeight = Math.max(0, Number(payload.maxHeight || 0))
    dmenuSecretRequested = payload.secret === true
    activeMenu = "root"
    navStack = []
    filterText = ""
    selectedIndex = 0
    cursorActive = mode !== "input"
    root.disarmPointer()
    opened = true
    rebuildDisplay()

    Qt.callLater(function() { filterInput.forceActiveFocus() })
  }

  function keybindingsTitle() {
    var entry = root.item("learn.keybindings")
    return (entry && entry.label) ? entry.label : "Keybindings"
  }

  function refreshKeybindings() {
    if (keybindingsProc.running) {
      root.keybindingsRefreshPending = true
      return
    }
    root.keybindingsRefreshPending = false
    keybindingsProc.collected = ""
    keybindingsProc.command = ["omarchy-menu-keybindings", "--records"]
    keybindingsProc.running = true
  }

  function openKeybindings() {
    requestSerial += 1
    mode = "keybindings"
    dmenuPrompt = root.keybindingsTitle()
    dmenuOptions = root.keybindingsOptions
    dmenuMultiple = false
    dmenuOnChange = []
    dmenuChangeKey = ""
    dmenuSelected = []
    dmenuSaved = []
    selectionFile = ""
    doneFile = ""
    requestActive = false
    dmenuWidth = 800
    dmenuMaxHeight = 500
    activeMenu = "root"
    navStack = []
    filterText = ""
    selectedIndex = 0
    cursorActive = true
    panel.cardTop = -1
    panel.maxRowsHeight = -1
    root.disarmPointer()
    opened = true
    rebuildDisplay()
    keybindingsPreloadTimer.stop()
    root.refreshKeybindings()

    Qt.callLater(function() { filterInput.forceActiveFocus() })
  }
  ListModel { id: displayModel }

  // ----------------------------------------------------------- route surface
  //
  // The menu is opened through the standard plugin lifecycle:
  // `omarchy-shell shell summon omarchy.menu '{"menu":"system"}'`.
  // Callers may pass a real id (`system`, `setup.power`) or an alias declared
  // in JSONC (`power`, `reminder-set`). Unknown strings fall through to the
  // id-as-route behavior so misspellings still attempt to open the literal id.
  function resolveRoute(input) {
    return MenuModel.resolveRoute(root.items, root.itemOrder, input)
  }

  function openRoute(initialMenu) {
    var id = root.resolveRoute(initialMenu)
    var entry = root.items[id]
    // If the resolved id is an action (i.e. the user invoked an alias for
    // a leaf, e.g. `omarchy menu summon screenrecord-stop`), run it directly
    // instead of opening an action with no children.
    if (entry && entry.kind === "action" && entry.action) {
      root.cancel()
      root.runAction(entry.action)
      return "ok"
    }
    // If it's a link (a redirect to another menu), follow the link.
    if (entry && entry.kind === "link" && entry.target) id = entry.target
    root.pendingInitialMenu = id
    root.openExistingMenu(id)
    return "ok"
  }

  function disarmPointer() {
    pointerGate.reset()
  }

  function selectUnderPointer(point) {
    resultList.forceLayout()
    var at = resultList.contentItem.mapFromItem(null, point.x, point.y)
    var index = resultList.indexAt(at.x, at.y)
    var item = resultList.itemAtIndex(index)
    if (item) root.selectFromPointer(index, item, item.mapFromItem(null, point.x, point.y))
  }

  function selectFromPointer(index, item, mouse) {
    if (!pointerGate.moved(item, mouse)) return
    if (!root.rowSelectable(index)) return
    root.cursorActive = true
    root.queryCursorAuto = false
    root.selectedIndex = index
  }

  Process {
    id: providerProc
    property string menuId: ""
    property string providerKey: ""
    property string collected: ""
    property int revision: 0
    stdout: SplitParser {
      onRead: function(data) { providerProc.collected += data + "\n" }
    }
    onExited: {
      if (providerProc.revision === root.providerRevision) {
        root.mergeProviderRows(providerProc.collected, providerProc.menuId, providerProc.providerKey)
        if (root.filterText.trim()) root.loadProvidersForSearch()
      }
      root.startNextProvider()
    }
  }

  Process {
    id: selectionProc
    property int serial: 0
    property string changeKey: ""
    property var selected: []
    property var queue: []
    property string collected: ""

    function requestedSelection() {
      for (var i = queue.length - 1; i >= 0; i--) {
        if (queue[i].key === root.dmenuChangeKey) return queue[i].selected
      }
      if (running && changeKey === root.dmenuChangeKey) return selected
      return root.dmenuSelected
    }

    function enqueue(values) {
      var selected = MenuModel.dmenuSelections(root.dmenuOptions, values, true)
      queue = queue.concat([{
        serial: root.requestSerial, key: root.dmenuChangeKey, selected: selected,
        command: root.dmenuOnChange.concat([JSON.stringify(selected)])
      }])
      if (!running) startNext()
    }

    function startNext() {
      if (queue.length === 0) return
      var change = queue[0]
      queue = queue.slice(1)
      serial = change.serial
      changeKey = change.key
      selected = change.selected
      collected = ""
      command = change.command
      running = true
    }

    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: selectionProc.collected = text
    }
    onExited: function(exitCode) {
      if (changeKey === root.dmenuChangeKey && root.dmenuActive && root.dmenuOnChange.length > 0) {
        if (exitCode === 0) {
          var applied = selected
          if (collected.trim()) {
            try { applied = JSON.parse(collected) } catch (error) { applied = root.dmenuSelected }
          }
          if (Array.isArray(applied))
            root.dmenuSelected = MenuModel.dmenuSelections(root.dmenuOptions, applied, true)
          root.dmenuSaved = root.dmenuSelected
        } else {
          root.dmenuSelected = root.dmenuSaved
        }
        root.updateDmenuChecks()
      }
      startNext()
    }
  }

  Process {
    id: resultProc
    property string answer: ""
    stdinEnabled: true
    onStarted: {
      write(answer)
      answer = ""
      stdinEnabled = false
    }
    onExited: {
      if (root.applySerial === root.requestSerial)
        root.opened = false
    }
  }

  // Keep keybinding records warm in memory so SUPER+K opens on the first frame
  // with no subprocess in the open path. Preloaded once after startup settles
  // and refreshed on Hyprland config/layout changes or language switches.
  Process {
    id: keybindingsProc
    property string collected: ""
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: keybindingsProc.collected = text
    }
    onExited: function(exitCode, exitStatus) {
      if (exitCode === 0 && exitStatus === 0 && keybindingsProc.collected.length > 0) {
        var firstLoad = !root.keybindingsLoaded
        if (keybindingsProc.collected !== root.keybindingsRaw) {
          var parsed = MenuModel.parseKeybindingsRecords(keybindingsProc.collected)
          root.keybindingsRaw = keybindingsProc.collected
          root.keybindingsEntries = parsed.entries
          root.keybindingsOptions = parsed.options
          root.keybindingsLoaded = true
          if (root.opened && root.mode === "keybindings") {
            if (firstLoad) {
              panel.cardTop = -1
              panel.maxRowsHeight = -1
            }
            root.dmenuOptions = root.keybindingsOptions
            root.rebuildDisplay()
          }
        } else if (firstLoad) {
          root.keybindingsLoaded = true
        }
      }
      if (root.keybindingsRefreshPending) Qt.callLater(function() { root.refreshKeybindings() })
    }
  }

  Timer {
    id: keybindingsPreloadTimer
    interval: 1000
    repeat: false
    running: true
    onTriggered: root.refreshKeybindings()
  }

  Timer {
    id: keybindingsRefreshTimer
    interval: 250
    repeat: false
    onTriggered: root.refreshKeybindings()
  }

  Connections {
    target: Hyprland
    function onRawEvent(event) {
      if (!event || !event.name) return
      var name = String(event.name)
      if (name === "configreloaded" || name.indexOf("activelayout") !== -1)
        keybindingsRefreshTimer.restart()
    }
  }

  PointerMoveGate {
    id: pointerGate
    referenceItem: card
  }

  Connections {
    target: root.appLibrary
    function onAppsChanged() {
      if (root.providersLoaded["apps"]) root.mergeAppRows()
    }
    function onRemovalNeedsTerminal() {
      if (root.opened) root.cancel()
    }
  }

  // The JSONC sources are watched so live edits to the default file (or the
  // user extension at ~/.config/omarchy/extensions/omarchy-menu.jsonc) take
  // effect without restarting the shell.
  FileView {
    id: defaultMenuFile
    path: root.defaultMenuPath
    watchChanges: true
    printErrors: false
    onLoaded: { root.defaultMenuItems = MenuModel.keepMenuRows(root.defaultMenuItems, text(), true); root.defaultMenuSettled = true; root.rebuildItemsFromSources() }
    // A user file that loaded first held its evaluation for this one.
    onLoadFailed: { root.defaultMenuSettled = true; if (root.userMenuSettled) root.evaluateGuards() }
    onFileChanged: reload()
  }

  FileView {
    id: userMenuFile
    path: root.userMenuPath
    watchChanges: true
    printErrors: false
    onLoaded: { root.userMenuItems = MenuModel.keepMenuRows(root.userMenuItems, text(), false); root.userMenuSettled = true; root.rebuildItemsFromSources() }
    onLoadFailed: { root.userMenuItems = []; root.userMenuSettled = true; root.rebuildItemsFromSources() }
    onFileChanged: reload()
  }

  // The language choice and its catalog are watched the same way, so
  // picking a language under Setup retitles the menu with no shell restart.
  FileView {
    id: languageFile
    path: root.languagePath
    watchChanges: true
    printErrors: false
    onLoaded: root.setLanguage(text())
    onLoadFailed: root.setLanguage("")
    onFileChanged: reload()
  }

  FileView {
    id: menuCatalogFile
    path: root.omarchyPath + "/default/i18n/" + root.language + "/menu.json"
    watchChanges: true
    printErrors: false
    onLoaded: { root.menuCatalog = root.parseCatalog(text()); root.rebuildItemsFromSources(true) }
    onLoadFailed: { root.menuCatalog = ({}); root.rebuildItemsFromSources(true) }
    onFileChanged: reload()
  }

  // Live query-plugin sources: a single user plugin file and a prefs file. Both
  // are watched so edits take effect without restarting the shell.
  FileView {
    id: userQueryPluginsFile
    path: root.queryPluginsPath
    watchChanges: true
    printErrors: false
    onLoaded: root.loadUserQueryPlugins(text())
    onLoadFailed: { root.userQueryPlugins = []; root.rebuildQueryPluginMap() }
    onFileChanged: reload()
  }

  FileView {
    id: queryPluginPrefsFile
    path: root.queryPluginPrefsPath
    watchChanges: true
    printErrors: false
    onLoaded: root.loadQueryPluginPrefs(text())
    onLoadFailed: { root.queryPluginPrefs = ({}); root.rebuildQueryPluginMap() }
    onFileChanged: reload()
  }

  // ---------------------------------------------------------------- guards
  //
  // `when:` (visibility) and `checked:` (✓ marker) are bash expressions the
  // shell wasn't allowed to evaluate before the perf rewrite. Now the shell
  // batches them into one bash subprocess per (re)load so the open path
  // never has to wait on them.

  property var whenResults: ({})       // id → true|false (allow visibility)
  property var checkedResults: ({})    // id → true|false (show ✓)
  property var disabledResults: ({})   // id → true|false (dim, skip cursor)
  property bool guardsPending: false

  function evaluateGuards() {
    // Process ignores a command change while it is running, and `collected`
    // belongs to the run in flight, so a second evaluation cannot overwrite
    // the first: it would throw away the lines already read and never start.
    // The surviving tail then lands as the whole answer, and every id lost
    // with it goes back to showing, since a `when:` only hides on an explicit
    // false. Wait for the run in flight and evaluate once it lands instead.
    if (guardProc.running) {
      root.guardsPending = true
      return
    }
    root.guardsPending = false

    var script = MenuModel.guardScript(root.items)
    if (!script) {
      root.whenResults = ({})
      root.checkedResults = ({})
      root.disabledResults = ({})
      return
    }
    guardProc.collected = ""
    guardProc.command = ["bash", "-lc", script]
    guardProc.running = true
  }

  Process {
    id: guardProc
    property string collected: ""
    stdout: SplitParser {
      onRead: function(data) { guardProc.collected += data + "\n" }
    }
    onExited: function(exitCode, exitStatus) {
      // A batch that was killed rather than finished has only told us about
      // the rows it reached, and a row whose `when:` went unanswered shows.
      // Keep the last complete set rather than let a half-read one through.
      // A signal leaves the exit code at 0, so the status is what tells us.
      if (exitCode !== 0 || exitStatus !== 0) {
        if (root.guardsPending) Qt.callLater(function() { root.evaluateGuards() })
        return
      }

      var nextWhen = ({})
      var nextChecked = ({})
      var nextDisabled = ({})
      var lines = guardProc.collected.split("\n")
      for (var i = 0; i < lines.length; i++) {
        var line = lines[i].trim()
        if (!line) continue
        var colon = line.lastIndexOf(":")
        if (colon < 0) continue
        var value = line.substring(colon + 1) === "1"
        var rest = line.substring(0, colon)
        var tagAt = rest.lastIndexOf(":")
        if (tagAt < 0) continue
        var id = rest.substring(0, tagAt)
        var tag = rest.substring(tagAt + 1)
        if (tag === "w") nextWhen[id] = value
        else if (tag === "c") nextChecked[id] = value
        else if (tag === "d") nextDisabled[id] = value
      }
      root.whenResults = nextWhen
      root.checkedResults = nextChecked
      root.disabledResults = nextDisabled
      if (root.opened) root.rebuildDisplay()
      // Run the evaluation that had to stand aside. Deferred by a turn so the
      // process is settled before its command is set again.
      if (root.guardsPending) Qt.callLater(function() { root.evaluateGuards() })
    }
  }
  OverlayWindow {
    id: panel
    shown: root.opened && root.rowsLoaded
    WlrLayershell.namespace: "omarchy-menu"

    // The card opens centered exactly as always. The first search keystroke
    // or submenu move freezes the top line where it currently sits — from
    // then on the card grows and shrinks downward instead of re-centering
    // on every resize, which made the menu jump around. The rows height is
    // frozen at the same moment, so the starting menu also caps how tall the
    // card may grow from there. Closing or changing screens unfreezes both.
    property int cardTop: -1
    property int maxRowsHeight: -1
    readonly property int centeredTop: Math.max(Style.gapsOut, Math.round((height - root.cardHeight) / 2))
    readonly property int effectiveCardTop: cardTop >= 0 ? cardTop : centeredTop
    function freezeCardTop() {
      if (root.mode === "keybindings" && !root.keybindingsLoaded) return
      if (shown && cardTop < 0) {
        cardTop = effectiveCardTop
        maxRowsHeight = root.visibleRowsHeight
      }
    }
    onShownChanged: if (!shown) { cardTop = -1; maxRowsHeight = -1 }

    // The bar's menu button on this output, if its `attached` setting holds the
    // menu against it. The card then keeps to the bar's edge as it changes size.
    readonly property var bar: root.shell && root.shell.bar ? root.shell.bar : null
    readonly property var button: {
      if (!targetScreen || root.dmenuActive || !bar || bar.barHidden || typeof bar.moduleWidgets !== "function") return null
      return bar.moduleWidgets("omarchy.menu").find(function(widget) {
        var window = widget.QsWindow.window
        return widget.visible && widget.setting("attached", false) === true && window && window.screen && window.screen.name === targetScreen.name
      }) || null
    }
    readonly property int barThickness: button ? bar.barSizeFor(targetScreen.name) : 0
    readonly property int roomAcross: width - Style.gapsOut * 2 - (button && button.vertical ? barThickness : 0)
    readonly property int room: height - Style.gapsOut * 2 - (button && !button.vertical ? barThickness : 0)

    // Lined up with the button's near end, or its far end past the middle.
    function besideButton(start, size, cardSize, screenSize) {
      var at = start + size / 2 > screenSize / 2 ? start + size - cardSize : start
      return Math.round(Util.clamp(at, Style.gapsOut, screenSize - cardSize - Style.gapsOut))
    }
    function besideBar(edge, cardSize, screenSize) {
      var inset = barThickness + Style.gapsOut
      return bar.position === edge ? inset : screenSize - inset - cardSize
    }
    readonly property point cardPosition: {
      if (!button) return Qt.point(Math.round((width - card.width) / 2), effectiveCardTop)
      var at = button.mapToItem(null, 0, 0)
      return button.vertical
        ? Qt.point(besideBar("left", card.width, width), besideButton(at.y, button.height, card.height, height))
        : Qt.point(besideButton(at.x, button.width, card.width, width), besideBar("top", card.height, height))
    }
    onTargetScreenChanged: { cardTop = -1; maxRowsHeight = -1 }

    Rectangle {
      anchors.fill: parent
      color: root.scrim
    }

    MouseArea {
      anchors.fill: parent
      onClicked: root.cancel()
    }

    BorderSurface {
      id: card
      shadowSection: "menu"
      width: root.cardWidth
      height: Math.min(root.cardHeight, panel.button ? panel.room : panel.height - Style.gapsOut - panel.effectiveCardTop)
      radius: root.cornerRadius
      x: panel.cardPosition.x
      y: panel.cardPosition.y
      color: root.background
      fillGradient: Commons.Color.menu.backgroundGradient
      borderSpec: root.borderSpec
      texture: Border.texture("menu")
      padding: root.contentMargin

      MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.BackButton
        onClicked: function(mouse) {
          if (!root.deleteConfirmOpen && (mouse.button === Qt.RightButton || mouse.button === Qt.BackButton)) {
            root.goBack()
          }
        }
      }

      Item {
        id: keyCatcher
        anchors.fill: parent
        z: root.deleteConfirmOpen ? 20 : 0

        // Focus is on filterInput, which forwards every key here first.
        Keys.onReleased: function(event) {
          root.heldModifiers = event.modifiers
            & ~(event.key === Qt.Key_Alt ? Qt.AltModifier : 0)
            & ~(event.key === Qt.Key_Control ? Qt.ControlModifier : 0)
        }

        Keys.onPressed: function(event) {
          root.heldModifiers = event.modifiers
            | (event.key === Qt.Key_Alt ? Qt.AltModifier : 0)
            | (event.key === Qt.Key_Control ? Qt.ControlModifier : 0)

          if (root.deleteConfirmOpen) {
            // Swallow the rest too, or it would type into the search line behind the dialog.
            deleteConfirm.handleKey(event)
            event.accepted = true
            return
          }

          if (event.key === Qt.Key_Delete) {
            root.requestDeleteSelected()
            event.accepted = true
          } else if (event.key === Qt.Key_Escape) {
            if (root.filterText) root.setFilter("")
            else root.cancel()
            event.accepted = true
          } else if (Util.editsFilter(event, root.filterText)) {
            root.setFilter(Util.editedFilter(event, root.filterText))
            event.accepted = true
          } else if ((event.key === Qt.Key_Backspace || Util.readingKey(event) === Qt.Key_Left) && !root.filterText) {
            root.goBack()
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
          } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter || Util.readingKey(event) === Qt.Key_Right) {
            if (root.dmenuActive) {
              if (root.mode === "input") root.applyDmenuSelection(root.filterText)
              else if (displayModel.count > 0) root.activateIndex(root.cursorActive ? root.selectedIndex : 0)
            } else if (root.cursorActive) root.activateIndex(root.selectedIndex)
            else root.settleCursor()
            event.accepted = true
          }
        }

        ConfirmDialog {
          id: deleteConfirm

          anchors.fill: parent
          opened: root.deleteConfirmOpen
          z: 10
          message: Commons.I18n.t("common.uninstallConfirm").arg((root.deleteTarget && root.deleteTarget.label) || "")
          confirmText: Commons.I18n.t("common.uninstall")
          background: root.background
          foreground: root.foreground
          scrim: root.scrim
          selectedBackground: root.selectedBackground
          selectedText: root.selectedText
          fontFamily: root.fontFamily
          cornerRadius: root.cornerRadius
          onCanceled: root.cancelDelete()
          onConfirmed: root.confirmDelete()
        }
      }

      Column {
        anchors.fill: parent
        anchors.topMargin: card.contentTopInset
        anchors.rightMargin: card.contentRightInset
        anchors.bottomMargin: card.contentBottomInset
        anchors.leftMargin: card.contentLeftInset
        spacing: root.contentSpacing

        Image {
          visible: root.art !== ""
          source: visible ? "file://" + Commons.Color.currentThemePath + "/" + root.art : ""
          width: parent.width
          height: root.artHeight
          fillMode: Image.PreserveAspectFit
          mipmap: true
        }

        Text {
          id: secretLabel
          textFormat: Text.PlainText
          visible: root.dmenuSecret
          width: parent.width
          text: root.dmenuPrompt
          color: root.foreground
          opacity: 0.58
          font.family: root.fontFamily
          font.pixelSize: Style.font.heading
          elide: Text.ElideRight
        }

        CornerRectangle {
          width: parent.width
          height: root.headerHeight
          radius: root.cornerRadius
          color: "transparent"

          PanelActionButton {
            id: backButton
            visible: root.activeMenu !== "root"
            enabled: !root.deleteConfirmOpen
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            iconText: Commons.I18n.rightToLeft ? "→" : "←"
            tooltipText: Commons.I18n.t("common.back")
            foreground: Util.alpha(root.foreground, 0.55)
            hoverColor: root.selectedText
            fontFamily: root.fontFamily
            fontSize: Style.font.heading
            onClicked: root.goBack()
          }

          FilterInput {
            id: filterInput
            anchors.left: backButton.visible ? backButton.right : parent.left
            anchors.leftMargin: backButton.visible ? Style.spacing.sm : 0
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            keyHandler: keyCatcher
            // Input-method commits bypass key handling, so the dialog has to refuse them here.
            readOnly: root.deleteConfirmOpen
            echoMode: root.dmenuSecret ? TextInput.Password : TextInput.Normal
            inputMethodHints: root.dmenuSecret ? Qt.ImhHiddenText | Qt.ImhSensitiveData | Qt.ImhNoPredictiveText : Qt.ImhNone
            color: root.foreground
            font.family: root.fontFamily
            font.pixelSize: Style.font.heading
            onTextChanged: if (text !== root.filterText) root.setFilter(text)
          }

          Text {
            textFormat: Text.PlainText
            anchors.fill: filterInput
            verticalAlignment: Text.AlignVCenter
            visible: !root.filterText && !filterInput.preeditText && !root.dmenuSecret
            text: root.dmenuActive ? (root.dmenuPrompt + "…") : ((root.item(root.activeMenu) ? (root.item(root.activeMenu).title || root.item(root.activeMenu).label) : "Go") + "…")
            color: root.foreground
            opacity: 0.58
            font.family: root.fontFamily
            font.pixelSize: Style.font.heading
            elide: Text.ElideRight
          }

        }

        Item {
          width: parent.width
          height: root.visibleRowsHeight

          ListView {
            id: resultList
            anchors.fill: parent
            layer.enabled: scrollMask.active
            layer.effect: MultiEffect {
              maskEnabled: true
              maskSource: scrollMask
              maskThresholdMin: 0.5
              maskSpreadAtMin: 1.0
            }
            model: displayModel
            clip: true
            spacing: root.rowSpacing
            boundsBehavior: Flickable.StopAtBounds

            WheelHandler {
              acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
              target: null
              onWheel: function(event) { Util.wheelScroll(resultList, event, root.rowHeightForDetail(null) * 3) }
            }

            section.property: "section"
            section.criteria: ViewSection.FullString
            section.delegate: Item {
              required property string section

              width: ListView.view.width
              height: root.sectionHasDivider(section) ? root.dividerHeight : 0
              visible: root.sectionHasDivider(section)

              Rectangle {
                anchors.left: parent.left
                anchors.leftMargin: Style.space(4)
                anchors.right: parent.right
                anchors.rightMargin: Style.space(4)
                anchors.verticalCenter: parent.verticalCenter
                height: Style.spacing.hairline
                color: Util.alpha(root.foreground, 0.2)
              }
            }

            delegate: BorderSurface {
              id: row
              required property int index
              required property string itemId
              required property string kind
              required property string icon
              required property string iconFont
              required property string appIcon
              required property string appId
              required property string label
              required property string target
              required property string detail
              required property string path
              required property string action
              required property int childCount
              required property bool disabled

              readonly property bool hasCursor: root.cursorActive && row.index === root.selectedIndex
              // kind alone is the complete app-row test (native rows carry no
              // isApp role; reading one would be an unknown-member access).
              readonly property bool isAppRow: row.kind === "app"
              readonly property bool hasIcon: row.icon.length > 0 || row.isAppRow

              width: ListView.view.width
              height: root.rowHeightForDetail(row)
              // Faded: the row is here to say the software is already
              // installed, not to be picked.
              opacity: row.disabled ? 0.4 : 1
              // The entry standing in for this row while Alt or Ctrl is held.
              readonly property var altVariant: (root.heldModifiers & (Qt.AltModifier | Qt.ControlModifier)) && row.kind === "action"
                ? root.heldVariantFor(row.itemId) : null
              radius: root.cornerRadius
              color: row.hasCursor ? root.selectedBackground : "transparent"
              fillGradient: row.hasCursor ? Commons.Color.menu.selectedBackgroundGradient : null
              borderSpec: row.hasCursor ? root.selectedBorderSpec : Border.none()

              CornerRectangle {
                visible: false
                width: Style.space(4)
                height: parent.height - Style.space(18)
                radius: Math.min(root.cornerRadius, Style.space(4))
                color: root.selectedBackground
                anchors.left: parent.left
                anchors.leftMargin: root.rowReservedBorderLeft + Style.space(8)
                anchors.verticalCenter: parent.verticalCenter
              }

              Text {
                id: iconText
                textFormat: Text.PlainText
                visible: row.hasIcon && !iconImage.visible
                readonly property string glyphFont: row.altVariant ? row.altVariant.iconFont : row.iconFont
                text: row.altVariant ? row.altVariant.icon : row.icon
                color: row.hasCursor ? root.selectedText : root.foreground
                font.family: glyphFont.length > 0 ? glyphFont : root.fontFamily
                font.pixelSize: Style.font.iconLarge
                width: Style.space(36)
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                anchors.left: parent.left
                anchors.leftMargin: root.rowReservedBorderLeft + Style.space(8)
                y: contentColumn.y + labelText.y + (labelText.height - height) / 2

                // Nerd Font icons overhang their advance to the right, so centre
                // the ink instead, measured large as OpticalGlyph does.
                TextMetrics {
                  id: iconMetrics
                  font.family: iconText.font.family
                  font.pixelSize: iconText.font.pixelSize * 100
                  text: iconText.text
                }
                transform: Translate {
                  x: Math.round((iconMetrics.advanceWidth / 2 - (iconMetrics.tightBoundingRect.x + iconMetrics.tightBoundingRect.width / 2)) / 100)
                }
              }

              // Single image icon used for (a) bundled SVG icons on query-plugin
              // rows (calc/search — queryIconSource picks the stroke variant
              // that contrasts the current theme), (b) a user-supplied icon
              // PATH on query rows, and (c) real theme/app icons on native rows.
              Image {
                id: iconImage
                visible: row.hasIcon && (row.kind === "query" ? root.queryIconIsImage(row.icon) : row.isAppRow)
                width: Style.font.iconLarge
                height: Style.font.iconLarge
                fillMode: Image.PreserveAspectFit
                // Decode at physical pixels — a logical-size decode leaves
                // PNG icons upscaled and blurry on HiDPI displays.
                sourceSize.width: width * Screen.devicePixelRatio
                sourceSize.height: height * Screen.devicePixelRatio
                source: {
                  if (row.kind === "query" && row.icon) return root.queryIconSource(row.icon)
                  if (row.isAppRow && root.appLibrary) return root.appLibrary.iconSource(row.appIcon)
                  return ""
                }
                asynchronous: true
                anchors.left: parent.left
                anchors.leftMargin: root.rowReservedBorderLeft + Style.space(8) + (Style.space(36) - width) / 2
                y: contentColumn.y + labelText.y + (labelText.height - height) / 2
              }

              HoverHandler { id: rowHover }

              Column {
                id: contentColumn
                anchors.left: row.hasIcon ? iconText.right : parent.left
                anchors.leftMargin: row.hasIcon ? Style.space(6) : root.rowReservedBorderLeft + Style.space(18)
                anchors.right: row.isAppRow ? uninstallButton.left : (root.isSnapshotRow(row.itemId) ? parent.right : trail.left)
                anchors.rightMargin: root.isSnapshotRow(row.itemId) ? root.rowReservedBorderRight + Style.space(8) : Style.space(6)
                anchors.verticalCenter: parent.verticalCenter
                spacing: Style.space(3)

                Text {
                  id: labelText
                  textFormat: Text.PlainText
                  width: parent.width
                  text: row.altVariant ? root.labelFor(row.altVariant) : row.label
                  color: row.hasCursor ? root.selectedText : root.foreground
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.heading
                  font.weight: Font.Medium
                  elide: Text.ElideRight
                }

                Text {
                  textFormat: Text.PlainText
                  width: parent.width
                  // A parent path's separator points along the reading direction.
                  text: Commons.I18n.rightToLeft && row.kind !== "dmenu" ? row.detail.replace(/ › /g, " ‹ ") : row.detail
                  visible: root.showsDetail(row.itemId, row.detail)
                  color: row.hasCursor ? root.selectedText : root.foreground
                  opacity: root.isSnapshotRow(row.itemId) ? 0.85 : 0.52
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.bodySmall
                  // The end of a path says which Off or Install this is, so
                  // a long one loses its start.
                  elide: row.kind === "dmenu" || root.isSnapshotRow(row.itemId) ? Text.ElideRight : Text.ElideLeft
                }
              }

              Row {
                id: trail
                width: Style.space(14)
                anchors.right: parent.right
                anchors.rightMargin: root.rowReservedBorderRight + Style.space(8)
                y: contentColumn.y + labelText.y + (labelText.height - height) / 2
                spacing: 0

                Text {
                  textFormat: Text.PlainText
                  visible: false
                  text: row.childCount
                  color: root.foreground
                  opacity: 0.45
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.body
                  anchors.verticalCenter: parent.verticalCenter
                }

                Text {
                  textFormat: Text.PlainText
                  text: row.kind === "menu" || row.kind === "link" ? (Commons.I18n.rightToLeft ? "‹" : "›") : ""
                  color: row.hasCursor ? root.selectedText : root.foreground
                  opacity: row.kind === "menu" || row.kind === "link" ? 0.36 : 0
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.heading
                  font.weight: Font.Normal
                  anchors.verticalCenter: parent.verticalCenter
                }
              }

              MouseArea {
                id: mouseArea
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: row.disabled ? Qt.ArrowCursor : Qt.PointingHandCursor
                onEntered: root.selectFromPointer(row.index, row, {
                  x: mouseArea.mouseX,
                  y: mouseArea.mouseY
                })
                onPositionChanged: function(mouse) {
                  root.selectFromPointer(row.index, row, mouse)
                }
                onClicked: function(mouse) {
                  if (row.disabled) return
                  root.heldModifiers = mouse.modifiers
                  root.cursorActive = true
                  root.selectedIndex = row.index
                  root.activateIndex(row.index, mouseArea.mapToItem(null, mouse.x, mouse.y))
                }
              }

              PanelActionButton {
                id: uninstallButton
                visible: row.isAppRow && !row.disabled && row.hasCursor && rowHover.hovered && !root.deleteConfirmOpen
                anchors.right: parent.right
                anchors.rightMargin: root.rowReservedBorderRight + Style.space(8)
                anchors.verticalCenter: parent.verticalCenter
                iconText: "󰆴"
                tooltipText: Commons.I18n.t("common.uninstall")
                foreground: Util.alpha(root.selectedText, 0.55)
                hoverColor: Commons.Color.urgent
                fontFamily: root.fontFamily
                onClicked: root.requestDeleteSelected()
              }
            }
          }

          // Scroll scrims. The clipped row already marks the fold at rest;
          // these keep both edges honest once the list has been scrolled,
          // when content hides above the card top as well as below. Strength
          // tracks the distance still hidden past each edge rather than
          // animating on a clock, so a programmatic jump — wrapping from the
          // last row back to the first — lands with the fade already applied.
          // No one color blends into a gradient card, so there the rows
          // themselves fade out instead of being covered.
          Rectangle {
            id: scrollMask
            readonly property bool active: (!!Commons.Color.menu.backgroundGradient || !!Border.texture("menu")) && resultList.contentHeight > resultList.height
            readonly property real fade: height > 0 ? topFade.height / height : 0
            anchors.fill: parent
            visible: false
            layer.enabled: active
            gradient: Gradient {
              GradientStop { position: 0; color: Qt.rgba(1, 1, 1, 1 - topFade.opacity) }
              GradientStop { position: scrollMask.fade; color: "white" }
              GradientStop { position: 1 - scrollMask.fade; color: "white" }
              GradientStop { position: 1; color: Qt.rgba(1, 1, 1, 1 - bottomFade.opacity) }
            }
          }

          Rectangle {
            id: topFade
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            height: Math.min(Style.space(28), parent.height / 2)
            visible: opacity > 0 && !scrollMask.active
            opacity: resultList.contentHeight > resultList.height
              ? Math.max(0, Math.min(1, (resultList.contentY - resultList.originY) / height))
              : 0
            gradient: Gradient {
              GradientStop { position: 0; color: root.background }
              GradientStop { position: 1; color: Util.alpha(root.background, 0) }
            }
          }

          Rectangle {
            id: bottomFade
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            height: Math.min(Style.space(28), parent.height / 2)
            visible: opacity > 0 && !scrollMask.active
            opacity: resultList.contentHeight > resultList.height
              ? Math.max(0, Math.min(1, (resultList.originY + resultList.contentHeight - resultList.height - resultList.contentY) / height))
              : 0
            gradient: Gradient {
              GradientStop { position: 0; color: Util.alpha(root.background, 0) }
              GradientStop { position: 1; color: root.background }
            }
          }

          Column {
            anchors.centerIn: parent
            spacing: Style.space(8)
            visible: displayModel.count === 0 && root.mode !== "input" && !(root.mode === "keybindings" && keybindingsProc.running && !root.keybindingsLoaded)

            Text {
              text: "󰈉"
              color: root.selectedText
              opacity: 0.8
              font.family: root.fontFamily
              font.pixelSize: Style.font.displayLarge
              horizontalAlignment: Text.AlignHCenter
              width: Style.space(320)
            }

            Text {
              textFormat: Text.PlainText
              text: root.filterText ? Commons.I18n.t("common.noMatchesFor").arg(root.filterText) : Commons.I18n.t("menu.nothingHere")
              color: root.foreground
              opacity: 0.7
              font.family: root.fontFamily
              font.pixelSize: Style.font.title
              horizontalAlignment: Text.AlignHCenter
              width: Style.space(320)
            }
          }
        }

        Item {
          width: parent.width
          height: 0
        }
      }
    }
  }
}
