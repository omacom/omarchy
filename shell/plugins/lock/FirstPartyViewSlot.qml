import QtQuick

// Synchronous two-Loader authentication view slot shared by omarchy.lock and
// omarchy.polkit.
//
// Attempts to load a root-owned first-party view URL synchronously
// (`asynchronous: false`). Whenever `customSource` is empty, fails to compile,
// or unloads, `builtinLoader` activates synchronously on the same frame so an
// authentication surface can never strand blank.
Item {
  id: slot

  property string customSource: ""
  property Component builtinComponent: null
  property string label: "auth-view"

  readonly property bool customReady: customLoader.active && customLoader.status === Loader.Ready && !!customLoader.item
  readonly property var customItem: customReady ? customLoader.item : null
  readonly property var builtinItem: builtinLoader.item
  readonly property var activeView: customReady ? customLoader.item : builtinLoader.item

  Loader {
    id: customLoader
    anchors.fill: parent
    asynchronous: false
    active: slot.customSource !== ""
    source: active ? slot.customSource : ""
    onStatusChanged: {
      if (status === Loader.Error) {
        console.warn("omarchy " + slot.label + ": first-party view failed to load, falling back to built-in view:", source)
      }
    }
  }

  Loader {
    id: builtinLoader
    anchors.fill: parent
    asynchronous: false
    active: !slot.customReady
    sourceComponent: slot.builtinComponent
  }
}
