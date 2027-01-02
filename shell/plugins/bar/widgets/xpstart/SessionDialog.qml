import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import qs.Commons

PanelWindow {
  id: popup
  required property var owner
  required property var strings
  readonly property string page: owner.sessionPage
  readonly property string caption: page === "off" ? popup.strings.t("off") : popup.strings.t("session.logout")
  property int selected: -1
  property bool canSleep: false
  property var pending: null
  property bool confirmFocus: false
  onPendingChanged: confirmFocus = false
  function confirm() {
    if (!pending) return
    owner.bar.run(pending.command)
    owner.close()
  }
  readonly property var choices: page === "logoff" ? [
    {key:"lock", name:popup.strings.t("lock"), command:"omarchy-system-lock"},
    {key:"logoff", name:popup.strings.t("logoff"), command:"omarchy-system logout"}
  ] : [
    {key:"standby", name:popup.strings.t("standby"), command:"omarchy-system suspend"},
    {key:"off", name:popup.strings.t("turnOff"), command:"omarchy-system shutdown"},
    {key:"restart", name:popup.strings.t("restart"), command:"omarchy-system reboot"}
  ]
  screen: owner.surface?.screen ?? null
  anchors { left: true; top: true; right: true; bottom: true }
  color: "#73000014"
  exclusionMode: ExclusionMode.Ignore
  exclusiveZone: 0
  WlrLayershell.namespace: "omarchy-xp-session"
  WlrLayershell.layer: WlrLayer.Overlay
  WlrLayershell.keyboardFocus: WlrKeyboardFocus.OnDemand
  Process {
    running: popup.page === "off"
    command: ["bash","-c","! omarchy-toggle-enabled suspend-off && ! omarchy-sleep-disabled"]
    onExited: code => popup.canSleep = code === 0
  }
  function cancel() {
    if (pending) pending = null
    else owner.close()
  }
  function choose(i) {
    const c = choices[i]
    if (c && (c.key !== "standby" || canSleep)) pending = c
  }
  MouseArea { anchors.fill: parent; acceptedButtons: Qt.AllButtons; onPressed: popup.cancel() }
  component Label: Text {
    font.family: Style.font.family
    font.pixelSize: 11
    color: "#161616"
    textFormat: Text.PlainText
  }
  component Button: Rectangle {
    id: selection
    property string label
    property bool prominent: false
    signal clicked()
    implicitWidth: Math.max(75, buttonText.implicitWidth + 18)
    implicitHeight: 23
    radius: 3
    border.color: "#003c74"
    gradient: Gradient {
      GradientStop { position: 0; color: buttonMouse.pressed ? "#c9c6bc" : "#ffffff" }
      GradientStop { position: 1; color: buttonMouse.pressed ? "#f0eee3" : "#dedbd1" }
    }
    Rectangle {
      anchors.fill: parent; anchors.margins: 1; radius: 2; color: "transparent"
      border.width: 2
      border.color: buttonMouse.containsMouse ? "#ffba55" : selection.prominent ? "#91c5f8" : "transparent"
    }
    Label { id: buttonText; anchors.centerIn: parent; text: selection.label }
    MouseArea { id: buttonMouse; anchors.fill: parent; hoverEnabled: true; onClicked: selection.clicked() }
  }
  Rectangle {
    anchors.centerIn: card; anchors.horizontalCenterOffset: 3; anchors.verticalCenterOffset: 4
    width: card.width; height: card.height; radius: 6; color: "#48000a23"
  }
  Rectangle {
    id: card
    width: 360
    height: 208
    anchors.centerIn: parent
    scale: Math.min(1, popup.width/width, popup.height/height)
    color: "#003399"
    radius: 1
    focus: true
    Component.onCompleted: forceActiveFocus()
    Keys.onPressed: event => {
      if (event.key === Qt.Key_Escape) popup.cancel()
      else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
        if (event.isAutoRepeat) return
        if (popup.pending && popup.confirmFocus) popup.confirm()
        else if (popup.pending) popup.cancel()
        else popup.choose(popup.selected)
      } else if (event.key === Qt.Key_Left || event.key === Qt.Key_Right || event.key === Qt.Key_Tab) {
        if (popup.pending) popup.confirmFocus = !popup.confirmFocus
        else {
          const count = popup.choices.length
          const backwards = event.key === Qt.Key_Left
          popup.selected = popup.selected < 0 ? (backwards ? count - 1 : 0)
            : (popup.selected + (backwards ? count - 1 : 1)) % count
        }
      } else return
      event.accepted = true
    }
    MouseArea { anchors.fill: parent }
    Label {
      x: 14; y: 13
      color: "white"; font.pixelSize: 18; font.bold: true
      text: popup.caption
    }
    Image { x: parent.width - 47; y: 8; width: 35; height: 35; source: "art/flag.svg" }
    Item {
      anchors.fill: parent; anchors.margins: 1; anchors.topMargin: 50
      Rectangle {
        width: parent.width; height: 113
        gradient: Gradient {
          GradientStop { position: 0; color: "#afd2ff" }
          GradientStop { position: .03; color: "#6796ec" }
          GradientStop { position: .99; color: "#517cda" }
          GradientStop { position: 1; color: "#9bb6ff" }
        }
        Row {
          visible: !popup.pending
          anchors.centerIn: parent; spacing: 6
          Repeater {
            model: popup.choices
            delegate: Item {
              required property int index
              required property var modelData
              width: 92; height: 79
              enabled: modelData.key !== "standby" || popup.canSleep
              opacity: enabled ? 1 : .55
              Artwork { artwork: parent.modelData.key; width: 45; y: 4; anchors.horizontalCenter: parent.horizontalCenter }
              Label {
                y: 54; anchors.horizontalCenter: parent.horizontalCenter
                text: parent.modelData.name; font.pixelSize: 12; font.bold: true; color: "white"
                font.underline: popup.selected === parent.index
              }
              MouseArea { anchors.fill: parent; hoverEnabled: true; onEntered: popup.selected = parent.index; onClicked: popup.choose(parent.index) }
            }
          }
        }
        Column {
          visible: !!popup.pending; anchors.centerIn: parent; spacing: 9
          Label { anchors.horizontalCenter: parent.horizontalCenter; color: "white"; font.pixelSize: 15; font.bold: true; text: (popup.pending?.name || "") + "?" }
          Label {
            color: "white"; font.pixelSize: 12
            text: ["lock","standby"].includes(popup.pending?.key) ? popup.strings.t("session.pause") : popup.strings.t("session.close")
          }
        }
      }
      Row {
        anchors.right: parent.right; anchors.bottom: parent.bottom; anchors.margins: 10; spacing: 7
        Button { visible: !!popup.pending; label: popup.pending?.name || ""; prominent: popup.confirmFocus; onClicked: popup.confirm() }
        Button { prominent: !popup.confirmFocus; label: popup.strings.t("cancel"); onClicked: popup.cancel() }
      }
    }
  }
}
