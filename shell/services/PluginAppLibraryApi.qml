import QtQuick

// Detached application-library capability for third-party menus and cloned docks. Callbacks
// expose the supported app-list operations without retaining AppLibrary or its
// ShellRoot parent in the plugin-visible object graph.
QtObject {
  required property string ownerPluginId

  signal appsChanged()
  signal removalNeedsTerminal()

  property var _entryName: null
  property var _entrySubtext: null
  property var _sortedEntries: null
  property var _iconSource: null
  property var _refreshIcons: null
  property var _refreshVersions: null
  property var _version: null
  property var _dockClickMode: null
  property var _launch: null
  property var _remove: null

  function entryName(entry) {
    return _entryName ? _entryName(entry) : ""
  }

  function entrySubtext(entry) {
    return _entrySubtext ? _entrySubtext(entry) : ""
  }

  function sortedEntries(query) {
    return _sortedEntries ? _sortedEntries(String(query || "")) : []
  }

  function iconSource(icon) {
    return _iconSource ? _iconSource(icon) : ""
  }

  function refreshIcons() {
    if (_refreshIcons) _refreshIcons()
  }

  function refreshVersions() {
    if (_refreshVersions) _refreshVersions()
  }

  function version(entry) {
    return _version ? _version(entry) : ""
  }

  function dockClickMode(desktopId) {
    return _dockClickMode ? _dockClickMode(String(desktopId || "")) : ""
  }

  function launch(desktopId, name) {
    if (_launch) _launch(String(desktopId || ""), String(name || ""))
  }

  function remove(desktopId, name) {
    if (_remove) _remove(String(desktopId || ""), String(name || ""))
  }
}
