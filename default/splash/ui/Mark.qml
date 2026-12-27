import QtQuick
import QtQuick.Window

// What the splash shows in the middle of the screen: the wordmark, or the
// theme's picture for it (omarchy-theme-set-splash-picture), enlarged in whole
// steps as omarchy-splashd does (scene_layout in its render.c). It fills the
// screen it is on.
Item {
  id: mark

  property color color
  // One of the splash's pixels, and one of the display's, in the window's.
  property real unit: 1
  property real dot: 1 / Screen.devicePixelRatio

  readonly property real markBottom: middle.y + middle.height
  readonly property real density: unit / dot
  readonly property int step: picture.status !== Image.Ready ? 0 : Math.max(1, Math.floor(density * Math.min(
    Math.min(960, width / unit - 80) / picture.implicitWidth, Math.min(600, height / unit - 272) / picture.implicitHeight)))

  Item {
    id: middle

    width: mark.step ? picture.implicitWidth * mark.step * mark.dot : Math.min(810, Math.max(0, mark.width / mark.unit - 80)) * mark.unit
    height: mark.step ? picture.implicitHeight * mark.step * mark.dot : width * 19 / 81
    x: mark.step ? Math.floor((mark.width - width) / mark.dot / 2) * mark.dot : (mark.width - width) / 2
    y: mark.step ? Math.floor((mark.height - height) / mark.dot / 2) * mark.dot : (mark.height - height) / 2
    // One picture to whatever fades it.
    layer.enabled: true

    Image {
      id: picture
      anchors.fill: parent
      source: "file:///var/lib/omarchy/login/unlock-picture.png"
      cache: false
      smooth: false
    }

    Logo {
      anchors.fill: parent
      visible: !mark.step
      color: mark.color
    }
  }
}
