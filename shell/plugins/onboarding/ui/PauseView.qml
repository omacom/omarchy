import QtQuick
import qs.Commons

// Esc from any lesson: keep going, or quit.
Panel {
  id: view

  title: I18n.t("onboarding.pauseTitle")
  says: I18n.t("onboarding.pauseSays")
  note: I18n.t("onboarding.pauseNote").arg("omarchy onboarding")
  crossed: false

  Component.onCompleted: Qt.callLater(function () { keepGoing.forceActiveFocus(); })
  Keys.onEscapePressed: view.host.resume()
  // Q, as shown on its button; Esc keeps going.
  Keys.onPressed: function (event) {
    if (event.modifiers & (Qt.ControlModifier | Qt.AltModifier | Qt.MetaModifier)) return;
    if (event.key === Qt.Key_Q) { event.accepted = true; view.host.dismiss(); }
  }

  before: TextButton { keyed: true; tones: view.tones; text: I18n.t("onboarding.quit"); key: "Q"; onClicked: view.host.dismiss() }
  after: TextButton { id: keepGoing; keyed: true; tones: view.tones; text: I18n.t("onboarding.keepGoing"); key: "Esc"; filled: true; onClicked: view.host.resume() }
}
