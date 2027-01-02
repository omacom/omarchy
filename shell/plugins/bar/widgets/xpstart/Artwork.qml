import QtQuick

Image {
  required property string artwork
  property url fallback: ""
  source: artwork ? Qt.resolvedUrl("art/" + artwork + ".png") : fallback
  mipmap: true
  height: width
}
