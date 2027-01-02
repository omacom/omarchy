import QtQuick
import qs.Commons
import qs.Commons as Commons

// The shell draws stills only. OWE owns video backgrounds on the desktop, and
// it feeds the lock screen through its own socket.
Item {
  id: root

  property string path: ""
  property int version: 0
  // Query parameter name for cache-busting so lock-only overwrites (?lockv=)
  // never collide with the desktop background cache (?v=).
  property string versionPrefix: "v"
  // Unversioned images cache by path. A caller whose version changes with every
  // new file, as the lock's does, may cache too: the version is in the URL.
  property bool cached: version === 0
  // A caller that knows the size its screen needs, in physical pixels, sets
  // constrainDecode and decodeSize. The image then waits for that size rather
  // than decoding at the file's native size first.
  property bool constrainDecode: false
  property size decodeSize: Qt.size(0, 0)
  property int fillMode: Image.PreserveAspectCrop
  property color backgroundColor: Commons.Color.background
  readonly property var current: imageLoader.item
  readonly property bool ready: current ? current.ready : false
  // The file behind path could not be loaded, as when it was deleted.
  readonly property bool failed: current ? current.failed : false
  readonly property bool video: Util.isVideoPath(path)
  // Cache-bust images selected in a running lock session, so a theme switch
  // that replaces the file behind an unchanged path shows the new pixels.
  readonly property url imageUrl: path && !video ? Util.fileUrl(path) + (version || versionPrefix !== "v" ? "?" + versionPrefix + "=" + version : "") : ""

  Rectangle {
    anchors.fill: parent
    color: root.backgroundColor
    visible: root.path !== "" && !root.video && root.fillMode === Image.PreserveAspectFit
  }

  Loader {
    id: imageLoader
    anchors.fill: parent
    active: root.path !== "" && !root.video
    sourceComponent: imageComponent
  }

  Component {
    id: imageComponent

    Image {
      readonly property bool ready: status === Image.Ready
      readonly property bool failed: status === Image.Error
      source: !root.constrainDecode || root.decodeSize.width > 0 ? root.imageUrl : ""
      fillMode: root.fillMode
      smooth: true
      mipmap: true
      asynchronous: true
      cache: root.cached
      sourceSize.width: root.constrainDecode ? root.decodeSize.width : (root.version > 0 ? width : 0)
      sourceSize.height: root.constrainDecode ? root.decodeSize.height : (root.version > 0 ? height : 0)
    }
  }
}
