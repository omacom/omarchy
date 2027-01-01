import QtQuick
import QtQuick.Window
import Quickshell.Io

// What the splash shows in the middle of the screen: the wordmark, or the
// theme's picture for it (omarchy-theme-set-splash-picture). Pixel art (up to
// 320 by 200) is enlarged in whole steps; larger pictures fit smoothly into
// the 960 by 600 logical box, matching omarchy-splashd's scene_layout in
// render.c so the handoff has no jump. A screen too small for the picture
// shows the wordmark. It fills the screen it is on.
Item {
  id: mark

  property color color
  // The lock screen shows its own user's. This one is of whoever set the
  // machine's last.
  property url picturePath: "file:///var/lib/omarchy/login/unlock-picture.png"
  // For a picture straight from a theme, which can be of any size.
  property alias asynchronous: picture.asynchronous
  readonly property bool loading: picture.status === Image.Loading
  // One of the splash's pixels, and one of the display's, in the window's.
  property real unit: 1
  property real dot: 1 / Screen.devicePixelRatio
  property url pictureSource: ""
  property bool completed: false

  // Check local file:// targets before handing them to Image so missing
  // optional splash pictures fall back to the wordmark without scene errors.
  function syncPictureSource() {
    if (!completed) return
    const raw = String(picturePath || "")
    if (raw === "") {
      pictureSource = ""
      return
    }
    if (!raw.startsWith("file://")) {
      pictureSource = picturePath
      return
    }
    const stripped = raw.slice(7).replace(/[?#].*$/, "")
    let localPath = stripped
    try {
      localPath = decodeURIComponent(stripped)
    } catch (e) {}
    pictureFile.path = localPath
    pictureFile.reload()
    const exists = pictureFile.data().byteLength > 0
    pictureFile.path = ""
    pictureSource = exists ? picturePath : ""
  }

  onPicturePathChanged: syncPictureSource()
  Component.onCompleted: {
    completed = true
    syncPictureSource()
  }

  FileView {
    id: pictureFile
    preload: false
    blockLoading: true
    blockAllReads: true
    printErrors: false
  }

  readonly property real markBottom: middle.y + middle.height
  readonly property real density: unit / dot
  readonly property bool readyPicture: picture.status === Image.Ready && picture.implicitWidth > 0 && picture.implicitHeight > 0
  readonly property bool pixelArt: picture.implicitWidth <= 320 && picture.implicitHeight <= 200
  readonly property real availW: Math.min(960, width / unit - 80)
  readonly property real availH: Math.min(600, height / unit - 272)
  readonly property int step: !readyPicture || !pixelArt ? 0 : Math.max(0, Math.floor(1e-6 + density * Math.min(
    availW / picture.implicitWidth, availH / picture.implicitHeight)))
  readonly property real hiResFit: !readyPicture || pixelArt || availW <= 0 || availH <= 0 ? 0
    : Math.min(1, availW / picture.implicitWidth, availH / picture.implicitHeight)
  readonly property int picW: !readyPicture ? 0
    : pixelArt ? picture.implicitWidth * step
    : hiResFit > 0 ? Math.max(1, Math.floor(1e-6 + picture.implicitWidth * hiResFit * density)) : 0
  readonly property int picH: !readyPicture ? 0
    : pixelArt ? picture.implicitHeight * step
    : hiResFit > 0 ? Math.max(1, Math.floor(1e-6 + picture.implicitHeight * hiResFit * density)) : 0
  readonly property bool hasPicture: picW > 0 && picH > 0

  Item {
    id: middle

    width: mark.hasPicture ? mark.picW * mark.dot : Math.min(810, Math.max(0, mark.width / mark.unit - 80)) * mark.unit
    height: mark.hasPicture ? mark.picH * mark.dot : width * 19 / 81
    x: mark.hasPicture ? Math.floor((Math.round(mark.width / mark.dot) - mark.picW) / 2) * mark.dot : (mark.width - width) / 2
    y: mark.hasPicture ? Math.floor((Math.round(mark.height / mark.dot) - mark.picH) / 2) * mark.dot : (mark.height - height) / 2

    Image {
      id: picture
      anchors.fill: parent
      visible: mark.hasPicture
      source: mark.pictureSource
      // As large as omarchy-theme-set-splash-picture makes one.
      sourceSize: Qt.size(1920, 1200)
      cache: false
      smooth: !mark.pixelArt
      mipmap: !mark.pixelArt
    }

    Logo {
      anchors.fill: parent
      visible: !mark.hasPicture && !mark.loading
      color: mark.color
      // Its bands overlap, so it fades as one picture.
      layer.enabled: true
    }
  }
}
