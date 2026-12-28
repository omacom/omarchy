import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Search/prompt header bar with back button, FilterInput, and placeholder text.
CornerRectangle {
  id: header

  property bool showBack: false
  property bool deleteConfirmOpen: false
  property Item keyHandler: null
  property string filterText: ""
  property string placeholderText: ""
  property color foreground: Commons.Color.menu.text
  property color selectedText: Commons.Color.menu.selectedText
  property string fontFamily: Style.font.menuFamily

  property alias filterInput: filterInput

  signal backClicked()
  signal filterEdited(string text)

  function focusInput() {
    filterInput.forceActiveFocus()
  }

  function syncText(nextText) {
    if (filterInput.text !== nextText) filterInput.text = nextText
  }

  color: "transparent"

  PanelActionButton {
    id: backButton
    visible: header.showBack
    enabled: !header.deleteConfirmOpen
    anchors.left: parent.left
    anchors.verticalCenter: parent.verticalCenter
    iconText: Commons.I18n.rightToLeft ? "→" : "←"
    tooltipText: Commons.I18n.t("common.back")
    foreground: Util.alpha(header.foreground, 0.55)
    hoverColor: header.selectedText
    fontFamily: header.fontFamily
    fontSize: Style.font.heading
    onClicked: header.backClicked()
  }

  FilterInput {
    id: filterInput
    anchors.left: backButton.visible ? backButton.right : parent.left
    anchors.leftMargin: backButton.visible ? Style.spacing.sm : 0
    anchors.right: parent.right
    anchors.verticalCenter: parent.verticalCenter
    keyHandler: header.keyHandler
    // Input-method commits bypass key handling, so the dialog has to refuse them here.
    readOnly: header.deleteConfirmOpen
    color: header.foreground
    font.family: header.fontFamily
    font.pixelSize: Style.font.heading
    onTextChanged: if (text !== header.filterText) header.filterEdited(text)
  }

  Text {
    textFormat: Text.PlainText
    anchors.fill: filterInput
    verticalAlignment: Text.AlignVCenter
    visible: !header.filterText && !filterInput.preeditText
    text: header.placeholderText
    color: header.foreground
    opacity: 0.58
    font.family: header.fontFamily
    font.pixelSize: Style.font.heading
    elide: Text.ElideRight
  }
}
