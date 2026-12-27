import QtQuick
import Quickshell.Io

import "ThemeLayout.js" as ThemeLayout

import qs.Commons

// Owns shell.json defaults + user configuration loading, validation,
// unreadable-config protection, and atomic persistence.
QtObject {
  id: store

  property string defaultsPath: ""
  property string userConfigPath: ""
  property string statePath: ""

  // Bundled fallback so the shell can start even when the default shell.json is
  // missing or unreadable. The bar config here mirrors the on-disk defaults
  // closely enough to render a usable bar; not authoritative.
  readonly property var builtinShellConfig: ({
    version: 1,
    idle: {
      screensaver: 150,
      lock: 300
    },
    bar: {
      position: "top",
      background: "none",
      layout: {
        left: [{ id: "omarchy.menu" }, { id: "omarchy.workspaces" }],
        centerBegin: [],
        center: [{ id: "omarchy.clock", format: "dddd HH:mm" }],
        centerEnd: [],
        right: [{ id: "omarchy.audio" }]
      }
    },
    plugins: []
  })

  property var defaultsConfig: builtinShellConfig
  // What is shown: ownShellConfig, under what the theme in use sets, under the
  // user's changes to that theme.
  property var shellConfig: builtinShellConfig
  property var ownShellConfig: builtinShellConfig
  property var themeLayout: ({})
  property var themeEdits: ({})
  // A migration changes the user's own.
  property bool themeAside: false
  // shell.json has text the shell could not use; persisting would replace it with defaults.
  property bool userConfigUnreadable: false
  readonly property var barConfig: effectiveBarConfig()

  readonly property FileView defaultsFile: FileView {
    path: store.defaultsPath
    blockLoading: true
    watchChanges: true
    printErrors: false
    onLoaded: store.loadDefaults(text())
    onLoadFailed: function(error) {
      console.warn("[ShellConfigStore] default shell.json load failed:", error, "path=" + store.defaultsPath)
      store.loadDefaults("")
    }
    onFileChanged: reload()
  }

  readonly property FileView userConfigFile: FileView {
    path: store.userConfigPath
    blockLoading: true
    watchChanges: true
    atomicWrites: true
    printErrors: false
    onLoaded: store.applyShellConfig()
    onLoadFailed: function(error) {
      console.info("[ShellConfigStore] user shell.json unavailable, falling back to defaults:", error, "path=" + store.userConfigPath)
      store.applyShellConfig()
    }
    onFileChanged: reload()
  }

  // A theme switch replaces the folder, so reloadConfig says when to look again.
  readonly property FileView themeLayoutFile: FileView {
    path: store.statePath ? store.statePath + "/current/theme/unpacked/shell.json" : ""
    blockLoading: true
    printErrors: false
    onLoaded: store.applyShellConfig()
    onLoadFailed: function(error) { store.applyShellConfig() }
  }

  readonly property FileView themeNameFile: FileView {
    path: store.statePath ? store.statePath + "/current/theme.name" : ""
    blockLoading: true
    printErrors: false
    onLoaded: store.applyShellConfig()
  }

  // The user's changes to what a theme sets, by the theme's name.
  readonly property FileView themeEditsFile: FileView {
    path: store.statePath ? store.statePath + "/theme-layout-edits.json" : ""
    blockLoading: true
    atomicWrites: true
    printErrors: false
    onLoaded: store.applyShellConfig()
  }

  function applyShellConfig() {
    // Decide which source is canonical: a valid user shell.json overrides
    // defaults entirely; otherwise fall back to defaults. We do not deep-merge.
    // What the theme sets then goes over it.
    var defaults = Util.isPlainObject(defaultsConfig) ? defaultsConfig : builtinShellConfig
    var user = null
    var userText = userConfigFile.text() || ""
    if (userText.trim()) {
      try {
        var parsed = JSON.parse(userText)
        if (Util.isPlainObject(parsed) && parsed.version === 1) user = parsed
        else if (Util.isPlainObject(parsed)) console.warn("[ShellConfigStore] shell.json missing version: 1, using defaults")
        else console.warn("[ShellConfigStore] shell.json root is not an object, using defaults")
      } catch (e) {
        console.warn("[ShellConfigStore] shell.json parse failed, using defaults:", e)
      }
    }
    var unreadable = !!userText.trim() && !user
    if (unreadable && !userConfigUnreadable)
      console.warn("[ShellConfigStore] preserving unreadable user shell.json against overwrites:", store.userConfigPath)
    userConfigUnreadable = unreadable
    ownShellConfig = user || defaults
    themeLayout = themeAside ? {} : parsedObject(themeLayoutFile.text())
    themeEdits = parsedObject(themeEditsFile.text())
    // A user's file without a bar shows the bundled one.
    if (themeLayout.bar && !ownShellConfig.bar) ownShellConfig = Object.assign({ bar: builtinShellConfig.bar }, ownShellConfig)
    showShellConfig()
  }

  function showShellConfig() {
    shellConfig = ThemeLayout.lay(ownShellConfig, themeLayout, themeEdits[themeNameFile.text().trim()])
  }

  function parsedObject(text) {
    try {
      var value = JSON.parse(text)
      return Util.isPlainObject(value) ? value : {}
    } catch (e) {
      return {}
    }
  }

  function loadDefaults(raw) {
    var text = String(raw || "").trim()
    if (!text) {
      defaultsConfig = builtinShellConfig
      applyShellConfig()
      return
    }
    try {
      var parsed = JSON.parse(text)
      if (Util.isPlainObject(parsed) && parsed.version === 1) {
        defaultsConfig = parsed
      } else {
        console.warn("[ShellConfigStore] default shell.json missing version: 1, using builtin")
        defaultsConfig = builtinShellConfig
      }
    } catch (e) {
      console.warn("[ShellConfigStore] default shell.json parse failed, using builtin:", e)
      defaultsConfig = builtinShellConfig
    }
    applyShellConfig()
  }

  function persistShellConfig(nextConfig) {
    var payload = JSON.parse(JSON.stringify(nextConfig))
    payload.version = 1
    if (Object.keys(themeLayout).length > 0) {
      var name = themeNameFile.text().trim()
      var parts = ThemeLayout.split(payload, ownShellConfig, themeLayout, themeEdits[name])
      payload = parts.own
      themeEdits[name] = parts.edits
      if (themeEditsFile.path) themeEditsFile.setText(JSON.stringify(themeEdits) + "\n")
    }
    ownShellConfig = payload
    showShellConfig()
    if (userConfigUnreadable) {
      console.warn("[ShellConfigStore] shell.json is unreadable, not overwriting it; fix it to save changes")
      return
    }
    userConfigFile.setText(JSON.stringify(payload, null, 2) + "\n")
  }

  function mutateShellConfig(mutator) {
    var copy = JSON.parse(JSON.stringify(shellConfig || builtinShellConfig))
    mutator(copy)
    persistShellConfig(copy)
  }

  function effectiveBarConfig() {
    var config = shellConfig
    return config && Util.isPlainObject(config.bar) ? ThemeLayout.styled(config.bar) : builtinShellConfig.bar
  }

  function reloadUserConfig() {
    userConfigFile.reload()
  }

  function reloadConfig() {
    if (themeNameFile.path) themeNameFile.reload()
    if (themeLayoutFile.path) themeLayoutFile.reload()
    if (themeEditsFile.path) themeEditsFile.reload()
    userConfigFile.reload()
  }

  // Writes inline settings to a bar layout entry or top-level plugin entry in
  // shell.json. moduleName is the entry id; settings is the merged plugin
  // state. Returns true if anything actually changed. Compute the proposed
  // new shellConfig in a local clone, and only persist if anything actually
  // changed so reactive bindings do not dirty shell.json unnecessarily.
  function updateEntryInline(moduleName, settings) {
    var stripped = Util.canonicalWidgetId(moduleName)
    var copy = JSON.parse(JSON.stringify(shellConfig || builtinShellConfig))
    if (!Util.isPlainObject(copy.bar)) copy.bar = { layout: {} }
    if (!Util.isPlainObject(copy.bar.layout)) copy.bar.layout = {}
    if (!Array.isArray(copy.plugins)) copy.plugins = []

    // A widget saves all its settings, the theme's styles too. Only what differs from those is the user's.
    var style = (copy.bar.widgets || []).find(widget => widget.id === stripped) || {}
    var sections = Util.barSections
    var foundInLayout = false
    var dirty = false
    for (var s = 0; s < sections.length; s++) {
      var arr = copy.bar.layout[sections[s]] || []
      for (var i = 0; i < arr.length; i++) {
        if (arr[i] && Util.canonicalWidgetId(arr[i].id) === stripped) {
          var next = { id: stripped }
          for (var k in settings) if (k !== "id") next[k] = k in style && settings[k] === style[k] ? arr[i][k] : settings[k]
          if (JSON.stringify(arr[i]) !== JSON.stringify(next)) {
            arr[i] = next
            dirty = true
          }
          foundInLayout = true
        }
      }
    }
    if (!foundInLayout) {
      for (var j = 0; j < copy.plugins.length; j++) {
        if (copy.plugins[j] && copy.plugins[j].id === stripped) {
          var pnext = { id: stripped }
          for (var pk in settings) if (pk !== "id") pnext[pk] = settings[pk]
          if (JSON.stringify(copy.plugins[j]) !== JSON.stringify(pnext)) {
            copy.plugins[j] = pnext
            dirty = true
          }
        }
      }
    }
    if (!dirty) return false
    persistShellConfig(copy)
    return true
  }
}
