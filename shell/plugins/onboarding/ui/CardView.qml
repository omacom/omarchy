import QtQuick
import qs.Commons
import "../lib/Ui.js" as Ui

// The last screen: the card made for the user (ui/CardStage.qml), with a panel
// like the lessons' under it for a new pattern, saving and Done. Saving swaps
// those for the shapes a picture can have, Copy and Save; Esc comes out of it.
FocusScope {
  id: view

  property var host
  property var step: null
  // The window is on the screen.
  property bool shown: false

  readonly property bool saving: stage.saving
  readonly property bool ready: shown && host.card !== null
  property bool leaving: false
  // What Omi is saying (Engine.OMI_KEYS).
  property string moment: "ask"

  onReadyChanged: if (ready) stage.deal()
  Component.onCompleted: {
    if (ready) stage.deal();
    Qt.callLater(takeFocus);
  }
  function takeFocus() { (saving ? keep : done).forceActiveFocus(); }
  onSavingChanged: {
    // What Omi said last time has been heard.
    if (saving) moment = "ask";
    takeFocus();
  }

  function shuffle() {
    if (leaving) return;
    stage.stopEditing();
    stage.shuffle();
    host.omiReact("excited");
  }
  function leave() {
    if (leaving) return;
    stage.stopEditing();
    leaving = true;
    stage.depart();
    going.start();
  }
  // Esc and ✕.
  function stepOut() { if (saving) stage.close(); else leave(); }
  SequentialAnimation {
    id: going
    NumberAnimation { target: panel; property: "opacity"; to: 0; duration: Style.duration(260) }
    PauseAnimation { duration: Style.duration(180) }
    // Later: this unloads the view, the animation with it.
    ScriptAction { script: Qt.callLater(view.host.next) }
  }

  Keys.onPressed: function (event) {
    if (event.modifiers & (Qt.ControlModifier | Qt.AltModifier | Qt.MetaModifier)) return;
    if (event.isAutoRepeat || view.leaving) return;
    event.accepted = true;
    if (event.key === Qt.Key_Escape) return view.stepOut();
    if (!view.saving) {
      if (event.key === Qt.Key_R) view.shuffle();
      else if (event.key === Qt.Key_S) stage.open();
      else if (event.key === Qt.Key_E) stage.edit();
      else event.accepted = false;
      return;
    }
    const n = Ui.SHOTS.length;
    if (event.key === Qt.Key_Left) stage.shape = (stage.shape + n - 1) % n;
    else if (event.key === Qt.Key_Right) stage.shape = (stage.shape + 1) % n;
    else if (event.key === Qt.Key_C) stage.file("copy");
    else if (event.key === Qt.Key_S) stage.file("save");
    else event.accepted = false;
  }

  Connections {
    target: view.host
    function onShotKept(how, ok) {
      view.moment = !ok ? "failed" : how === "save" ? "saved" : "copied";
      view.host.omiReact(ok ? "love" : "confused");
    }
  }

  CardStage {
    id: stage
    anchors.fill: parent
    host: view.host
    tones: panel.tones
    // Clear of a bar along the top.
    ceiling: (view.host.barPosition === "top" ? Style.bar.sizeHorizontal : 0) + Style.space(16)
    below: gap + panel.implicitHeight
    readonly property real gap: Style.space(20)
    live: !view.leaving
    onEdited: view.takeFocus()
  }

  Panel {
    id: panel
    // Under the card, and under the picture around it while saving.
    x: Math.round((parent.width - width) / 2)
    y: Math.round(stage.bottomEdge + stage.gap)
    width: implicitWidth
    height: implicitHeight
    host: view.host
    title: view.step ? view.step.title : ""
    says: Ui.omiLine(view.step, view.moment)
    note: view.saving ? Ui.shotWords(Ui.SHOTS[stage.shape].id, host.tr).note : I18n.t("onboarding.cardNote")
    crossKey: "Esc"
    onClosed: view.stepOut()

    before: [
      TextButton { visible: !view.saving; keyed: true; tones: panel.tones; text: I18n.t("onboarding.cardNewPattern"); key: "R"; onClicked: view.shuffle() },
      Repeater {
        model: Ui.SHOTS
        delegate: PlainButton {
          id: option
          required property var modelData
          required property int index
          readonly property bool on: stage.shape === index
          visible: view.saving
          tones: panel.tones
          label: Ui.shotWords(modelData.id, view.host.tr).label
          tipped: true
          tipLabel: ""
          key: "← →"
          restColor: on ? tones.accentInk : tones.soft
          onClicked: stage.shape = index
          Rectangle {
            anchors.fill: parent
            color: panel.tones.accent
            opacity: option.on ? 1 : 0
            Behavior on opacity { NumberAnimation { duration: Style.duration(160) } }
          }
          Rectangle {
            anchors.centerIn: parent
            width: Style.space([16, 18, 13][option.index])
            height: Style.space([10, 10, 13][option.index])
            color: "transparent"
            border.width: 1
            border.color: option.on ? panel.tones.accentInk : option.ink
            // The card in it; the first is all card.
            Rectangle {
              anchors.centerIn: parent
              width: option.index === 0 ? parent.width : Style.space(6)
              height: option.index === 0 ? parent.height : Style.space(4)
              color: parent.border.color
            }
          }
        }
      }
    ]
    after: [
      TextButton { visible: !view.saving; keyed: true; tones: panel.tones; text: I18n.t("onboarding.cardSave"); key: "S"; onClicked: stage.open() },
      TextButton { id: done; visible: !view.saving; keyed: true; tones: panel.tones; text: I18n.t("onboarding.cardDone"); key: "\u21b5"; filled: true; onClicked: view.leave() },
      TextButton { visible: view.saving; keyed: true; tones: panel.tones; text: I18n.t("onboarding.cardCopy"); key: "C"; onClicked: stage.file("copy") },
      TextButton { id: keep; visible: view.saving; keyed: true; tones: panel.tones; text: stage.filing === "save" ? I18n.t("onboarding.cardSaving") : I18n.t("onboarding.cardSave"); key: "\u21b5"; filled: true; onClicked: stage.file("save") }
    ]
  }
}
