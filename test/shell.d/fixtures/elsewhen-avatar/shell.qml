import QtQuick
import Quickshell
import Quickshell.Io

ShellRoot {
  id: root

  function finish(result) {
    resultFile.setText(JSON.stringify(result))
  }

  function grab() {
    face.item.grabToImage(function(shot) {
      var saved = shot.saveToFile(Quickshell.env("AVATAR_SHOT"))
      root.finish({ ok: saved, error: saved ? "" : "could not save the drawn avatar" })
    })
  }

  FileView {
    id: resultFile
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    atomicWrites: true
  }

  FloatingWindow {
    implicitWidth: 120
    implicitHeight: 120
    color: "black"

    Loader {
      id: face
      anchors.centerIn: parent
      source: Quickshell.env("AVATAR_QML")
      onLoaded: {
        item.name = "Face"
        item.size = 64
      }
    }
  }

  // Frames, not time: the picture lands after the letter has been drawn, as
  // when a profile arrives in an open panel, and is grabbed once it has too.
  FrameAnimation {
    property int lettered: 0
    property int drawn: 0
    running: face.item !== null && drawn < 4
    onTriggered: {
      if (lettered < 4) {
        lettered += 1
        if (lettered === 4) face.item.source = Quickshell.env("AVATAR_IMAGE")
        return
      }
      if (!face.item.pictured) return
      drawn += 1
      if (drawn === 4) root.grab()
    }
  }
}
