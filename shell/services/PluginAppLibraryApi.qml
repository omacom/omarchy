import QtQuick

// Detached application-library capability for third-party menus. Callbacks
// expose the supported app-list operations without retaining AppLibrary or its
// ShellRoot parent in the plugin-visible object graph.
QtObject {
  required property string ownerPluginId

  signal appsChanged()
  signal removalNeedsTerminal()

  property var _entryName: null
  property var _entrySubtext: null
  property var _sortedEntries: null
  property var _menuSearchOptions: null
  property var _recordMenuUsage: null
  property var _iconSource: null
  property var _refreshIcons: null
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

  function menuSearchOptions() {
    return _menuSearchOptions ? _menuSearchOptions() : ({})
  }

  function recordMenuUsage(id) {
    if (_recordMenuUsage) _recordMenuUsage(String(id || ""))
  }

  function iconSource(icon) {
    return _iconSource ? _iconSource(icon) : ""
  }

  function refreshIcons() {
    if (_refreshIcons) _refreshIcons()
  }

  function launch(desktopId, name) {
    if (_launch) _launch(String(desktopId || ""), String(name || ""))
  }

  function remove(desktopId, name) {
    if (_remove) _remove(String(desktopId || ""), String(name || ""))
  }
}
