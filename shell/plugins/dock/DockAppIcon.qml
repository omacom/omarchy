import QtQuick
import qs.Commons

// A theme switch redraws Omarchy's app icons. The icon on screen stays until
// its successor has loaded, rather than blanking while it loads, and the new
// one fades in over it like the bar's palette.
Item {
  id: appIcon

  property url source
  property url fallbackSource
  property int iconSize: 32
  property bool usingFallback: false

  function reveal() {
    if (current.status !== Image.Loading && previous.source.toString() !== "") fadeIn.restart()
  }

  function showFallback() {
    fadeIn.stop()
    usingFallback = true
    current.opacity = previous.source.toString() !== "" ? 0 : 1
    current.source = appIcon.fallbackSource
  }

  onSourceChanged: {
    fadeIn.stop()
    usingFallback = false
    // Set while the current image still holds it, so it comes from the
    // cache. One still loading leaves the icon on screen where it is.
    if (current.status === Image.Ready) previous.source = current.source
    current.opacity = previous.source.toString() !== "" ? 0 : 1
    current.source = appIcon.source
    appIcon.reveal()
  }

  onFallbackSourceChanged: {
    if (appIcon.fallbackSource.toString() === "") {
      if (usingFallback) {
        usingFallback = false
        fadeIn.stop()
        if (current.status === Image.Ready) previous.source = current.source
        current.opacity = previous.source.toString() !== "" ? 0 : 1
        current.source = appIcon.source
      }
    } else if (usingFallback) {
      fadeIn.stop()
      if (current.status === Image.Ready) previous.source = current.source
      current.opacity = previous.source.toString() !== "" ? 0 : 1
      current.source = appIcon.fallbackSource
      appIcon.reveal()
    } else if (current.status === Image.Error) {
      showFallback()
    }
  }

  Component.onCompleted: current.source = appIcon.source

  Image {
    id: previous
    objectName: "dockIconPrevious"
    anchors.fill: parent
    sourceSize: current.sourceSize
    fillMode: Image.PreserveAspectFit
    asynchronous: true
    smooth: true
    mipmap: true
  }

  Image {
    id: current
    objectName: "dockIconCurrent"
    anchors.fill: parent
    sourceSize: Qt.size(appIcon.iconSize * 2, appIcon.iconSize * 2)
    fillMode: Image.PreserveAspectFit
    asynchronous: true
    smooth: true
    mipmap: true
    onStatusChanged: {
      if (status === Image.Error && !appIcon.usingFallback && appIcon.fallbackSource.toString() !== "") {
        appIcon.showFallback()
      } else {
        appIcon.reveal()
      }
    }
  }

  NumberAnimation {
    id: fadeIn
    target: current
    property: "opacity"
    to: 1
    duration: Style.duration(250)
    easing.type: Easing.OutCubic
    onFinished: previous.source = ""
  }
}
