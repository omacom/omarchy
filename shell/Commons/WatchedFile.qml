import QtQuick
import Quickshell.Io

// A small local file's text, read synchronously on first use and on every
// change; bind to `text` as to FileView's text(). Every read is synchronous
// because FileView's reload() joins a background read already running, which
// would keep a deleted or replaced file's old contents.
QtObject {
  id: root

  property string path: ""
  readonly property string text: reader.text()

  // Set this for files the omarchy package ships. Replacing the package, as
  // switching between omarchy and omarchy-dev does, deletes their directories
  // and the watches with them, so a file that vanishes is looked for until it
  // is back.
  property bool packaged: false
  property bool missing: false

  // Watch first, then read: FileView's reload() reads and only then replaces
  // its watcher, so a change landing between the two would be lost.
  function reread() {
    watcher.reload()
    reader.reload()
    missing = packaged && text === ""
  }

  // Both FileViews follow `path` in no set order, so read again once both have.
  onPathChanged: {
    missing = false
    Qt.callLater(function() { root.reader.reload() })
  }

  readonly property Timer search: Timer {
    interval: 1000
    repeat: true
    running: root.missing
    onTriggered: root.reread()
  }

  readonly property FileView reader: FileView {
    path: root.path
    printErrors: false
    preload: false
    blockAllReads: true
  }

  readonly property FileView watcher: FileView {
    path: root.path
    watchChanges: true
    printErrors: false
    preload: false
    onFileChanged: root.reread()
  }
}
