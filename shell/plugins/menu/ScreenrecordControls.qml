import QtQuick
import Quickshell.Services.Pipewire
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "ScreenrecordControls.js" as Model

// The Screenrecord menu as one row: record or stop on the left, and on the
// right a switch for each thing a recording can take in. The text between them
// says what the highlighted button does.
BorderSurface {
  id: root

  property bool recording: false
  property bool webcamAvailable: true
  // The highlighted button: 0 is record, then the switches. -1 is none.
  property int cursor: 0
  property color foreground: Commons.Color.menu.text
  property color selectedText: Commons.Color.menu.selectedText
  property string fontFamily: Style.font.menuFamily

  signal run(string command)

  // Kept while the shell runs, so the next recording starts from the last one.
  property var wanted: ({ webcam: false, speaker: false, screen: true, microphone: false })
  readonly property var source: Pipewire.defaultAudioSource
  readonly property var available: ({
    webcam: webcamAvailable,
    speaker: !!Pipewire.defaultAudioSink,
    screen: true,
    microphone: !!source
  })
  readonly property var on: Model.effective(wanted, available)
  readonly property string command: Model.recordCommand(on)
  readonly property bool microphoneMuted: !!(source && source.audio && source.audio.muted)

  readonly property var switches: [
    {
      key: "screen", onIcon: "󰍹", offIcon: "󰶐",
      name: I18n.t("menu.record.screen"),
      onHint: I18n.t("menu.record.screenOn"),
      offHint: I18n.t("menu.record.screenOff"),
      missingHint: ""
    },
    {
      key: "speaker", onIcon: "󰓃", offIcon: "󰓄",
      name: I18n.t("menu.record.speaker"),
      onHint: I18n.t("menu.record.speakerOn"),
      offHint: I18n.t("menu.record.speakerOff"),
      missingHint: I18n.t("menu.record.speakerMissing")
    },
    {
      key: "microphone", onIcon: "󰍬", offIcon: "󰍭",
      name: I18n.t("menu.record.microphone"),
      onHint: I18n.t("menu.record.microphoneOn"),
      offHint: I18n.t("menu.record.microphoneOff"),
      missingHint: I18n.t("menu.record.microphoneMissing")
    },
    {
      key: "webcam", onIcon: "󰖠", offIcon: "󱜷",
      name: I18n.t("menu.record.webcam"),
      onHint: I18n.t("menu.record.webcamOn"),
      offHint: I18n.t("menu.record.webcamOff"),
      missingHint: I18n.t("menu.record.webcamMissing")
    }
  ]

  readonly property string summary: {
    if (recording) return I18n.t("menu.record.recording")
    var names = []
    for (var i = 0; i < switches.length; i++)
      if (on[switches[i].key]) names.push(switches[i].name)
    return names.length > 0 ? names.join(" + ") : I18n.t("menu.record.nothing")
  }

  readonly property string hint: {
    if (recording) return I18n.t("menu.record.stopHint")
    if (cursor <= 0) {
      if (!command) return I18n.t("menu.record.nothingHint")
      if (on.microphone && microphoneMuted) return I18n.t("menu.record.microphoneMuted")
      return on.screen ? I18n.t("menu.record.startScreenHint") : I18n.t("menu.record.startHint")
    }
    var highlighted = switches[cursor - 1]
    var key = highlighted.key
    if (!available[key]) return highlighted.missingHint
    if (key === "microphone" && on.microphone && microphoneMuted) return I18n.t("menu.record.microphoneMuted")
    return on[key] ? highlighted.onHint : highlighted.offHint
  }

  function toggle(key) {
    if (recording || !available[key]) return
    var next = Object.assign({}, wanted)
    next[key] = !on[key]
    wanted = next
  }

  function activate() {
    if (cursor > 0) toggle(switches[cursor - 1].key)
    else if (recording) run("omarchy-capture-screenrecording --stop-recording")
    else if (command) run(command)
  }

  // False when there is no button that way, so the menu can go back instead.
  function move(delta) {
    var next = cursor + delta
    if (next < 0) return false
    cursor = Math.min(next, recording ? 0 : switches.length)
    return true
  }

  onRecordingChanged: if (recording) cursor = 0

  color: "transparent"
  implicitHeight: Style.space(64)

  onVisibleChanged: if (visible) pointerGate.reset()

  PointerMoveGate { id: pointerGate; referenceItem: root }

  // A node's volume and mute are only known while it is tracked.
  PwObjectTracker { objects: root.visible && root.source ? [root.source] : [] }

  component ControlButton: BorderSurface {
    id: button

    property int position: 0
    property string icon: ""
    property bool lit: false
    property bool dimmed: false
    readonly property bool hot: root.cursor === position

    width: Style.space(44)
    height: width
    radius: Style.cornerRadius
    color: lit ? Commons.Color.menu.selectedBackground : "transparent"
    borderSpec: hot ? Border.controlSpec("hover-cursor", root.foreground, root.foreground) : Border.none()

    OpticalGlyph {
      anchors.fill: parent
      text: button.icon
      color: button.lit ? root.selectedText : root.foreground
      opacity: button.dimmed ? 0.2 : (button.lit ? 1 : 0.45)
      fontFamily: root.fontFamily
      fontSize: Style.font.iconLarge
    }

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: button.dimmed ? Qt.ArrowCursor : Qt.PointingHandCursor
      // A pointer the menu opened under has not chosen anything yet.
      onEntered: if (pointerGate.moved(button, { x: mouseX, y: mouseY })) root.cursor = button.position
      onPositionChanged: function(mouse) {
        if (pointerGate.moved(button, mouse)) root.cursor = button.position
      }
      onClicked: {
        root.cursor = button.position
        root.activate()
      }
    }
  }

  ControlButton {
    id: recordButton
    anchors.left: parent.left
    anchors.leftMargin: Style.space(8)
    anchors.verticalCenter: parent.verticalCenter
    position: 0
    icon: root.recording ? "󰓛" : "󰐊"
    lit: root.recording || root.command !== ""
    dimmed: !lit
  }

  Column {
    anchors.left: recordButton.right
    anchors.leftMargin: Style.space(12)
    anchors.right: switchRow.visible ? switchRow.left : parent.right
    anchors.rightMargin: Style.space(10)
    anchors.verticalCenter: parent.verticalCenter
    spacing: Style.space(3)

    Text {
      textFormat: Text.PlainText
      width: parent.width
      text: root.summary
      color: root.foreground
      font.family: root.fontFamily
      font.pixelSize: Style.font.body
      font.weight: Font.Medium
      elide: Text.ElideRight
    }

    Text {
      textFormat: Text.PlainText
      width: parent.width
      text: root.hint
      color: root.foreground
      opacity: 0.6
      font.family: root.fontFamily
      font.pixelSize: Style.font.bodySmall
      elide: Text.ElideRight
    }
  }

  Row {
    id: switchRow
    visible: !root.recording
    anchors.right: parent.right
    anchors.rightMargin: Style.space(8)
    anchors.verticalCenter: parent.verticalCenter
    spacing: Style.space(6)

    Repeater {
      model: root.switches

      ControlButton {
        required property var modelData
        required property int index
        position: index + 1
        icon: root.on[modelData.key] ? modelData.onIcon : modelData.offIcon
        lit: root.on[modelData.key]
        dimmed: !root.available[modelData.key]
      }
    }
  }
}
