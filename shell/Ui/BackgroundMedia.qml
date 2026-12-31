import QtQuick
import qs.Commons

// The shell draws stills only. OWE owns video backgrounds on the desktop, and
// it feeds the lock screen through its own socket.
Item {
  id: root

  property string path: ""
  property int version: 0
  property string fill: "crop"
  property string backdrop: "solid"
  property color fillColor: "black"
  property real focalX: 0.5
  property real focalY: 0.5
  property bool responsiveRaster: false
  // Query parameter name for cache-busting so lock-only overwrites (?lockv=)
  // never collide with the desktop background cache (?v=).
  property string versionPrefix: "v"
  // Unversioned images cache by path. A caller whose version changes with every
  // new file, as the lock's does, may cache too: the version is in the URL.
  property bool cached: version === 0
  property bool retainWhileLoading: false
  property bool constrainDecode: false
  property size decodeSize: Qt.size(0, 0)
  readonly property var current: imageLoader.item
  readonly property bool ready: current ? current.ready : false
  readonly property int status: current ? current.status : Image.Null
  // The file behind path could not be loaded, as when it was deleted.
  readonly property bool failed: current ? current.failed : false
  readonly property bool video: Util.isVideoPath(path)
  // Cache-bust images selected in a running lock session, so a theme switch
  // that replaces the file behind an unchanged path shows the new pixels.
  readonly property url imageUrl: path && !video ? Util.fileUrl(path) + (version || versionPrefix !== "v" ? "?" + versionPrefix + "=" + version : "") : ""

  Loader {
    id: imageLoader
    anchors.fill: parent
    active: root.path !== "" && !root.video
    sourceComponent: imageComponent
  }

  Component {
    id: imageComponent

    WallpaperImage {
      mipmap: root.fill === "fit"
      readonly property bool ready: status === Image.Ready
      readonly property bool failed: status === Image.Error
      path: root.path
      fill: root.fill
      backdrop: root.backdrop
      fillColor: root.fillColor
      focalX: root.focalX
      focalY: root.focalY
      responsiveRaster: root.responsiveRaster
      sourceUrl: root.imageUrl
      useSourceSizeCap: root.constrainDecode || root.version > 0
      constrainDecode: root.constrainDecode
      decodeSize: root.decodeSize
      asynchronous: true
      retainWhileLoading: root.retainWhileLoading
      cache: root.cached
    }
  }
}
