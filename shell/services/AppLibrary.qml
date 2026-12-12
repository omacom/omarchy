import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons
import "AppSearch.js" as AppSearch

// Shared desktop-application library: the sorted entry list with hidden-entry
// filtering, the icon fallback index, launch feedback, and entry removal.
// Injected as shell.appLibrary; the menu's Apps submenu is the consumer.
Item {
  id: root

  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  // The shell that owns this library; launch feedback drives the OSD plugin
  // through it in-process rather than through a spawned omarchy-shell call.
  property var shell: null

  property var configuredHiddenEntryIds: ({})
  property var desktopHiddenEntryIds: ({})
  // Desktop id -> X-Omarchy-Dock-Click, which Quickshell doesn't parse.
  property var dockClickModes: ({})

  // Maps an icon name to a file on disk (e.g. "omacut" -> ".../apps/omacut.svg").
  // Built by walking the icon theme's inheritance chain and limited to
  // app/device icons, so a name resolves without the ambiguity an
  // unconstrained themed lookup carries, and so icons installed after this
  // process started are found at all (Qt's icon cache never re-scans).
  // Refreshed whenever the app list changes, so newly installed apps get their
  // icon live.
  property var iconIndex: ({})
  property var pendingIconIndex: ({})
  property bool iconRescanQueued: false
  property bool desktopEntryRescanQueued: false
  property bool deferStartupScans: false
  property bool startupScansStarted: false

  // Omarchy's own app icons are linked into the user's icon dir and redrawn in
  // place after each theme switch, which then writes icons.revision. The
  // revision goes on their URLs to make images reload instead of showing the
  // cached previous theme, and the rescan picks up links created for the first
  // time.
  readonly property string home: Quickshell.env("HOME")
  readonly property string userIconsPath: (Quickshell.env("XDG_DATA_HOME") || home + "/.local/share") + "/icons/"
  property int themeRevision: 0
  property string lastLinksRevision: ""
  property bool iconsRevisionInitialized: false

  // Maps a desktop id to the version of the package that owns it. Rescanned
  // each time the app grid opens, since upgrades leave desktop entries alone.
  property var versions: ({})
  property var pendingVersions: ({})

  property int launchSerial: 0
  property int launchToplevelCount: 0
  property var launchActiveToplevel: null
  // True while the launch OSD is on screen. It outlives the launch that opened
  // it: closeLaunchFeedback() normally takes it down, and its own duration
  // (the rest of launchTimeout) dismisses it if a show lands after that close.
  property bool launchOsdOpen: false
  property string launchOsdMessage: ""

  // Emitted whenever the visible application set may have changed: desktop
  // entries appeared or vanished, or the hidden-entry filters reloaded.
  signal appsChanged()

  // Emitted when removing an entry has to open a terminal (a package
  // uninstall asking for a password), so an open launcher can step aside.
  // Other removals happen in place and the entry just drops out of the list.
  signal removalNeedsTerminal()

  function entryName(entry) {
    return AppSearch.entryName(entry)
  }

  function entrySubtext(entry) {
    return AppSearch.entrySubtext(entry)
  }

  function isHiddenEntry(entry) {
    var id = String((entry && entry.id) || "")
    return root.configuredHiddenEntryIds[id] === true || root.desktopHiddenEntryIds[id] === true
  }

  function sortedEntries(query) {
    startDeferredScans()
    var values = DesktopEntries.applications.values || []
    return AppSearch.sortedEntries(values, query, function(entry) { return root.isHiddenEntry(entry) })
  }

  function iconSource(icon) {
    var revision = root.themeRevision
    function indexedUrl(name) {
      var path = root.iconIndex && Object.prototype.hasOwnProperty.call(root.iconIndex, name) ? root.iconIndex[name] : ""
      return path ? Util.fileUrl(path) + (path.indexOf(root.userIconsPath) === 0 ? "?theme=" + revision : "") : ""
    }
    function lookup(name) {
      var value = String(name || "")
      if (value.length === 0) return ""
      if (value.indexOf("file://") === 0 || value.indexOf("image://") === 0) return value
      if (value.charAt(0) === "/") return Util.fileUrl(value)
      // Prefer the context-limited app/device index. An unconstrained themed
      // lookup can resolve an app name such as "zoom" to an action icon instead.
      var found = indexedUrl(value)
      if (found) return found
      return Quickshell.iconPath(value, true)
    }
    var candidates = Array.isArray(icon) ? icon : [icon]
    for (var i = 0; i < candidates.length; i++) {
      var resolved = lookup(candidates[i])
      if (resolved.length > 0) return resolved
    }
    return indexedUrl("application-x-executable") || Quickshell.iconPath("application-x-executable", true)
  }

  // The shell may start before first-install packages have finished placing
  // their icons; consumers call this when they open so icons appear live.
  // A request during a scan queues one more, since the running scan may have
  // listed icons before they changed.
  function refreshIcons() {
    if (iconIndexScan.running) root.iconRescanQueued = true
    else iconIndexScan.running = true
  }

  function refreshDesktopEntries() {
    if (desktopEntryScan.running) root.desktopEntryRescanQueued = true
    else desktopEntryScan.running = true
  }

  function refreshVersions() {
    if (!versionScan.running) versionScan.running = true
  }

  function version(entry) {
    return String(root.versions[String((entry && entry.id) || "")] || "")
  }

  function launch(desktopId, name) {
    var id = String(desktopId || "")
    if (!id) return
    root.beginLaunchFeedback(name)
    // A terminal app goes through Omarchy's TUI launcher, which names its
    // terminal window after the command (org.omarchy.nvim), so the dock and
    // titlebars can tell Neovim from the terminal it runs in.
    var command = root.terminalCommand(DesktopEntries.byId(id))
    if (command.length > 0) {
      Util.execArgv(["omarchy-launch-tui"].concat(command))
      return
    }
    // Start gtk-launch inside a scope under app-graphical.slice so apps do not
    // inherit wayland-wm@.service. Keeping gtk-launch as the desktop-entry
    // resolver supports IDs with spaces and entries that UWSM rejects.
    // Keep the .desktop suffix or ids like org.telegram.desktop won't resolve.
    Util.execArgv(["uwsm-app", "--", "gtk-launch", "--", id + ".desktop"])
  }

  // The command a terminal entry runs, without the field codes it leaves for a
  // launcher to fill in; empty for an entry that is not run in a terminal.
  function terminalCommand(entry) {
    if (!entry || !entry.runInTerminal) return []
    return (entry.command || []).filter(function(word) { return !/^%[a-zA-Z]$/.test(String(word)) })
  }

  function remove(desktopId, name) {
    var id = String(desktopId || "")
    if (!id) return
    // The login shell gives the removal commands the session PATH.
    removal.createObject(root, {
      command: ["bash", "-lc", 'exec "$@"', "bash", root.omarchyPath + "/bin/omarchy-remove-launcher-entry", id, String(name || id)],
      running: true
    })
  }

  Component {
    id: removal

    Process {
      stdout: SplitParser {
        onRead: function(line) { if (line === "terminal") root.removalNeedsTerminal() }
      }
      onExited: destroy()
    }
  }

  function normalizeDesktopId(id) {
    var value = String(id || "").trim()
    if (value.slice(-8) === ".desktop") value = value.slice(0, -8)
    return value
  }

  function loadConfiguredHides(rawText) {
    var next = ({})
    var lines = String(rawText || "").split(/\n/)
    for (var i = 0; i < lines.length; i++) {
      var id = root.normalizeDesktopId(lines[i])
      if (id.length > 0) next[id] = true
    }
    root.configuredHiddenEntryIds = next
    root.appsChanged()
  }

  function loadDesktopEntryScan(rawText) {
    var hidden = ({})
    var dockClicks = ({})
    var lines = String(rawText || "").split(/\n/)
    for (var i = 0; i < lines.length; i++) {
      var fields = lines[i].split("\t")
      var id = root.normalizeDesktopId(fields[fields.length - 1])
      if (id.length === 0) continue
      if (fields[0] === "hidden") hidden[id] = true
      else if (fields[0] === "dock-click") dockClicks[id] = fields[1]
    }
    root.desktopHiddenEntryIds = hidden
    root.dockClickModes = dockClicks
    root.appsChanged()
  }

  function dockClickMode(desktopId) {
    return root.dockClickModes[root.normalizeDesktopId(desktopId)] || ""
  }

  function iconIndexScanCommand() {
    // List app/device icons as "<path>" lines, in icon-theme search order: the
    // active theme, each theme it inherits depth-first in declared order, then
    // hicolor, then /usr/share/pixmaps. Some desktop entries, such as Print
    // Settings, use device icons like "printer" instead of app icons.
    //
    // The parser keeps the first hit per name, so this order is what picks the
    // icon; walking every theme on disk instead let whichever one `find`
    // reached first decide it. Depth-first is what the icon theme spec defines:
    // a parent's own inheritance is searched before the next declared parent.
    // A theme's icons may be spread across base directories, but only the first
    // index.theme found defines it, so the walk takes that one and stops.
    // hicolor is appended rather than followed through Inherits because it is
    // the fallback of last resort and themes do list it early
    // (Tela-circle-dark: "Inherits=hicolor,Adwaita,breeze").
    //
    // A theme is exhausted before the next is consulted, SVGs first and then
    // PNGs across all its base directories, so a scalable icon further down the
    // theme order cannot outrank the configured theme's raster one. Scan each
    // root once, starting only at the themes in that order, then group the
    // paths by theme, format, base order and size: scalable first, then the
    // largest fixed size, since a name sort would pick 64x64 over 256x256.
    // Symbolic icons are dropped so the index cannot prefer a monochrome glyph.
    //
    // Omarchy's icon set links its icons into the user's hicolor, so they come
    // first: otherwise Adwaita's printer would beat the set's own.
    //
    // The generic application-x-executable fallback PNG lives under mimetypes
    // in any theme (Qt's Adwaita lookup otherwise picks the 16x16 PNG, and
    // Adwaita's scalable SVG uses nested clipPaths that QtSvg misrenders). It
    // ranks after the theme walk: earlier directory, then Adwaita/AdwaitaLegacy/
    // hicolor before other themes and HighContrast last, then the largest size.
    // Only the winner per name is emitted, SVGs first, so thousands of shadowed
    // duplicates never stream into QML.
    return [
      'theme=$(gsettings get org.gnome.desktop.interface icon-theme 2>/dev/null | tr -d "\'");',
      ': "${theme:=hicolor}";',
      'dirs=("$HOME/.icons" "${XDG_DATA_HOME:-$HOME/.local/share}/icons");',
      'IFS=":" read -ra xdg_dirs <<< "${XDG_DATA_DIRS:-/usr/local/share:/usr/share}";',
      'for d in "${xdg_dirs[@]}"; do [[ -n $d ]] && dirs+=("$d/icons"); done;',
      'installed=false; for base in "${dirs[@]}"; do [[ ! -d $base/$theme ]] || installed=true; done;',
      'if [[ $installed == false ]]; then theme=Adwaita; fi;',
      'declare -A seen; order=();',
      'visit() {',
      '  local base parent name=$1;',
      '  name="${name#"${name%%[![:space:]]*}"}"; name="${name%"${name##*[![:space:]]}"}";',
      '  if [[ -z $name || $name == "hicolor" || -n ${seen[$name]+set} ]]; then return; fi;',
      '  seen[$name]=1; order+=("$name");',
      '  for base in "${dirs[@]}"; do',
      '    [[ -f $base/$name/index.theme ]] || continue;',
      '    while IFS= read -r parent || [[ -n $parent ]]; do visit "$parent"; done < <(sed -n "s/^Inherits=//p" "$base/$name/index.theme" | head -1 | tr "," "\\n");',
      '    break;',
      '  done;',
      '};',
      'visit "$theme"; order+=(hicolor);',
      'export ICON_ORDER=$(printf "%s\\n" "${order[@]}");',
      '{',
      '  links="${XDG_DATA_HOME:-$HOME/.local/share}/icons/hicolor/scalable/apps";',
      '  for icon in "$HOME"/.local/state/omarchy/current/icons/*.svg; do [[ ! -e $links/${icon##*/} ]] || printf "0\\t0\\t0\\t0\\t0\\t%s\\n" "$links/${icon##*/}"; done;',
      '  generic=application-x-executable.png;',
      '  base_index=0;',
      '  for base in "${dirs[@]}"; do',
      '    roots=(); for name in "${order[@]}"; do [[ ! -d $base/$name ]] || roots+=("$base/$name"); done;',
      '    if ((${#roots[@]})); then',
      '      find -L "${roots[@]}" \\( -path "*/apps/*" -o -path "*/devices/*" \\) ! -path "*/symbolic/*" \\( -name "*.svg" -o -name "*.png" \\) 2>/dev/null |',
      '        ICON_BASE="$base" ICON_BASE_INDEX="$base_index" awk \'BEGIN { n = split(ENVIRON["ICON_ORDER"], themes, "\\n"); for (i = 1; i <= n; i++) rank[themes[i]] = i } { relative = substr($0, length(ENVIRON["ICON_BASE"]) + 2); n = split(relative, parts, "/"); if (!(parts[1] in rank)) next; size = 0; for (i = 2; i < n; i++) { if (parts[i] == "scalable") { size = 1000000; continue }; if (!match(parts[i], /^[0-9]+/)) continue; s = substr(parts[i], 1, RLENGTH) + 0; if (match(parts[i], /@[0-9]+/)) s *= substr(parts[i], RSTART + 1, RLENGTH - 1); if (s > size) size = s }; printf "%d\\t%d\\t%d\\t0\\t%d\\t%s\\n", rank[parts[1]], /\\.svg$/ ? 0 : 1, ENVIRON["ICON_BASE_INDEX"], -size, $0 }\';',
      '    fi;',
      '    for icon in "$base"/*/mimetypes/"$generic" "$base"/*/*/mimetypes/"$generic" "$base"/*/mimetypes/*/"$generic"; do',
      '      [[ ! -e $icon ]] || printf "%s\\t%s\\n" "$base_index" "$icon";',
      '    done |',
      '      awk -F "\\t" \'{ tier = $2 ~ /\\/(Adwaita|AdwaitaLegacy|hicolor)\\// ? 0 : $2 ~ /\\/HighContrast\\// ? 2 : 1; size = match($2, /\\/[0-9]+x[0-9]+[@\\/]/) ? substr($2, RSTART + 1) + 0 : 0; printf "999998\\t1\\t%d\\t%d\\t%d\\t%s\\n", $1, tier, -size, $2 }\';',
      '    ((base_index += 1));',
      '  done;',
      '  find /usr/share/pixmaps -maxdepth 1 \\( -name "*.svg" -o -name "*.png" \\) 2>/dev/null | awk \'{ printf "999999\\t%d\\t0\\t0\\t0\\t%s\\n", /\\.svg$/ ? 0 : 1, $0 }\';',
      '} | sort -t $\'\\t\' -k1,1n -k2,2n -k3,3n -k4,4n -k5,5n -k6,6r | cut -f6- |',
      'awk \'{ name = $0; sub(/^.*\\//, "", name); sub(/\\.[^.]+$/, "", name) } !length(name) || (name in seen) { next } { seen[name] = 1 } /\\.svg$/ { print; next } { png[++n] = $0 } END { for (i = 1; i <= n; i++) print png[i] }\''
    ].join(' ')
  }

  function indexIconLine(path) {
    var value = String(path || "").trim()
    if (value.length === 0) return
    var slash = value.lastIndexOf("/")
    var file = slash >= 0 ? value.slice(slash + 1) : value
    var dot = file.lastIndexOf(".")
    var name = dot > 0 ? file.slice(0, dot) : file
    if (name.length > 0 && root.pendingIconIndex[name] === undefined)
      root.pendingIconIndex[name] = value
  }

  function desktopEntryScanCommand() {
    var desktop = [Quickshell.env("XDG_CURRENT_DESKTOP"), Quickshell.env("XDG_SESSION_DESKTOP"), Quickshell.env("DESKTOP_SESSION")].filter(function(v) { return String(v || "").length > 0 }).join(":")
    var script = root.omarchyPath + "/shell/services/desktop-entries.sh"
    return Util.shellQuote(script) + " " + Util.shellQuote(desktop)
  }

  function toplevelCount() {
    try { return ToplevelManager.toplevels.values.length } catch (e) { return 0 }
  }

  function beginLaunchFeedback(name) {
    root.launchSerial++
    root.launchToplevelCount = root.toplevelCount()
    root.launchActiveToplevel = ToplevelManager.activeToplevel
    root.launchOsdMessage = name ? I18n.t("appLibrary.launching").arg(String(name)) : I18n.t("appLibrary.launchingApp")
    launchDelay.restart()
    launchTimeout.restart()
  }

  function closeLaunchFeedback(serial) {
    if (serial !== root.launchSerial) return
    launchDelay.stop()
    launchTimeout.stop()
    if (root.launchOsdOpen) {
      if (root.shell) root.shell.hide("omarchy.osd")
      root.launchOsdOpen = false
    }
  }

  function maybeFinishLaunchFeedback() {
    if (!launchDelay.running && !launchTimeout.running && !root.launchOsdOpen) return
    if (root.toplevelCount() <= root.launchToplevelCount && ToplevelManager.activeToplevel === root.launchActiveToplevel) return
    root.closeLaunchFeedback(root.launchSerial)
  }

  QtObject {
    id: desktopEntryOutput
    property string text: ""
  }

  // Both scans must run in non-login shells. A login shell sources the user's
  // profile, and tools like mise touch ~/.local/share on activation — a
  // directory the desktop-entry watcher monitors — so every scan would
  // trigger the next one, pinning a core at idle.
  Process {
    id: desktopEntryScan
    command: ["bash", "-c", root.desktopEntryScanCommand()]
    stdout: SplitParser { onRead: function(line) { desktopEntryOutput.text += line + "\n" } }
    onStarted: desktopEntryOutput.text = ""
    onExited: {
      root.loadDesktopEntryScan(desktopEntryOutput.text)
      if (root.desktopEntryRescanQueued) {
        root.desktopEntryRescanQueued = false
        running = true
      }
    }
  }

  Process {
    id: iconIndexScan
    command: ["bash", "-c", root.iconIndexScanCommand()]
    stdout: SplitParser { onRead: function(line) { root.indexIconLine(line) } }
    onStarted: root.pendingIconIndex = ({})
    // Swapping the property re-evaluates every iconSource() binding, so
    // newly found icons appear without rebuilding the list.
    onExited: {
      root.iconIndex = root.pendingIconIndex
      if (root.iconRescanQueued) {
        root.iconRescanQueued = false
        running = true
      }
    }
  }

  Process {
    id: versionScan
    command: [root.omarchyPath + "/bin/omarchy-launch-versions"]
    stdout: SplitParser {
      onRead: function(line) {
        var tab = line.indexOf("\t")
        if (tab > 0) root.pendingVersions[line.slice(0, tab)] = line.slice(tab + 1)
      }
    }
    onStarted: root.pendingVersions = ({})
    onExited: root.versions = root.pendingVersions
  }

  // Coalesces bursts of app-list changes (a package install touches many
  // entries) into a single rescan.
  Timer {
    id: iconIndexDebounce
    interval: 750
    onTriggered: root.refreshIcons()
  }

  FileView {
    path: root.home + "/.local/state/omarchy/current/icons.revision"
    watchChanges: true
    preload: true
    printErrors: false
    onFileChanged: reload()
    onLoadFailed: root.iconsRevisionInitialized = true
    onLoaded: {
      var parts = String(text() || "").trim().split(/\s+/)
      var linksRev = parts.length >= 2 ? parts[1] : ""
      if (!root.iconsRevisionInitialized) {
        root.iconsRevisionInitialized = true
        root.lastLinksRevision = linksRev
        return
      }
      root.themeRevision++
      // Theme switches redraw existing icon files in place; only rescan the
      // icon tree when the link-change revision advances (or if an older writer
      // omitted it, or the index has not been populated yet).
      if (linksRev === "" || linksRev !== root.lastLinksRevision || Object.keys(root.iconIndex).length === 0) {
        root.lastLinksRevision = linksRev
        root.refreshIcons()
      }
    }
  }

  FileView {
    path: root.omarchyPath + "/default/omarchy/launcher.hides"
    watchChanges: true
    printErrors: false
    onLoaded: root.loadConfiguredHides(text())
    onFileChanged: reload()
    onLoadFailed: root.loadConfiguredHides("")
  }

  Connections {
    target: ToplevelManager.toplevels
    function onValuesChanged() { root.maybeFinishLaunchFeedback() }
  }

  Connections {
    target: ToplevelManager
    function onActiveToplevelChanged() { root.maybeFinishLaunchFeedback() }
  }

  // A launch can answer with a bar panel, as Agent does before an agent is set
  // up, and the OSD has no business over an open panel either way.
  Connections {
    target: root.shell ? root.shell.bar : null
    ignoreUnknownSignals: true
    function onActivePopoutChanged() {
      if (root.shell.bar.activePopout) root.closeLaunchFeedback(root.launchSerial)
    }
  }

  Timer {
    id: launchDelay
    interval: 2000
    onTriggered: {
      if (root.toplevelCount() > root.launchToplevelCount || ToplevelManager.activeToplevel !== root.launchActiveToplevel) return
      if (!root.shell) return
      root.launchOsdOpen = true
      root.shell.summon("omarchy.osd", JSON.stringify({ icon: "󱓞", message: root.launchOsdMessage, duration: launchTimeout.interval - launchDelay.interval }))
    }
  }

  Timer {
    id: launchTimeout
    interval: 15000
    onTriggered: root.closeLaunchFeedback(root.launchSerial)
  }

  Connections {
    target: DesktopEntries.applications
    function onValuesChanged() {
      root.refreshDesktopEntries()
      iconIndexDebounce.restart()
      root.appsChanged()
    }
  }

  function startDeferredScans() {
    if (startupScansStarted) return
    startupScansStarted = true
    if (!desktopEntryScan.running) desktopEntryScan.running = true
    if (!iconIndexScan.running) iconIndexScan.running = true
  }

  onDeferStartupScansChanged: {
    if (!deferStartupScans) startDeferredScans()
  }

  Component.onCompleted: {
    if (!deferStartupScans) startDeferredScans()
  }
}
