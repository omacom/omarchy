import QtQuick
import QtQuick.Window

// What the splash shows in the middle of the screen: the wordmark, or the
// theme's picture for it (omarchy-theme-set-splash-picture), enlarged in whole
// steps as omarchy-splashd does (scene_layout in its render.c). A screen too
// small for the picture shows the wordmark. It fills the screen it is on.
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

  readonly property real markBottom: middle.y + middle.height
  readonly property real density: unit / dot
  readonly property int step: picture.status !== Image.Ready ? 0 : Math.max(0, Math.floor(1e-6 + density * Math.min(
    Math.min(960, width / unit - 80) / picture.implicitWidth, Math.min(600, height / unit - 272) / picture.implicitHeight)))

  Item {
    id: middle

    width: mark.step ? picture.implicitWidth * mark.step * mark.dot : Math.min(810, Math.max(0, mark.width / mark.unit - 80)) * mark.unit
    height: mark.step ? picture.implicitHeight * mark.step * mark.dot : width * 19 / 81
    x: mark.step ? Math.floor((Math.round(mark.width / mark.dot) - picture.implicitWidth * mark.step) / 2) * mark.dot : (mark.width - width) / 2
    y: mark.step ? Math.floor((Math.round(mark.height / mark.dot) - picture.implicitHeight * mark.step) / 2) * mark.dot : (mark.height - height) / 2

    Image {
      id: picture
      anchors.fill: parent
      visible: mark.step
      source: mark.picturePath
      // As large as omarchy-theme-set-splash-picture makes one.
      sourceSize: Qt.size(320, 200)
      cache: false
      smooth: false
    }

    Logo {
      anchors.fill: parent
      visible: !mark.step && !mark.loading
      color: mark.color
      // Its bands overlap, so it fades as one picture.
      layer.enabled: true
    }
  }
}
