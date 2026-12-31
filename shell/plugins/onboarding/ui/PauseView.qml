import QtQuick
import qs.Commons

// Esc from any lesson: Enter keeps going, and Esc again quits.
Panel {
  id: view

  title: I18n.t("onboarding.pauseTitle")
  says: I18n.t("onboarding.pauseSays")
  note: I18n.t("onboarding.pauseNote").arg("omarchy onboarding")
  crossed: false

  Component.onCompleted: Qt.callLater(function () { keepGoing.forceActiveFocus(); })
  // Not the Esc that opened this, still held down.
  Keys.onEscapePressed: function (event) { if (!event.isAutoRepeat) view.host.dismiss(); }

  before: TextButton { keyed: true; tones: view.tones; text: I18n.t("onboarding.quit"); key: "Esc"; onClicked: view.host.dismiss() }
  after: TextButton { id: keepGoing; keyed: true; tones: view.tones; text: I18n.t("onboarding.keepGoing"); key: "\u21b5"; filled: true; onClicked: view.host.resume() }
}
