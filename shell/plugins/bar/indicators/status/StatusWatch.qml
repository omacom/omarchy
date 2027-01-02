import QtQuick

Connections {
  required property var probe
  ignoreUnknownSignals: true

  // The active block can mount in response to the very result it needs.
  Component.onCompleted: if (++probe.watchers === 1) probe.refresh()
  Component.onDestruction: probe.watchers--
  function onRefreshRequested() { probe.refresh() }
}
