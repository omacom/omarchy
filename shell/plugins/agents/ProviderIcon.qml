import QtQuick
import qs.Commons

// A provider's mark, falling back to the bar glyph when it ships none.
Item {
  id: mark
  required property var panel
  property var provider: null
  property var candidates: panel.iconCandidatesForProvider(provider, panel.surface)
  property string candidatesKey: candidates.join("\n")
  property int candidateIndex: 0
  onCandidatesKeyChanged: candidateIndex = 0
  property real size: Style.font.heading

  width: size
  height: size

  Image {
    id: markImage
    anchors.fill: parent
    source: mark.candidateIndex < mark.candidates.length ? mark.candidates[mark.candidateIndex] : ""
    sourceSize.width: mark.size * 2
    sourceSize.height: mark.size * 2
    fillMode: Image.PreserveAspectFit
    // Advancing source from inside its own status change trips the
    // binding-loop detector; defer the step one tick.
    onStatusChanged: if (status === Image.Error && mark.candidateIndex < mark.candidates.length)
      Qt.callLater(function() { mark.candidateIndex++ })
  }

  Text {
    anchors.centerIn: parent
    visible: markImage.status !== Image.Ready
    textFormat: Text.PlainText
    text: mark.panel.barGlyph
    color: mark.panel.foreground
    font.family: mark.panel.fontFamily
    font.pixelSize: mark.size
  }
}
