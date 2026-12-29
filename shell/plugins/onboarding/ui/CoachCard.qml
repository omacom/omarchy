import QtQuick
import Quickshell.Hyprland
import qs.Commons

// The corner card for the tutorial's steps. It never takes the keyboard (the
// drills need Super shortcuts to reach Hyprland), except on the clipboard
// step until its line is copied.
Lesson {
  id: card

  // The step's sub-tasks as listed (Ui.stepSubtasks).
  property var subtasks: []
  property var ticked: ({})
  property int hint: 0

  readonly property bool isWorkspaces: step && step.id === "workspaces"
  readonly property bool isClipboard: step && step.id === "clipboard"

  // The widest key caps, with room for a label beside them.
  property real capsNeed: 0
  need: Math.max(capsNeed + Style.space(214), isClipboard ? Math.ceil(sample.implicitWidth) + Style.space(24) : 0)
  function measure() {
    var m = 0;
    for (var i = 0; i < subtaskRows.count; i++) {
      var it = subtaskRows.itemAt(i);
      if (it) m = Math.max(m, it.capsWidth);
    }
    capsNeed = m;
  }

  Column {
    width: parent.width
    spacing: Style.space(8)
    Repeater {
      id: subtaskRows
      model: card.subtasks
      onCountChanged: card.measure()
      onItemAdded: card.measure()
      delegate: Subtask {
        required property var modelData
        width: parent.width
        tones: card.tones
        label: modelData.label
        keys: modelData.keys || ""
        done: !!card.ticked[modelData.id]
        big: card.hint > 0
        onCapsWidthChanged: card.measure()
      }
    }
  }

  // Mirrors the bar's workspace indicator, so the jump is easy to follow.
  Row {
    visible: card.isWorkspaces
    spacing: Style.space(6)
    Repeater {
      model: [1, 2, 3, 4]
      delegate: Rectangle {
        required property int modelData
        readonly property bool here: Hyprland.focusedWorkspace !== null && Hyprland.focusedWorkspace.id === modelData
        width: Style.space(26)
        height: width
        color: here ? card.tones.accent : "transparent"
        border.width: 1
        border.color: here ? card.tones.accent : card.tones.line
        Words {
          anchors.centerIn: parent
          tones: card.tones
          level: "key"
          text: modelData
          color: parent.here ? card.tones.accentInk : card.tones.soft
        }
      }
    }
  }

  // The clipboard step's line to copy: selected and holding the keyboard
  // (the card takes it until the copy), so Super + C copies it as is.
  Rectangle {
    visible: card.isClipboard
    width: parent.width
    height: Style.space(34)
    color: "transparent"
    border.width: 1
    border.color: sample.activeFocus ? card.tones.accent : card.tones.line

    TextInput {
      id: sample
      anchors { fill: parent; leftMargin: Style.space(10); rightMargin: Style.space(10) }
      verticalAlignment: TextInput.AlignVCenter
      clip: true
      readOnly: true
      persistentSelection: true
      selectByMouse: true
      text: card.host.clipboardSample
      color: card.tones.foreground
      selectionColor: Style.selectionFill
      selectedTextColor: card.tones.foreground
      font.family: Style.font.family
      font.pixelSize: Style.font.subtitle
      Keys.onEscapePressed: card.host.askPause()
      // Selected and focused while there's a copy to make.
      readonly property bool waiting: card.isClipboard && !card.ticked.copy
      onWaitingChanged: if (waiting) grab()
      Component.onCompleted: if (waiting) grab()
      function grab() {
        selectAll();
        forceActiveFocus();
      }
    }
  }

  // The action steps' own controls.
  Loader {
    width: parent.width
    active: card.step !== null && card.step.id === "display"
    visible: active
    sourceComponent: DisplayPanel { host: card.host; tones: card.tones }
  }
}
