import QtQuick
import QtQuick.Effects

// Renders either outer or inset multi-layer shadows for a Shadow spec.
// Outer mode composites all outer layers and masks out the surface interior so
// translucent fills are never tinted. Inset mode masks each layer inside the
// surface's CornerRectangle so inset shadows clip cleanly to radius and
// roundingPower. Instantiate through a Loader only when layers are non-empty.
Item {
  id: root
  required property var spec
  property bool inset: false
  property real radius: 0
  property real roundingPower: 2

  readonly property var layers: root.inset
    ? (root.spec && root.spec.insetLayers ? root.spec.insetLayers : [])
    : (root.spec && root.spec.outerLayers ? root.spec.outerLayers
       : (root.spec && root.spec.enabled ? [root.spec] : []))

  readonly property real clampedRadius: Math.min(root.radius, root.width / 2, root.height / 2)

  Loader {
    active: !root.inset && root.layers.length > 0 && root.width > 0 && root.height > 0
    sourceComponent: Item {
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

        Repeater {
          model: root.layers
          RectangularShadow {
            required property var modelData
            required property int index
            z: -index
            x: root.spec.left
            y: root.spec.top
            width: root.width
            height: root.height
            radius: root.clampedRadius
            color: modelData.color
            blur: modelData.blur
            spread: modelData.spread
            offset: Qt.vector2d(modelData.offsetX, modelData.offsetY)
          }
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

  Loader {
    anchors.fill: parent
    active: root.inset && root.layers.length > 0 && root.width > 0 && root.height > 0
    sourceComponent: Item {
      id: insetBox
      anchors.fill: parent
      visible: width * height <= 16000000

      Repeater {
        model: root.layers
        Item {
          id: insetLayer
          required property var modelData
          required property int index
          z: -index
          anchors.fill: parent

          CornerRectangle {
            id: fillSource
            anchors.fill: parent
            radius: root.radius
            roundingPower: root.roundingPower
            color: insetLayer.modelData.color
          }

          Item {
            id: holeSource
            anchors.fill: parent

            // Negative spread shrinks the unshadowed interior hole so positive
            // CSS inset spread thickens the inner shadow.
            RectangularShadow {
              x: 0
              y: 0
              width: insetLayer.width
              height: insetLayer.height
              radius: Math.max(0, root.clampedRadius - Math.max(0, insetLayer.modelData.spread))
              color: "#ffffff"
              blur: insetLayer.modelData.blur
              spread: -insetLayer.modelData.spread
              offset: Qt.vector2d(insetLayer.modelData.offsetX, insetLayer.modelData.offsetY)
              visible: width - insetLayer.modelData.spread * 2 > 0
                    && height - insetLayer.modelData.spread * 2 > 0
            }
          }

          ShaderEffectSource {
            id: fillTexture
            sourceItem: fillSource
            hideSource: true
            visible: false
          }

          ShaderEffectSource {
            id: holeTexture
            sourceItem: holeSource
            hideSource: true
            visible: false
          }

          MultiEffect {
            anchors.fill: parent
            source: fillTexture
            maskEnabled: true
            maskSource: holeTexture
            maskInverted: true
            maskThresholdMin: 0.5
            maskSpreadAtMin: 1.0
          }
        }
      }
    }
  }
}
