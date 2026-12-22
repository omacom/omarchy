import QtQuick

TextMetrics {
  id: root

  required property string fontFamily
  required property int pixelSize

  // Supersample scalable outlines. Bitmap strikes have their own ink at each size.
  readonly property int scale: sample.fontInfo.pixelSize === sample.font.pixelSize ? 100 : 1
  readonly property rect ink: Qt.rect(tightBoundingRect.x / scale, tightBoundingRect.y / scale,
    tightBoundingRect.width / scale, tightBoundingRect.height / scale)

  font.family: fontFamily
  font.pixelSize: pixelSize * scale

  readonly property Text sample: Text {
    visible: false
    textFormat: Text.PlainText
    text: root.text
    font.family: root.fontFamily
    font.pixelSize: root.pixelSize * 100
  }
}
