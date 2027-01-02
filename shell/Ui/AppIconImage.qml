import QtQuick
import Quickshell

// A square app icon, sharp at any display scale and from any icon theme.
//
// The icon is decoded at the exact number of physical pixels it covers and
// drawn without smoothing, one texel to one pixel. At a fractional scale most
// items start partway into a pixel, where smoothing would blend every pixel
// with its neighbors. Unsmoothed, each pixel takes a single texel, so the icon
// comes out as it was decoded.
//
// That only holds at the icon's own size. While it is magnified, or when its
// image is not square and so does not decode at the size asked for, a larger
// decode is drawn smoothed instead.
Item {
  id: root

  property url source
  property bool asynchronous: true
  // Whether this item, or one it is in, is scaled.
  property bool magnified: scale !== 1
  readonly property alias status: exact.status

  // The window's scale, since Screen.devicePixelRatio is always a whole number.
  readonly property real dpr: QsWindow.window ? QsWindow.window.devicePixelRatio : 1
  readonly property int pixels: Math.round(width * dpr)
  // Qt multiplies the sourceSize of these formats by the window's scale, and
  // takes that of any other as physical pixels.
  readonly property bool scalable: /^image:|\.(svgz?|pdf)([?#].*)?$/i.test(String(source))
  readonly property int decodeSize: scalable ? Math.round(width) : pixels
  readonly property bool matched: exact.implicitWidth === exact.implicitHeight
    && Math.round(exact.implicitWidth * (scalable ? dpr : 1)) === pixels
  readonly property bool smoothed: magnified || (status === Image.Ready && !matched)

  Image {
    id: exact
    // An icon that starts exactly halfway into a pixel has two texels equally
    // close to each pixel, and rounding would double some rows and drop others.
    // This breaks the tie.
    x: 1 / 64
    y: 1 / 64
    width: root.pixels / root.dpr
    height: width
    visible: !root.smoothed || large.status !== Image.Ready
    source: root.source
    sourceSize: Qt.size(root.decodeSize, root.decodeSize)
    fillMode: Image.PreserveAspectFit
    asynchronous: root.asynchronous
    // The dock resizes its icons to fit, which decodes them again.
    retainWhileLoading: true
    smooth: false
  }

  // Decoded only once it is needed: most icons are never magnified. The exact
  // one stays until it has loaded.
  Image {
    id: large
    anchors.fill: parent
    visible: root.smoothed
    source: root.smoothed ? root.source : ""
    sourceSize: Qt.size(root.decodeSize * 2, root.decodeSize * 2)
    fillMode: Image.PreserveAspectFit
    // The exact icon is already visible. Decode the fallback file off the
    // UI thread, keeping themed image providers on the caller's thread.
    asynchronous: root.asynchronous || String(root.source).startsWith("file:")
    retainWhileLoading: true
    smooth: true
    mipmap: true
  }
}
