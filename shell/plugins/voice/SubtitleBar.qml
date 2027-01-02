import QtQuick
import qs.Commons as Commons
import qs.Ui
import "VoiceModel.js" as VoiceModel

// Click-through live subtitle bar (excluded from OverlayWindow.mask).
BorderSurface {
  id: bar

  required property var hud

  // Each word lights up as it is said, unless motion is reduced or the words can't be timed.
  readonly property var words: hud.subtitleAssistantText.split(/\s+/).filter(word => word !== "")
  readonly property bool followsWords: !Commons.Style.reduceMotion && words.length > 0 && hud.speechWordStartsMs.length === words.length
  readonly property bool speaking: hud.phase === "speaking"
  readonly property bool heard: hud.speechStartedAtMs > 0
  property int word: -1  // until the first one is heard
  readonly property var page: VoiceModel.wordPage(words, word, 10)

  function restart() {
    word = -1
  }

  Connections {
    target: bar.hud
    function onSpeechStartedAtMsChanged() { bar.restart() }
    function onSubtitleAssistantTextChanged() { bar.restart() }
  }

  FrameAnimation {
    running: bar.followsWords && bar.speaking && bar.heard && bar.hud.subtitleVisible && bar.word < bar.words.length - 1
    onTriggered: bar.word = VoiceModel.spokenWord(bar.hud.speechWordStartsMs, Date.now() - bar.hud.speechStartedAtMs, bar.word)
  }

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
      visible: hud.subtitleAssistantText !== "" && !bar.followsWords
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

    // The words share one line height and baseline, also where a script falls back to another font.
    Text {
      id: line
      visible: false
      text: bar.followsWords ? bar.page.words.join(" ") : ""
      textFormat: Text.PlainText
      font.family: Commons.Style.font.proseFamily
      font.pixelSize: Commons.Style.font.heading
      font.weight: Font.DemiBold
    }

    Flow {
      visible: bar.followsWords
      width: parent.width

      Repeater {
        model: bar.followsWords ? bar.page.words : []
        delegate: Item {
          id: chip
          required property int index
          required property string modelData
          readonly property int place: bar.page.start + index
          readonly property bool current: bar.speaking && place === bar.word
          readonly property bool said: !bar.speaking || place <= bar.word
          readonly property int fade: Commons.Style.duration(current ? 110 : 80)

          width: label.implicitWidth + Commons.Style.space(12)
          height: line.implicitHeight + Commons.Style.space(4)

          CornerRectangle {
            anchors.fill: parent
            radius: Math.max(Commons.Style.cornerRadius, Commons.Style.space(5))
            color: Commons.Util.alpha(Commons.Color.accent, hud.darkMist ? 0.28 : 0.20)
            opacity: chip.current ? 1 : 0
            Behavior on opacity { NumberAnimation { duration: chip.fade; easing.type: Easing.OutCubic } }
          }

          Text {
            id: label
            anchors.horizontalCenter: parent.horizontalCenter
            y: Commons.Style.space(2) + line.baselineOffset - baselineOffset
            text: chip.modelData
            textFormat: Text.PlainText
            color: hud.ink
            opacity: chip.said ? 1 : 0.5
            font.family: Commons.Style.font.proseFamily
            font.pixelSize: Commons.Style.font.heading
            font.weight: Font.DemiBold
            scale: chip.current ? 1.07 : 1
            Behavior on scale {
              NumberAnimation { duration: chip.fade; easing.type: Easing.Bezier; easing.bezierCurve: Commons.Style.easeOut }
            }
          }
        }
      }
    }
  }
}
