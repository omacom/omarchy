import QtQuick
import qs.Commons as Commons
import qs.Ui

// Click-through live subtitle bar (excluded from OverlayWindow.mask).
BorderSurface {
  id: bar

  required property var hud

  property real subtitleFade: hud.subtitleVisible ? 1.0 : 0.0
  Behavior on subtitleFade {
    NumberAnimation {
      duration: hud.subtitleVisible ? Commons.Style.duration(180) : Commons.Style.duration(120)
      easing.type: Easing.OutCubic
    }
  }

  visible: opacity > 0.01
  opacity: hud.presence * subtitleFade
  z: 2
  anchors {
    bottom: parent.bottom
    bottomMargin: hud.barAt("bottom") + Commons.Style.space(116)
    horizontalCenter: parent.horizontalCenter
  }
  width: Math.min(parent.width - Commons.Style.space(160), Commons.Style.space(760))
  height: subtitleCol.implicitHeight + contentTopInset + contentBottomInset
  radius: Math.max(Commons.Style.cornerRadius, Commons.Style.space(10))
  color: Commons.Util.alpha(Commons.Color.popups.background, hud.darkMist ? 0.84 : 0.90)
  shadowSection: "popups"
  borderSpec: Commons.Border.surfaceSpec("popups", "border", Commons.Util.alpha(hud.ink, 0.16), Commons.Style.spacing.hairline)
  padding: Commons.Style.space(12)
  LayoutMirroring.enabled: hud.rightToLeft
  LayoutMirroring.childrenInherit: true

  transform: Translate {
    y: hud.subtitleVisible ? 0 : Commons.Style.space(6)
    Behavior on y {
      NumberAnimation {
        duration: hud.subtitleVisible ? Commons.Style.duration(180) : Commons.Style.duration(120)
        easing.type: Easing.Bezier
        easing.bezierCurve: Commons.Style.easeOut
      }
    }
  }

  Column {
    id: subtitleCol
    x: bar.contentLeftInset
    y: bar.contentTopInset
    width: bar.width - bar.contentLeftInset - bar.contentRightInset
    spacing: Commons.Style.space(4)

    Text {
      visible: hud.subtitleUserText !== ""
      width: parent.width
      text: Commons.I18n.t("voice.youLine").arg(hud.subtitleUserText)
      textFormat: Text.PlainText
      horizontalAlignment: Text.AlignLeft
      wrapMode: Text.Wrap
      maximumLineCount: 1
      elide: Text.ElideRight
      color: Commons.Util.alpha(hud.ink, 0.72)
      font.family: Commons.Style.font.proseFamily
      font.pixelSize: Commons.Style.font.body
    }

    Text {
      visible: hud.subtitleAssistantText !== ""
      width: parent.width
      text: hud.subtitleAssistantText
      textFormat: Text.PlainText
      horizontalAlignment: Text.AlignLeft
      wrapMode: Text.Wrap
      maximumLineCount: 3
      elide: Text.ElideRight
      color: hud.ink
      font.family: Commons.Style.font.proseFamily
      font.pixelSize: Commons.Style.font.heading
      font.weight: Font.Medium
    }
  }
}
