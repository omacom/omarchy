import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "MenuModel.js" as MenuModel
import "MenuLayout.js" as MenuLayout

Item {
  id: root

  // Injected by omarchy-shell when this plugin is summoned.
  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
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
    if (root.defaultMenuItems.length === 0) menuSources.reloadDefault()

    if (payload.mode === "keybindings") {
      root.openKeybindings()
    } else if (payload.mode === "select" || payload.mode === "input") {
      root.openDmenu(payload)
    } else {
      root.openRoute(payload.initialMenu || payload.menu || "root")
    }
  }

  function close() {
    root.cancel()
  }

  function refresh() {
    menuSources.reloadAll()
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
  property alias keybindingsRaw: keybindingsStore.raw
  property alias keybindingsEntries: keybindingsStore.entries
  property alias keybindingsOptions: keybindingsStore.options
  property alias keybindingsLoaded: keybindingsStore.loaded
  property alias keybindingsRefreshPending: keybindingsStore.refreshPending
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
  property bool requestActive: false
  property bool rowsLoaded: false
  property string activeMenu: "root"
  property string filterText: ""
  // Resets of filterText reach the search line; its edits come back through setFilter.
  onFilterTextChanged: headerBar.syncText(filterText)
  property int selectedIndex: 0
  property bool cursorActive: false
  // Rows with an `alt:` or `ctrl:` stand-in show and run it while held.
  property int heldModifiers: 0
  property int requestSerial: 0
  property int applySerial: 0
  property var items: ({})
  property var itemOrder: []
  property var navStack: []
  property alias providersLoaded: providerRunner.providersLoaded
  property alias providerQueue: providerRunner.providerQueue
  property alias providerRevision: providerRunner.providerRevision
  property var whenResults: ({})       // id → true|false (allow visibility)
  property var checkedResults: ({})    // id → true|false (show ✓)
  property var disabledResults: ({})   // id → true|false (dim, skip cursor)
  property alias guardsPending: guardRunner.guardsPending

  // Shared application engine (entries, hidden filters, icons, launch,
  // removal), owned by the shell and also used by the standalone launcher.
  readonly property var appLibrary: root.shell ? root.shell.appLibrary : null
  property bool deleteConfirmOpen: false
  property var deleteTarget: null
  onOpenedChanged: {
    heldModifiers = 0
    if (!opened) { deleteConfirmOpen = false; deleteTarget = null }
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
  // How much of the first hidden row stays visible at the fold — enough to
  // read as a cut-off row rather than a bottom border.
  property int rowPeek: Math.round(baseRowHeight * 0.55)
  property int rowSpacing: Style.spacing.xs
  property int dividerHeight: Style.space(17)
  property bool searchDivider: false
  property int layoutSerial: 0
  readonly property var menuWidths: ({ "trigger.capture.screenrecord": 520, "appearance.font": 520, "update.kernel": 520, "setup.security.ssh": 360 })
  property int cardWidth: Math.min(Style.space(root.dmenuActive ? root.dmenuWidth : (root.menuWidths[root.activeMenu] || 300)), panel.roomAcross)
  property int visibleRowsHeight: root.dmenuActive ? dmenuRowListHeight(layoutSerial, filterText) : rowListHeight(layoutSerial, filterText, searchDivider)
  property int cardHeight: root.dmenuActive
    ? Math.min(cardChrome + (mode === "input" ? 0 : contentSpacing + visibleRowsHeight), panel.room)
    : Math.min(cardChrome + contentSpacing + visibleRowsHeight, panel.room)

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
    }
  })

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
      resultProc.command = ["bash", "-c", ": > " + Util.shellQuote(activeDoneFile)]
    } else {
      resultProc.command = ["bash", "-c", "printf '%s\\n' " + Util.shellQuote(selection) + " > " + Util.shellQuote(activeSelectionFile) + "; : > " + Util.shellQuote(activeDoneFile)]
    }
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

  function rowHeightForDetail(itemId, detail) {
    return root.showsDetail(itemId, detail) ? root.detailRowHeight : root.baseRowHeight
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

  function foldedListHeight(totals, available) {
    return MenuLayout.foldedListHeight(totals, available, root.baseRowHeight, root.rowSpacing, root.rowPeek)
  }

  function rowListHeight(_serial, _filter, _divider) {
    return MenuLayout.rowListHeight(root.displayRows, availableRowsHeight(), {
      baseRowHeight: root.baseRowHeight,
      rowSpacing: root.rowSpacing,
      rowPeek: root.rowPeek,
      dividerHeight: root.dividerHeight,
      rowHeightForDetail: root.rowHeightForDetail
    })
  }

  function dmenuRowListHeight(_serial, _filter) {
    return MenuLayout.dmenuRowListHeight(root.displayRows, availableRowsHeight(), {
      mode: root.mode,
      baseRowHeight: root.baseRowHeight,
      rowSpacing: root.rowSpacing,
      rowPeek: root.rowPeek,
      dmenuMaxHeightPx: root.dmenuMaxHeight > 0 ? Style.space(root.dmenuMaxHeight) : 0,
      rowHeightForDetail: root.rowHeightForDetail
    })
  }

  function item(id) { return root.items[id] || null }
  function stripJsonc(raw) { return MenuModel.stripJsonc(raw) }
  function normalizeAliases(value) { return MenuModel.normalizeAliases(value) }
  function normalizeItem(id, raw) { return MenuModel.normalizeItem(id, raw) }
  function parseMenuJsonc(raw) { return MenuModel.parseMenuJsonc(raw) }
  function parseCatalog(raw) { return MenuLayout.parseCatalog(raw) }
  function slugify(value) { return MenuModel.slugify(value) }
  function depthFor(id) { return MenuModel.depthFor(root.items, id) }
  function pathFor(id) { return MenuModel.pathFor(root.items, id) }
  function parentPathFor(id) { return MenuModel.parentPathFor(root.items, id) }
  function isDescendantOf(id, ancestorId) { return MenuModel.isDescendantOf(root.items, id, ancestorId) }
  function childCount(id) { return MenuModel.childCount(root.items, root.itemOrder, id) }
  function isVisible(entry) { return MenuModel.isVisible(root.items, root.itemOrder, root.whenResults, entry) }
  function labelFor(entry) { return MenuModel.labelFor(entry, root.checkedResults, root.disabledResults) }
  function searchableToken(value) { return MenuModel.searchableToken(value) }
  function leafIdFor(id) { return MenuModel.leafIdFor(id) }
  function nameSearchText(entry) { return MenuModel.nameSearchText(entry) }
  function termInSearchWords(term, text) { return MenuModel.termInSearchWords(term, text) }
  function descriptionTextMatches(query, text) { return MenuModel.descriptionTextMatches(query, text) }
  function isDisabled(entry) { return MenuModel.isDisabled(root.disabledResults, entry) }
  function matchesQuery(entry, query, activeMenu) { return MenuModel.matchesQuery(root.items, entry, query, root.isVisible(entry) && !root.isDisabled(entry), activeMenu) }
  function searchScore(entry, query) { return MenuModel.searchScore(root.items, entry, query) }
  function displayRow(entry, detail, score, section) { return MenuModel.displayRow(root.items, root.itemOrder, root.checkedResults, root.disabledResults, entry, detail, score, section) }
  function resolveRoute(input) { return MenuModel.resolveRoute(root.items, root.itemOrder, input) }

  function setLanguage(raw) {
    var code = String(raw || "").trim()
    if (!/^[a-z]{2,3}(-[A-Za-z]{2})?$/.test(code)) code = "en"
    if (root.language === code) return
    root.language = code
    menuSources.reloadCatalog()
    keybindingsStore.scheduleRefresh()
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
    providerRunner.reset()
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

  function mergeAppRows() { providerRunner.mergeAppRows() }
  function startProviderForMenu(id) { providerRunner.startForMenu(id) }
  function mergeProviderRows(rows, menuId, providerKey) { providerRunner.mergeProviderRows(rows, menuId, providerKey) }
  function startNextProvider() { providerRunner.startNext() }
  function invalidateVolatileProvider(id) { providerRunner.invalidateVolatile(id) }
  function loadProviderForMenu(id) { providerRunner.loadForMenu(id) }
  function loadProvidersForSearch() { providerRunner.loadForSearch(root.activeMenu, root.whenResults) }
  function evaluateGuards() { guardRunner.evaluate(root.items) }
  function refreshKeybindings() { keybindingsStore.refresh() }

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

    var applyLabel = Commons.I18n.t("common.apply")
    var selectedDetail = Commons.I18n.tn("menu.selectedCount", root.dmenuSelected.length).arg(Commons.I18n.formatNumber(root.dmenuSelected.length))
    var rows = MenuLayout.buildDmenuRows(
      root.dmenuOptions, root.filterText, root.dmenuMultiple, root.dmenuSelected,
      root.dmenuOnChange.length > 0, applyLabel, selectedDetail, MenuModel.dmenuValue
    )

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

    var built = MenuLayout.buildMenuRows(
      root.items, root.itemOrder, active, root.filterText,
      root.whenResults, root.checkedResults, root.disabledResults, MenuModel
    )
    root.searchDivider = built.searchDivider
    root.displayRows = built.rows
    if (built.rows.length > 0) displayModel.append(built.rows)
    layoutSerial += 1

    root.settleCursor()

    Qt.callLater(function() {
      if (displayModel.count > 0) root.revealCursor()
    })
  }

  function revealCursor() {
    scrollList.revealCursor(root.selectedIndex)
  }

  function select(delta) {
    if (displayModel.count === 0) return

    root.disarmPointer()
    var from = cursorActive ? selectedIndex + delta : (delta < 0 ? displayModel.count - 1 : 0)
    var target = root.nextSelectable(from, delta)
    if (target < 0) return

    cursorActive = true
    selectedIndex = target
    revealCursor()
  }

  function setFilter(nextFilter) {
    panel.freezeCardTop()
    root.filterText = nextFilter
    root.selectedIndex = 0
    root.cursorActive = root.mode !== "input"
    root.disarmPointer()
    if (!root.dmenuActive && root.filterText.trim()) root.loadProvidersForSearch()
    root.rebuildDisplay()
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
          var selected = MenuModel.toggleDmenuSelection(selectionRunner.requestedSelection(), value)
          if (root.dmenuOnChange.length > 0) {
            selectionRunner.enqueue(selected)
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
    keyCatcher.resetDeleteConfirm()
    root.deleteConfirmOpen = true
  }

  function cancelDelete() {
    root.deleteConfirmOpen = false
    root.deleteTarget = null
    keyCatcher.resetDeleteConfirm()
    root.disarmPointer()
    Qt.callLater(function() { headerBar.focusInput() })
  }

  function confirmDelete() {
    var target = root.deleteTarget
    root.deleteConfirmOpen = false
    root.deleteTarget = null
    if (!target) return
    // The menu stays open: the app drops out of the list once it is gone, and
    // only an uninstall that asks for a password closes it.
    keyCatcher.resetDeleteConfirm()
    root.disarmPointer()
    Qt.callLater(function() { headerBar.focusInput() })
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

    Qt.callLater(function() { headerBar.focusInput() })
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
      dmenuSelected = MenuModel.dmenuSelections(dmenuOptions, selectionRunner.requestedSelection(), true)
    selectionFile = String(payload.selectionFile || "")
    doneFile = String(payload.doneFile || "")
    requestActive = !!doneFile
    dmenuWidth = Math.max(1, Number(payload.width || 300))
    dmenuMaxHeight = Math.max(0, Number(payload.maxHeight || 0))
    activeMenu = "root"
    navStack = []
    filterText = ""
    selectedIndex = 0
    cursorActive = mode !== "input"
    root.disarmPointer()
    opened = true
    rebuildDisplay()

    Qt.callLater(function() { headerBar.focusInput() })
  }

  function keybindingsTitle() {
    var entry = root.item("learn.keybindings")
    return (entry && entry.label) ? entry.label : "Keybindings"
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
    keybindingsStore.stopPreload()
    root.refreshKeybindings()

    Qt.callLater(function() { headerBar.focusInput() })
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
    scrollList.selectUnderPointer(point)
  }

  function selectFromPointer(index, item, mouse) {
    if (!pointerGate.moved(item, mouse)) return
    if (!root.rowSelectable(index)) return
    root.cursorActive = true
    root.selectedIndex = index
  }

  ListModel { id: displayModel }

  MenuProviderRunner {
    id: providerRunner
    providers: root.providers
    appLibrary: root.appLibrary
    items: root.items
    itemOrder: root.itemOrder
    onItemsMerged: function(nextItems, nextOrder) {
      root.items = nextItems
      root.itemOrder = nextOrder
      if (root.opened) root.rebuildDisplay()
    }
    onProviderCompleted: {
      if (root.filterText.trim()) root.loadProvidersForSearch()
    }
  }

  MenuSelectionRunner {
    id: selectionRunner
    requestSerial: root.requestSerial
    dmenuChangeKey: root.dmenuChangeKey
    dmenuOptions: root.dmenuOptions
    dmenuOnChange: root.dmenuOnChange
    dmenuSelected: root.dmenuSelected
    dmenuActive: root.dmenuActive
    onApplied: function(nextSelected) {
      root.dmenuSelected = nextSelected
      root.dmenuSaved = nextSelected
      root.updateDmenuChecks()
    }
    onFailed: {
      root.dmenuSelected = root.dmenuSaved
      root.updateDmenuChecks()
    }
  }

  Process {
    id: resultProc
    onExited: {
      if (root.applySerial === root.requestSerial)
        root.opened = false
    }
  }

  MenuKeybindingsStore {
    id: keybindingsStore
    onRecordsUpdated: function(firstLoad) {
      if (root.opened && root.mode === "keybindings") {
        if (firstLoad) {
          panel.cardTop = -1
          panel.maxRowsHeight = -1
        }
        root.dmenuOptions = keybindingsStore.options
        root.rebuildDisplay()
      }
    }
  }

  MenuSources {
    id: menuSources
    defaultMenuPath: root.defaultMenuPath
    userMenuPath: root.userMenuPath
    languagePath: root.languagePath
    omarchyPath: root.omarchyPath
    language: root.language
    onDefaultMenuLoaded: function(content) {
      root.defaultMenuItems = MenuModel.keepMenuRows(root.defaultMenuItems, content, true)
      root.defaultMenuSettled = true
      root.rebuildItemsFromSources()
    }
    // A user file that loaded first held its evaluation for this one.
    onDefaultMenuFailed: {
      root.defaultMenuSettled = true
      if (root.userMenuSettled) root.evaluateGuards()
    }
    onUserMenuLoaded: function(content) {
      root.userMenuItems = MenuModel.keepMenuRows(root.userMenuItems, content, false)
      root.userMenuSettled = true
      root.rebuildItemsFromSources()
    }
    onUserMenuFailed: {
      root.userMenuItems = []
      root.userMenuSettled = true
      root.rebuildItemsFromSources()
    }
    onLanguageLoaded: function(content) { root.setLanguage(content) }
    onCatalogLoaded: function(content) {
      root.menuCatalog = root.parseCatalog(content)
      root.rebuildItemsFromSources(true)
    }
    onCatalogFailed: {
      root.menuCatalog = ({})
      root.rebuildItemsFromSources(true)
    }
  }

  MenuGuardRunner {
    id: guardRunner
    onEvaluated: function(nextWhen, nextChecked, nextDisabled) {
      root.whenResults = nextWhen
      root.checkedResults = nextChecked
      root.disabledResults = nextDisabled
      if (root.opened) root.rebuildDisplay()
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

      MenuKeyHandler {
        id: keyCatcher
        anchors.fill: parent
        deleteConfirmOpen: root.deleteConfirmOpen
        deleteTarget: root.deleteTarget
        filterText: root.filterText
        dmenuActive: root.dmenuActive
        mode: root.mode
        displayCount: displayModel.count
        cursorActive: root.cursorActive
        selectedIndex: root.selectedIndex
        background: root.background
        foreground: root.foreground
        scrim: root.scrim
        selectedBackground: root.selectedBackground
        selectedText: root.selectedText
        fontFamily: root.fontFamily
        cornerRadius: root.cornerRadius
        onModifiersChanged: function(modifiers) { root.heldModifiers = modifiers }
        onDeleteRequested: root.requestDeleteSelected()
        onFilterEdited: function(nextFilter) { root.setFilter(nextFilter) }
        onCancelRequested: root.cancel()
        onBackRequested: root.goBack()
        onMoveSelection: function(delta) { root.select(delta) }
        onActivateDmenuInput: root.applyDmenuSelection(root.filterText)
        onActivateRow: function(index) { root.activateIndex(index) }
        onSettleCursorRequested: root.settleCursor()
        onDeleteCanceled: root.cancelDelete()
        onDeleteConfirmed: root.confirmDelete()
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

        MenuHeader {
          id: headerBar
          width: parent.width
          height: root.headerHeight
          radius: root.cornerRadius
          showBack: root.activeMenu !== "root"
          deleteConfirmOpen: root.deleteConfirmOpen
          keyHandler: keyCatcher
          filterText: root.filterText
          placeholderText: root.dmenuActive
            ? (root.dmenuPrompt + "…")
            : ((root.item(root.activeMenu) ? (root.item(root.activeMenu).title || root.item(root.activeMenu).label) : "Go") + "…")
          foreground: root.foreground
          selectedText: root.selectedText
          fontFamily: root.fontFamily
          onBackClicked: root.goBack()
          onFilterEdited: function(text) { root.setFilter(text) }
        }

        MenuScrollList {
          id: scrollList
          width: parent.width
          height: root.visibleRowsHeight
          model: displayModel
          menuHost: root
          rowSpacing: root.rowSpacing
          rowPeek: root.rowPeek
          dividerHeight: root.dividerHeight
          cornerRadius: root.cornerRadius
          background: root.background
          foreground: root.foreground
          selectedBackground: root.selectedBackground
          selectedText: root.selectedText
          selectedBorderSpec: root.selectedBorderSpec
          rowReservedBorderLeft: root.rowReservedBorderLeft
          rowReservedBorderRight: root.rowReservedBorderRight
          fontFamily: root.fontFamily
          cursorActive: root.cursorActive
          selectedIndex: root.selectedIndex
          heldModifiers: root.heldModifiers
          deleteConfirmOpen: root.deleteConfirmOpen
          appLibrary: root.appLibrary
          filterText: root.filterText
          mode: root.mode
          keybindingsLoading: root.mode === "keybindings" && keybindingsStore.running && !root.keybindingsLoaded
          onPointerSelect: function(rowIndex, rowItem, mouse) { root.selectFromPointer(rowIndex, rowItem, mouse) }
          onRowClicked: function(rowIndex, modifiers, globalPos) {
            root.heldModifiers = modifiers
            root.cursorActive = true
            root.selectedIndex = rowIndex
            root.activateIndex(rowIndex, globalPos)
          }
          onDeleteRequested: root.requestDeleteSelected()
        }

        Item {
          width: parent.width
          height: 0
        }
      }
    }
  }
}
