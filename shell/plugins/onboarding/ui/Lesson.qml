import QtQuick
import qs.Commons
import "../lib/Ui.js" as Ui

// A lesson's card: Omi's line is its nudge while they're stalled, its cheer
// once they've done it, and the lesson's own otherwise. Back and Skip are icons
// at the top, beside the ✕, so they stay put from card to card; the bottom is
// for what the lesson itself offers. The corner card never has the
// keyboard, so each one's tooltip has the whole chord its key is (Ui.tutorialChord).
Panel {
  id: lesson

  property var step: null

  title: step ? step.title : ""
  note: step ? step.note || "" : ""
  says: !host || !step ? "" : host.cheering || host.omiHint || Ui.omiLine(step, "ask")
  crossKey: host ? chord("pause") : ""
  onClosed: host.askPause()

  function chord(action) { return Ui.tutorialChord(host.tutorialKeys[action]); }

  tools: [
    PlainButton {
      id: backButton
      visible: lesson.host.canBack
      tones: lesson.tones
      label: I18n.t("onboarding.back")
      key: lesson.chord("back")
      tipped: true
      onClicked: lesson.host.back()
      LineIcon { anchors.centerIn: parent; width: Style.space(14); name: "back"; color: backButton.ink }
    },
    PlainButton {
      id: skipButton
      tones: lesson.tones
      label: I18n.t("onboarding.skip")
      key: lesson.chord("skip")
      tipped: true
      onClicked: lesson.host.skip()
      LineIcon { anchors.centerIn: parent; width: Style.space(14); name: "skip"; color: skipButton.ink }
    }
  ]
  after: [
    TextButton {
      visible: lesson.host.canDoIt
      tones: lesson.tones
      text: I18n.t("onboarding.doItForMe")
      // Enter is the highlighted button's.
      key: lesson.chord(filled ? "primary" : "doit")
      filled: lesson.host.primaryText === ""
      onClicked: lesson.host.doIt()
    },
    TextButton {
      visible: lesson.host.primaryText !== ""
      tones: lesson.tones
      text: lesson.host.primaryText
      key: lesson.chord("primary")
      filled: true
      onClicked: lesson.host.primaryAction()
    }
  ]
}
