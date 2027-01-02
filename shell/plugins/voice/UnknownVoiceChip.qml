import QtQuick
import Quickshell
import qs.Commons as Commons
import qs.Ui as Ui

// For when Omi doesn't know someone who should be: with a cold, or at another microphone.
Ui.BorderSurface {
  id: chip

  required property var hud

  visible: hud.opened && hud.unknownVoices >= 3 && recent.running && !hud.popupOpen && hud.confirmation === ""
  opacity: hud.presence
  z: 3
  anchors { bottom: parent.bottom; bottomMargin: hud.barAt("bottom") + Commons.Style.space(56); horizontalCenter: parent.horizontalCenter }
  width: Math.min(content.implicitWidth + contentLeftInset + contentRightInset, parent.width - Commons.Style.space(32))
  height: content.implicitHeight + contentTopInset + contentBottomInset
  radius: Commons.Style.cornerRadius
  color: Commons.Color.popups.background
  fillGradient: Commons.Color.popups.backgroundGradient
  texture: Commons.Border.texture("popups")
  shadowSection: "popups"
  borderSpec: Commons.Border.surfaceSpec("popups", "border", Commons.Color.popups.border, Commons.Style.normalBorderWidth)
  padding: Commons.Style.spacing.sm
  LayoutMirroring.enabled: Commons.I18n.rightToLeft
  LayoutMirroring.childrenInherit: true

  Timer {
    id: recent
    interval: 10000
  }

  Connections {
    target: chip.hud
    function onUnknownVoicesChanged() { recent.restart() }
  }

  Row {
    id: content
    x: chip.contentLeftInset
    y: chip.contentTopInset
    spacing: Commons.Style.space(10)

    Text {
      anchors.verticalCenter: parent.verticalCenter
      leftPadding: Commons.Style.space(6)
      rightPadding: leftPadding
      textFormat: Text.PlainText
      text: Commons.I18n.t("voice.unknownVoice")
      color: Commons.Color.popups.text
      font.family: Commons.Style.font.family
      font.pixelSize: Commons.Style.font.body
    }

    Ui.Button {
      text: Commons.I18n.t("voice.listenAnyway")
      bordered: true
      foreground: Commons.Color.popups.text
      onClicked: {
        recent.stop()
        Quickshell.execDetached(["omarchy-voice", "speakers", "anyone"])
      }
    }
  }
}
