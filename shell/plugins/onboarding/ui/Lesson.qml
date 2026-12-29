import QtQuick
import qs.Commons
import "../lib/Ui.js" as Ui

// A lesson's card: Omi's line is its nudge while they're stalled, its cheer
// once they've done it, and the lesson's own otherwise. Its buttons are Back,
// Skip and, when there is one, the main one. The corner card never has the
// keyboard, so each one's tooltip has the whole chord its key is (Ui.tutorialChord).
Panel {
  id: lesson

  property var step: null

  title: step ? step.title : ""
  note: step ? step.note || "" : ""
  says: !host || !step ? "" : host.cheering || host.omiHint || Ui.omiLine(step, "ask")
  crossKey: host && step ? Ui.isCentered(step.id) ? "Esc" : chord("pause") : ""
  onClosed: host.askPause()

  function chord(action) { return Ui.tutorialChord(host.tutorialKeys[action]); }

  before: [
    TextButton { visible: lesson.host.canBack; tones: lesson.tones; text: I18n.t("onboarding.back"); key: lesson.chord("back"); onClicked: lesson.host.back() },
    TextButton { tones: lesson.tones; text: I18n.t("onboarding.skip"); key: lesson.chord("skip"); onClicked: lesson.host.skip() }
  ]
  after: [
    TextButton {
      visible: lesson.host.canDoIt
      tones: lesson.tones
      text: I18n.t("onboarding.doItForMe")
      key: lesson.chord("doit")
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
