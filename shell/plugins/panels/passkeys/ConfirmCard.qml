import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "PasskeysModel.js" as Model

// Focus-free physical-key confirmation card driven purely by status.sock events.
// Never grabs keyboard focus so active browser/terminal windows keep input,
// and cannot approve anything (physical /dev/input confirmation happens in the
// isolated presence daemon).
Item {
  id: root

  property var prompt: null
  property double promptStarted: 0
  property string outcome: ""
  property var outcomePrompt: null
  property var confirmKeys: ["Left Ctrl", "Right Ctrl"]
  property bool daCooldown: false
  property bool tpmInLockout: false
  property int tpmLockoutCounter: 0
  property int tpmMaxAuthFail: 0
  property int daReserve: 0

  readonly property var activePrompt: prompt !== null ? prompt : outcomePrompt
  readonly property bool shown: prompt !== null || outcome !== ""

  property real progressRatio: 1

  Timer {
    id: countdownTimer
    interval: 100
    repeat: true
    running: root.prompt !== null
    triggeredOnStart: true
    onTriggered: {
      if (!root.prompt) {
        root.progressRatio = 0
        return
      }
      var timeoutMs = Math.max(1000, Number(root.prompt.timeoutMs) || 30000)
      var elapsed = Date.now() - root.promptStarted
      root.progressRatio = Math.max(0, Math.min(1, 1 - elapsed / timeoutMs))
    }
  }

  function focusedScreen() {
    var name = Hyprland.focusedMonitor ? String(Hyprland.focusedMonitor.name || "") : ""
    var screens = Quickshell.screens
    for (var i = 0; i < screens.length; i++) {
      if (screens[i].name === name) return screens[i]
    }
    return screens.length > 0 ? screens[0] : null
  }

  function keysLabel() {
    var keys = root.activePrompt && root.activePrompt.keys && root.activePrompt.keys.length > 0
      ? root.activePrompt.keys
      : root.confirmKeys
    var safe = []
    for (var i = 0; i < keys.length; i++) safe.push(Model.cleanText(keys[i], 32))
    return safe.join(" + ") || "Left Ctrl + Right Ctrl"
  }

  function outcomeText() {
    switch (root.outcome) {
    case "confirmed": return Commons.I18n.t("passkeys.outcomeConfirmed")
    case "timeout": return Commons.I18n.t("passkeys.outcomeTimeout")
    case "denied":
    case "cancelled": return Commons.I18n.t("passkeys.outcomeDenied")
    case "no-keyboard": return Commons.I18n.t("passkeys.outcomeNoKeyboard")
    }
    return Commons.I18n.t("passkeys.outcomeError")
  }

  PanelWindow {
    id: cardWindow

    Binding { target: cardWindow.contentItem; property: "LayoutMirroring.enabled"; value: Commons.I18n.rightToLeft }
    Binding { target: cardWindow.contentItem; property: "LayoutMirroring.childrenInherit"; value: true }

    visible: root.shown
    screen: root.focusedScreen()
    anchors { top: true }
    // qmllint disable unresolved-type
    margins { top: Style.space(52) }
    // qmllint enable unresolved-type
    implicitWidth: card.implicitWidth
    implicitHeight: card.implicitHeight
    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.namespace: "omarchy-passkeys-prompt"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

    BorderSurface {
      id: card

      width: Style.space(420)
      implicitWidth: width
      implicitHeight: col.implicitHeight + Style.space(28)
      shadowSection: "popups"
      color: Commons.Color.popups.background
      borderSpec: Border.surfaceSpec("popups", "border", root.prompt !== null ? Commons.Color.popups.border : Commons.Color.foreground, Math.max(1, Style.space(2)), "border-alpha")
      radius: Style.cornerRadius

      opacity: root.shown ? 1 : 0
      scale: root.shown ? 1 : 0.97

      Behavior on opacity { NumberAnimation { duration: Style.duration(root.shown ? 180 : 120); easing.type: Easing.OutCubic } }
      Behavior on scale { NumberAnimation { duration: Style.duration(root.shown ? 180 : 120); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }

      Column {
        id: col
        anchors {
          left: parent.left
          right: parent.right
          top: parent.top
          margins: Style.space(14)
        }
        spacing: Style.space(8)

        Row {
          width: parent.width
          spacing: Style.space(10)

          Text {
            text: ""
            textFormat: Text.PlainText
            font.family: Style.font.family
            font.pixelSize: Style.font.icon
            color: root.prompt !== null ? Commons.Color.accent : (root.outcome === "confirmed" ? Commons.Color.accent : Commons.Color.urgent)
            anchors.verticalCenter: parent.verticalCenter
          }

          Column {
            width: parent.width - Style.space(28)
            spacing: Style.space(2)

            Text {
              width: parent.width
              text: root.activePrompt ? Model.describeOp(root.activePrompt, Commons.I18n.t) : ""
              textFormat: Text.PlainText
              color: Commons.Color.popups.text
              font.family: Style.font.family
              font.pixelSize: Style.font.body
              font.bold: true
              elide: Text.ElideRight
            }

            Text {
              width: parent.width
              visible: root.prompt !== null
              text: Commons.I18n.t("passkeys.confirmHoldKeys").arg(root.keysLabel()) + " · " + Commons.I18n.t("passkeys.confirmEsc")
              textFormat: Text.PlainText
              color: Qt.alpha(Commons.Color.popups.text, 0.72)
              font.family: Style.font.family
              font.pixelSize: Style.font.bodySmall
              wrapMode: Text.Wrap
            }

            Text {
              width: parent.width
              visible: root.prompt === null && root.outcome !== ""
              text: root.outcomeText()
              textFormat: Text.PlainText
              color: root.outcome === "confirmed" ? Commons.Color.accent : Commons.Color.urgent
              font.family: Style.font.family
              font.pixelSize: Style.font.bodySmall
              font.bold: true
              wrapMode: Text.Wrap
            }
          }
        }

        Text {
          width: parent.width
          visible: root.tpmInLockout || root.daCooldown
          text: root.tpmInLockout
            ? Commons.I18n.t("passkeys.daLockoutBanner")
            : Commons.I18n.t("passkeys.daCooldownBanner")
                .arg(root.tpmLockoutCounter)
                .arg(root.tpmMaxAuthFail)
                .arg(root.daReserve)
          textFormat: Text.PlainText
          color: Commons.Color.urgent
          font.family: Style.font.family
          font.pixelSize: Style.font.bodySmall
          wrapMode: Text.Wrap
        }

        Rectangle {
          width: parent.width
          height: Style.space(3)
          radius: height / 2
          visible: root.prompt !== null
          color: Qt.alpha(Commons.Color.foreground, 0.14)

          Rectangle {
            width: parent.width * root.progressRatio
            height: parent.height
            radius: parent.radius
            color: Commons.Color.accent
          }
        }
      }
    }
  }
}
