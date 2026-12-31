import QtQuick
import QtQuick.Effects

// An outer-only shadow. Masking out the card avoids tinting translucent fills.
// The padded source includes the complete blur; this item never handles input.
// Instantiate through a Loader only when spec.enabled is true.
Item {
  id: root
  required property var spec
  property real radius: 0
  property real roundingPower: 2

  Item {
    id: padded
    x: -root.spec.left
    y: -root.spec.top
    width: root.width + root.spec.left + root.spec.right
    height: root.height + root.spec.top + root.spec.bottom
    // Its textures would take hundreds of megabytes for a card a theme made huge.
    visible: width * height <= 16000000

    Item {
      id: shadowSource
      anchors.fill: parent

      RectangularShadow {
        x: root.spec.left
        y: root.spec.top
        width: root.width
        height: root.height
        radius: Math.min(root.radius, root.width / 2, root.height / 2)
        color: root.spec.color
        blur: root.spec.blur
        spread: root.spec.spread
        offset: Qt.vector2d(root.spec.offsetX, root.spec.offsetY)
      }
    }

    Item {
      id: maskSource
      anchors.fill: parent

      CornerRectangle {
        x: root.spec.left
        y: root.spec.top
        width: root.width
        height: root.height
        radius: root.radius
        roundingPower: root.roundingPower
      }
    }

    ShaderEffectSource {
      id: shadowTexture
      sourceItem: shadowSource
      hideSource: true
      visible: false
    }

    ShaderEffectSource {
      id: maskTexture
      sourceItem: maskSource
      hideSource: true
      visible: false
    }

    MultiEffect {
      anchors.fill: parent
      source: shadowTexture
      maskEnabled: true
      maskSource: maskTexture
      maskInverted: true
      // Fade with the mask's own edge: a hard cut leaves a light rim where the
      // card only partly covers a pixel.
      maskThresholdMin: 0.5
      maskSpreadAtMin: 1.0
    }
  }
}
