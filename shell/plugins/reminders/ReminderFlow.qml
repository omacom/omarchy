import Quickshell
import Quickshell.Wayland
import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "ReminderFlowModel.js" as ReminderFlowModel

Item {
  id: root

  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  property var shell: null
  property var manifest: null

  property bool opened: false
  property var entry: ReminderFlowModel.emptyEntry()
  property string fontFamily: Style.font.menuFamily

  property color background: Commons.Color.menu.background
  property color foreground: Commons.Color.menu.text
  property color border: Commons.Color.menu.border
  property var borderSpec: Border.surfaceSpec("menu", "border", border, Math.max(1, Style.space(2)))
  property color scrim: Commons.Color.menu.scrim
  readonly property int cornerRadius: Style.cornerRadius
  property int contentMargin: Style.spacing.panelPadding
  property int headerHeight: Math.max(Style.space(34), Style.font.title + Style.spacing.controlPaddingY * 2)
  property int cardWidth: Math.min(Style.space(300), panel.width - Style.gapsOut * 2)
  property int cardHeight: Math.min(contentMargin * 2 + headerHeight, panel.height - Style.gapsOut * 2)
  readonly property bool hasInput: root.entry.minutes !== "" || root.entry.message !== ""
  readonly property real placeholderOpacity: 0.58

  function open(payloadJson) {
    var payload = ({})
    try { payload = JSON.parse(payloadJson || "{}") } catch (e) { payload = ({}) }
    if (payload.fontFamily) root.fontFamily = payload.fontFamily

    root.opened = true
    root.entry = ReminderFlowModel.emptyEntry()

    Qt.callLater(function() { keyCatcher.forceActiveFocus() })
  }

  function close() {
    root.opened = false
  }

  function dismiss() {
    root.opened = false
    if (root.shell && typeof root.shell.hide === "function")
      root.shell.hide((root.manifest && root.manifest.id) || "omarchy.reminders")
  }

  function toggle() {
    if (root.opened) root.dismiss()
    else root.open("{}")
  }

  function setField(field) {
    root.entry = { field: field, minutes: root.entry.minutes, message: root.entry.message }
  }

  function submit() {
    if (!root.hasInput) {
      root.dismiss()
      return
    }

    var args = ReminderFlowModel.reminderArgs(root.entry.minutes, root.entry.message)
    if (args.length === 0) {
      Util.notify(I18n.t("reminders.invalidTitle"), I18n.t("reminders.invalidBody"))
      root.setField("minutes")
      return
    }

    root.dismiss()
    Quickshell.execDetached([root.omarchyPath + "/bin/omarchy-reminder"].concat(args))
  }

  OverlayWindow {
    id: panel
    shown: root.opened
    WlrLayershell.namespace: "omarchy-reminders"

    Rectangle {
      anchors.fill: parent
      color: root.scrim
    }

    MouseArea {
      anchors.fill: parent
      onClicked: root.dismiss()
    }

    BorderSurface {
      id: card
      shadowSection: "menu"
      width: root.cardWidth
      height: root.cardHeight
      radius: root.cornerRadius
      anchors.centerIn: parent
      color: root.background
      fillGradient: Commons.Color.menu.backgroundGradient
      texture: Border.texture("menu")
      borderSpec: root.borderSpec
      padding: root.contentMargin

      MouseArea { anchors.fill: parent; onClicked: {} }

      Item {
        id: keyCatcher
        anchors.fill: parent
        focus: true

        Keys.priority: Keys.BeforeItem
        Keys.onPressed: function(event) {
          if (event.key === Qt.Key_Escape) {
            if (root.hasInput) root.entry = ReminderFlowModel.emptyEntry()
            else root.dismiss()
            event.accepted = true
          } else if (event.key === Qt.Key_Tab || event.key === Qt.Key_Backtab) {
            var back = event.key === Qt.Key_Backtab || (event.modifiers & Qt.ShiftModifier)
            root.setField(back ? "minutes" : "message")
            event.accepted = true
          } else if (Util.editsFilter(event, root.entry.minutes + root.entry.message)) {
            root.entry = ReminderFlowModel.erased(root.entry, function(text) { return Util.editedFilter(event, text) })
            event.accepted = true
          } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
            root.submit()
            event.accepted = true
          } else if (event.text && event.text.length === 1 && event.text.charCodeAt(0) >= 32 && event.text.charCodeAt(0) !== 127) {
            root.entry = ReminderFlowModel.typed(root.entry, event.text)
            event.accepted = true
          }
        }
      }

      Item {
        anchors.fill: parent
        anchors.topMargin: card.contentTopInset
        anchors.rightMargin: card.contentRightInset
        anchors.bottomMargin: card.contentBottomInset
        anchors.leftMargin: card.contentLeftInset

        Row {
          id: line
          anchors.left: parent.left
          anchors.right: parent.right
          anchors.verticalCenter: parent.verticalCenter
          spacing: Style.space(8)

          readonly property int caretWidth: Math.max(1, Style.space(2))
          readonly property int caretHeight: Math.round(Style.font.heading * 1.15)
          readonly property int dividerWidth: Math.max(1, Style.space(1))
          readonly property int wordGap: Style.space(10)
          readonly property int caretInset: caretWidth + Style.space(6)
          // Right-to-left languages mirror the card; the rows flip on their
          // own, and what is placed by x flips here.
          readonly property bool mirrored: LayoutMirroring.enabled
          function placeX(container, x, width) {
            return line.mirrored ? container.width - x - width : x
          }

          // The caret sits in the gap after what has been typed, so nothing
          // moves when it passes from the minutes to the message.
          Row {
            id: minutesPart
            anchors.verticalCenter: parent.verticalCenter
            spacing: line.wordGap
            // Matches the caret's room before the message, so the divider
            // sits midway between the two parts.
            leftPadding: line.mirrored ? line.caretInset : 0
            rightPadding: line.mirrored ? 0 : line.caretInset

            Item {
              anchors.verticalCenter: parent.verticalCenter
              // Empty, it still holds the caret, since a positioner skips
              // an item with no width.
              width: root.entry.minutes ? minutesText.implicitWidth : line.caretWidth
              height: minutesText.implicitHeight

              Text {
                id: minutesText
                textFormat: Text.PlainText
                anchors.verticalCenter: parent.verticalCenter
                text: root.entry.minutes
                color: root.foreground
                font.family: root.fontFamily
                font.pixelSize: Style.font.heading
              }

              Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                x: line.placeX(parent, root.entry.minutes ? parent.width + Math.round((line.wordGap - line.caretWidth) / 2) : 0, width)
                visible: root.entry.field === "minutes"
                width: line.caretWidth
                height: line.caretHeight
                color: root.foreground
              }
            }

            Text {
              textFormat: Text.PlainText
              anchors.verticalCenter: parent.verticalCenter
              visible: root.entry.minutes === ""
              text: I18n.t("reminders.minutesPlaceholder")
              color: root.foreground
              opacity: root.placeholderOpacity
              font.family: root.fontFamily
              font.pixelSize: Style.font.heading
            }
          }

          Rectangle {
            anchors.verticalCenter: parent.verticalCenter
            width: line.dividerWidth
            height: line.caretHeight
            color: root.border
            opacity: 0.5
          }

          Item {
            anchors.verticalCenter: parent.verticalCenter
            width: line.width - minutesPart.width - line.spacing * 2 - line.dividerWidth
            height: messageText.implicitHeight

            Text {
              id: messageText
              textFormat: Text.PlainText
              x: line.placeX(parent, line.caretInset, width)
              anchors.verticalCenter: parent.verticalCenter
              width: Math.min(implicitWidth, parent.width - line.caretInset - line.wordGap)
              text: root.entry.message || I18n.t("reminders.messagePrompt")
              color: root.foreground
              opacity: root.entry.message ? 1 : root.placeholderOpacity
              font.family: root.fontFamily
              font.pixelSize: Style.font.heading
              elide: root.entry.message ? Text.ElideLeft : Text.ElideRight
            }

            Rectangle {
              anchors.verticalCenter: parent.verticalCenter
              x: line.placeX(parent, root.entry.message ? line.caretInset + Math.min(messageText.width, messageText.contentWidth) + Math.round((line.wordGap - line.caretWidth) / 2) : line.caretInset - line.caretWidth - Style.space(3), width)
              visible: root.entry.field === "message"
              width: line.caretWidth
              height: line.caretHeight
              color: root.foreground
            }
          }
        }
      }
    }
  }
}
