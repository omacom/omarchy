import QtQuick
import qs.Commons
import "../lib/Ui.js" as Ui

// The finish screen: the keys worth remembering, the manual, and the lessons
// still to do.
Panel {
  id: view

  property var step: null
  property var openSteps: []

  title: step ? step.title : ""
  says: Ui.omiLine(step, "ask")
  crossKey: "Esc"
  onClosed: host.closeFinish()

  Component.onCompleted: Qt.callLater(function () { primary.forceActiveFocus(); })
  // Esc leaves without the card, which is next.
  Keys.onEscapePressed: view.host.closeFinish()
  // M opens the step's link (the manual) and D does the steps still to
  // do, as shown on their buttons.
  Keys.onPressed: function (event) {
    if (event.modifiers & (Qt.ControlModifier | Qt.AltModifier | Qt.MetaModifier)) return;
    if (event.key === Qt.Key_M && view.step && view.step.link) { event.accepted = true; view.host.openLink(); }
    else if (event.key === Qt.Key_D && view.openSteps.length > 0) { event.accepted = true; view.host.redoOpen(); }
  }

  // Keys worth remembering (the finish screen's `remember`).
  Column {
    width: parent.width
    spacing: Style.space(8)
    Repeater {
      model: view.step && view.step.remember ? view.step.remember : []
      delegate: Subtask {
        required property var modelData
        width: parent.width
        tones: view.tones
        ticks: false
        label: modelData.label
        keys: modelData.keys
      }
    }
  }

  // The steps still to do (skipped, deferred or failed): their button goes
  // through only them, then comes back here.
  Column {
    visible: view.openSteps.length > 0
    width: parent.width
    topPadding: Style.space(8)
    spacing: Style.space(4)
    Words {
      tones: view.tones
      level: "note"
      text: I18n.t("onboarding.stillToDo")
    }
    Repeater {
      model: view.openSteps
      delegate: Subtask {
        required property var modelData
        width: parent.width
        tones: view.tones
        label: modelData.title + (modelData.reason ? " (" + modelData.reason + ")" : "")
      }
    }
  }

  before: [
    TextButton {
      visible: !!(view.step && view.step.link)
      keyed: true
      tones: view.tones
      text: view.step && view.step.link ? view.step.link.label : ""
      key: "M"
      onClicked: view.host.openLink()
    },
    TextButton {
      visible: view.openSteps.length > 0
      keyed: true
      tones: view.tones
      text: view.openSteps.length === 1 ? I18n.t("onboarding.doItNow") : I18n.t("onboarding.doThemNow")
      key: "D"
      onClicked: view.host.redoOpen()
    }
  ]
  after: TextButton { id: primary; keyed: true; tones: view.tones; text: I18n.t("onboarding.next"); key: "\u21b5"; filled: true; onClicked: view.host.next() }
}
