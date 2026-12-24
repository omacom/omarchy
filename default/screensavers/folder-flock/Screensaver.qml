import QtQuick
import QtQuick.Window

// Folders flapping their covers across an evening sky, shedding a page now and
// then. Each is a sprite sheet the GPU steps through, moved by animators on the
// render thread, so no code runs per frame.
//
// The colors are in the sprites rather than from the theme: this one belongs to
// the Omac OS 9 overhaul, whose folders were this lavender.
Rectangle {
  id: root

  // How many real pixels a pixel of the drawing is, at the least.
  readonly property int unit: Math.max(1, Math.round(Math.min(width, height) * Screen.devicePixelRatio / 1080))
  readonly property int lanes: Math.max(6, Math.round(12 * Math.sqrt(height / width * 16 / 9)))

  gradient: Gradient {
    GradientStop { position: 0; color: "#1a1a3a" }
    GradientStop { position: 1; color: "#5a5a9c" }
  }

  // The same scatter every time, the same on every display.
  function scatter(index, salt) {
    const spun = Math.sin(index * 127.1 + salt * 311.7) * 43758.5453
    return spun - Math.floor(spun)
  }

  component Sprite: AnimatedSprite {
    property real pixel

    frameCount: 8
    interpolate: false
    smooth: false
    scale: pixel
    transformOrigin: Item.TopLeft
  }

  Repeater {
    model: root.lanes

    Item {
      id: flight

      required property int index

      // Three distances, each a whole number of pixels to a pixel, the near
      // ones larger, faster and in front.
      readonly property int near: [0, 1, 0, 2, 1, 0][index % 6]
      readonly property real pixel: root.unit * (near + 3) / Screen.devicePixelRatio
      readonly property real size: 60 * pixel
      readonly property int crossing: root.width / root.height * [17000, 12500, 9000][near] + 4000
      readonly property real head: root.scatter(index, 3)
      // They climb as they cross, so the lanes start low.
      readonly property real climb: root.height * 0.16
      readonly property real lane: (index + 0.5) / root.lanes * root.height * 1.05 - size * 0.5 + climb * 0.5

      z: near
      width: size
      height: size
      opacity: [0.62, 0.85, 1][near]

      Item {
        id: folder

        width: flight.size
        height: flight.size

        Sprite {
          source: "folder.png"
          frameWidth: 60
          frameHeight: 60
          width: 60
          height: 60
          pixel: flight.pixel
          // A rate each, so no two flap in step for long.
          frameRate: 10 - flight.near * 1.5 + root.scatter(flight.index, 7) * 4
        }
      }

      // Each starts partway across, so the sky is full from the first frame.
      ParallelAnimation {
        running: true

        SequentialAnimation {
          XAnimator { target: folder; from: -flight.size + (root.width + flight.size) * flight.head; to: root.width; duration: flight.crossing * (1 - flight.head) }
          XAnimator { target: folder; from: -flight.size; to: root.width; duration: flight.crossing; loops: Animation.Infinite }
        }
        SequentialAnimation {
          YAnimator { target: folder; from: flight.lane - flight.climb * flight.head; to: flight.lane - flight.climb; duration: flight.crossing * (1 - flight.head) }
          YAnimator { target: folder; from: flight.lane; to: flight.lane - flight.climb; duration: flight.crossing; loops: Animation.Infinite }
        }
      }

      // A page let go of, tumbling down and back.
      Item {
        id: page

        readonly property real drop: root.scatter(flight.index, 5)
        readonly property int fall: 15000 - flight.near * 3000
        readonly property real home: root.width * (0.1 + 0.85 * root.scatter(flight.index, 6))

        visible: flight.index % 2 === 0
        x: home

        Sprite {
          source: "sheet.png"
          frameWidth: 32
          frameHeight: 32
          width: 32
          height: 32
          pixel: flight.pixel
          frameRate: 5 + root.scatter(flight.index, 8) * 4
        }

        SequentialAnimation {
          running: page.visible

          YAnimator { target: page; from: root.height * page.drop; to: root.height; duration: page.fall * (1 - page.drop) }
          YAnimator { target: page; from: -flight.size; to: root.height; duration: page.fall; loops: Animation.Infinite }
        }
        SequentialAnimation {
          running: page.visible
          loops: Animation.Infinite

          XAnimator { target: page; from: page.home; to: page.home - flight.size * 0.8; duration: 2300; easing.type: Easing.InOutSine }
          XAnimator { target: page; from: page.home - flight.size * 0.8; to: page.home; duration: 2300; easing.type: Easing.InOutSine }
        }
      }
    }
  }
}
