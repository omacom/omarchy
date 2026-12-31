import QtQuick
import qs.Commons

// Asks before anything that changes the system (a ground rule of onboarding). Centered,
// so it has the keyboard: Enter confirms, Esc cancels.
Panel {
  id: view

  // {title, question, note, confirmText} (Onboarding.askConfirm)
  property var ask: null

  title: ask ? ask.title : ""
  says: ask ? ask.question : ""
  note: !ask ? "" : ask.note + (host.dryRun ? " " + I18n.t("onboarding.confirmDryRun") : "")
  crossed: false

  Component.onCompleted: Qt.callLater(function () { yes.forceActiveFocus(); })
  Keys.onEscapePressed: view.host.answerConfirm(false)

  before: TextButton { keyed: true; tones: view.tones; text: I18n.t("onboarding.notNow"); key: "Esc"; onClicked: view.host.answerConfirm(false) }
  after: TextButton { id: yes; keyed: true; tones: view.tones; text: view.ask ? view.ask.confirmText : ""; key: "\u21b5"; filled: true; onClicked: view.host.answerConfirm(true) }
}
