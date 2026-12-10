pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import "AudioNodesModel.js" as Model

// Which PipeWire nodes the audio panel and the microphone widget leave out:
// the shell's own level meters, and the nodes a platform's audio processing
// adds, which its platform package names in the fixed platform root (see
// Model.parsePlatformAudio). No environment variable moves that file, and most
// machines have none, so nothing of theirs is left out.
Singleton {
  id: root

  // Read synchronously at startup (the FileView blocks loading), then kept
  // current by its load handlers below. Binding this to the missing flag
  // the handlers write — as it was — loops on every shell start.
  property var hints: Model.parsePlatformAudio(hintsFile.text())

  // Whether the platform's hints hide a node, given the names of every node
  // now in the graph (for a "replaced" node).
  function platformHides(name, nodeNames) {
    return Model.platformHidesNode(name, hints, nodeNames)
  }

  function isShellLevelMeter(name) {
    return Model.isShellLevelMeter(name)
  }

  // Which capture streams are actively recording from the microphone source,
  // from its link groups. A corked stream and one recording a sink monitor
  // are not an app using the microphone; see Model.activeRecordingStreams.
  function activeRecordingStreams(micLinkGroups, sourceId, activeState, nodeNames) {
    return Model.activeRecordingStreams(micLinkGroups, sourceId, activeState, nodeNames, function(name) {
      return root.isShellLevelMeter(name) || root.platformHides(name, nodeNames)
    })
  }

  FileView {
    id: hintsFile

    // A file that went away hints nothing, whatever text() still holds.
    property bool missing: false

    path: "/usr/share/omarchy-platform/audio.json"
    blockLoading: true
    watchChanges: true
    printErrors: false
    onLoaded: {
      missing = false
      root.hints = Model.parsePlatformAudio(text())
    }
    onLoadFailed: {
      missing = true
      root.hints = Model.parsePlatformAudio("")
    }
    onFileChanged: reload()
  }
}
