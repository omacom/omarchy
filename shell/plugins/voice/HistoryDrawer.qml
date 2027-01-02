import QtQuick
import QtQuick.Controls
import Quickshell
import qs.Commons as Commons
import qs.Ui
import "VoiceModel.js" as VoiceModel

BorderSurface {
  id: drawer

  required property var hud
  property bool confirmingClear: false

  function scrollToEdge() {
    if (hud.historyTab === "conversation") {
      historyFlick.contentY = Math.max(0, historyFlick.contentHeight - historyFlick.height)
    } else {
      historyFlick.contentY = 0
    }
  }

  onVisibleChanged: {
    confirmingClear = false
    if (visible) Qt.callLater(scrollToEdge)
  }

  visible: hud.historyOpen && hud.confirmation === ""
  z: 4
  width: Math.min(Commons.Style.space(420), parent.width - Commons.Style.space(32))
  height: Math.min(Commons.Style.space(440), parent.height - hud.barAt("top") - hud.barAt("bottom") - Commons.Style.space(180))
  anchors { right: parent.right; rightMargin: hud.barAt("right") + Commons.Style.gapsOut }
  y: Math.max(hud.barAt("top") + Commons.Style.gapsOut, parent.height - hud.barAt("bottom") - height - Commons.Style.space(128))
  radius: Commons.Style.cornerRadius
  color: Commons.Color.popups.background
  fillGradient: Commons.Color.popups.backgroundGradient
  texture: Commons.Border.texture("popups")
  shadowSection: "popups"
  borderSpec: Commons.Border.surfaceSpec("popups", "border", Commons.Color.popups.border, Commons.Style.normalBorderWidth)
  padding: Commons.Style.spacing.md
  LayoutMirroring.enabled: Commons.I18n.rightToLeft
  LayoutMirroring.childrenInherit: true

  Column {
    x: drawer.contentLeftInset
    y: drawer.contentTopInset
    width: drawer.width - drawer.contentLeftInset - drawer.contentRightInset
    height: drawer.height - drawer.contentTopInset - drawer.contentBottomInset
    spacing: Commons.Style.space(8)

    // Header: tabs + close button
    Item {
      id: historyHeader
      width: parent.width
      height: Commons.Style.space(30)

      Row {
        anchors { left: parent.left; verticalCenter: parent.verticalCenter }
        spacing: Commons.Style.space(6)

        CornerRectangle {
          width: convTabText.implicitWidth + Commons.Style.space(16)
          height: Commons.Style.space(26)
          radius: Commons.Style.cornerRadius
          color: hud.historyTab === "conversation"
            ? Commons.Util.alpha(Commons.Color.accent, hud.darkMist ? 0.22 : 0.16)
            : (convTabMouse.containsMouse ? Commons.Style.hoverFill : "transparent")

          Text {
            id: convTabText
            anchors.centerIn: parent
            textFormat: Text.PlainText
            text: hud.historyEntries.length > 0
              ? Commons.I18n.t("voice.tabCount")
                  .arg(Commons.I18n.t("voice.conversationTab"))
                  .arg(Commons.I18n.formatNumber(hud.historyEntries.length))
              : Commons.I18n.t("voice.conversationTab")
            color: hud.historyTab === "conversation" ? Commons.Color.accent : Commons.Color.popups.text
            font.family: Commons.Style.font.family
            font.pixelSize: Commons.Style.font.body
            font.weight: hud.historyTab === "conversation" ? Font.DemiBold : Font.Normal
          }

          MouseArea {
            id: convTabMouse
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: {
              drawer.confirmingClear = false
              hud.historyTab = "conversation"
              Qt.callLater(drawer.scrollToEdge)
            }
          }
        }

        CornerRectangle {
          width: notifTabText.implicitWidth + Commons.Style.space(16)
          height: Commons.Style.space(26)
          radius: Commons.Style.cornerRadius
          color: hud.historyTab === "notifications"
            ? Commons.Util.alpha(Commons.Color.accent, hud.darkMist ? 0.22 : 0.16)
            : (notifTabMouse.containsMouse ? Commons.Style.hoverFill : "transparent")

          Text {
            id: notifTabText
            anchors.centerIn: parent
            textFormat: Text.PlainText
            text: hud.omiNotifications.length > 0
              ? Commons.I18n.t("voice.tabCount")
                  .arg(Commons.I18n.t("voice.notificationsTab"))
                  .arg(Commons.I18n.formatNumber(hud.omiNotifications.length))
              : Commons.I18n.t("voice.notificationsTab")
            color: hud.historyTab === "notifications" ? Commons.Color.accent : Commons.Color.popups.text
            font.family: Commons.Style.font.family
            font.pixelSize: Commons.Style.font.body
            font.weight: hud.historyTab === "notifications" ? Font.DemiBold : Font.Normal
          }

          MouseArea {
            id: notifTabMouse
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: {
              drawer.confirmingClear = false
              hud.historyTab = "notifications"
              Qt.callLater(drawer.scrollToEdge)
            }
          }
        }
      }

      CornerRectangle {
        anchors { right: parent.right; verticalCenter: parent.verticalCenter }
        width: Commons.Style.space(26)
        height: Commons.Style.space(26)
        radius: Commons.Style.cornerRadius
        color: closeHistoryMouse.containsMouse ? Commons.Style.hoverFill : "transparent"

        Text {
          anchors.centerIn: parent
          textFormat: Text.PlainText
          text: "\u00D7"
          color: Commons.Color.popups.text
          font.family: Commons.Style.font.family
          font.pixelSize: Commons.Style.font.heading
        }

        MouseArea {
          id: closeHistoryMouse
          anchors.fill: parent
          hoverEnabled: true
          cursorShape: Qt.PointingHandCursor
          onClicked: hud.closePopups()
        }
      }
    }

    // Scrollable list body
    Flickable {
      id: historyFlick
      width: parent.width
      height: Math.max(Commons.Style.space(80), parent.height - historyHeader.height - historyFooter.height - Commons.Style.space(16))
      contentWidth: width
      contentHeight: hud.historyTab === "conversation" ? convColumn.implicitHeight : notifColumn.implicitHeight
      boundsBehavior: Flickable.StopAtBounds
      clip: true
      onContentHeightChanged: if (drawer.visible) drawer.scrollToEdge()

      ScrollBar.vertical: ScrollBar {
        id: historyScroll
        policy: ScrollBar.AsNeeded
      }

      Column {
        id: convColumn
        visible: hud.historyTab === "conversation"
        width: historyFlick.width - historyScroll.width - Commons.Style.space(4)
        spacing: Commons.Style.space(8)

        Text {
          visible: hud.historyEntries.length === 0
          width: parent.width
          topPadding: Commons.Style.space(24)
          horizontalAlignment: Text.AlignHCenter
          textFormat: Text.PlainText
          text: Commons.I18n.t("voice.emptyHistory")
          color: Commons.Util.alpha(Commons.Color.popups.text, 0.6)
          font.family: Commons.Style.font.family
          font.pixelSize: Commons.Style.font.body
        }

        Repeater {
          model: hud.historyEntries
          delegate: CornerRectangle {
            required property var modelData
            width: convColumn.width
            height: msgCol.implicitHeight + Commons.Style.space(14)
            radius: Commons.Style.cornerRadius
            color: modelData.role === "assistant"
              ? Commons.Util.alpha(Commons.Color.accent, hud.darkMist ? 0.12 : 0.08)
              : Commons.Util.alpha(Commons.Color.popups.text, 0.06)

            Column {
              id: msgCol
              anchors { left: parent.left; right: parent.right; verticalCenter: parent.verticalCenter; margins: Commons.Style.space(8) }
              spacing: Commons.Style.space(3)

              Row {
                width: parent.width
                spacing: Commons.Style.space(6)
                Text {
                  textFormat: Text.PlainText
                  text: modelData.role === "user" ? Commons.I18n.t("voice.youSpeaker") : Commons.I18n.t("voice.omiSpeaker")
                  color: modelData.role === "assistant" ? Commons.Color.accent : Commons.Util.alpha(Commons.Color.popups.text, 0.72)
                  font.family: Commons.Style.font.family
                  font.pixelSize: Commons.Style.font.caption
                  font.weight: Font.DemiBold
                }
                Text {
                  visible: modelData.at > 0
                  textFormat: Text.PlainText
                  text: VoiceModel.formatTime(modelData.at, Commons.I18n.formatNumber)
                  color: Commons.Util.alpha(Commons.Color.popups.text, 0.52)
                  font.family: Commons.Style.font.family
                  font.pixelSize: Commons.Style.font.caption
                }
              }

              Text {
                width: parent.width
                textFormat: Text.PlainText
                text: modelData.content
                wrapMode: Text.Wrap
                color: Commons.Color.popups.text
                font.family: Commons.Style.font.proseFamily
                font.pixelSize: Commons.Style.font.body
              }
            }
          }
        }
      }

      Column {
        id: notifColumn
        visible: hud.historyTab === "notifications"
        width: historyFlick.width - historyScroll.width - Commons.Style.space(4)
        spacing: Commons.Style.space(8)

        Text {
          visible: hud.omiNotifications.length === 0
          width: parent.width
          topPadding: Commons.Style.space(24)
          horizontalAlignment: Text.AlignHCenter
          textFormat: Text.PlainText
          text: Commons.I18n.t("voice.emptyNotifications")
          color: Commons.Util.alpha(Commons.Color.popups.text, 0.6)
          font.family: Commons.Style.font.family
          font.pixelSize: Commons.Style.font.body
        }

        Repeater {
          model: hud.omiNotifications
          delegate: CornerRectangle {
            required property var modelData
            width: notifColumn.width
            height: notifCol.implicitHeight + Commons.Style.space(14)
            radius: Commons.Style.cornerRadius
            color: Commons.Util.alpha(Commons.Color.popups.text, 0.06)

            Column {
              id: notifCol
              anchors { left: parent.left; right: parent.right; verticalCenter: parent.verticalCenter; margins: Commons.Style.space(8) }
              spacing: Commons.Style.space(3)

              Row {
                width: parent.width
                spacing: Commons.Style.space(6)
                Text {
                  textFormat: Text.PlainText
                  text: modelData.summary
                  color: Commons.Color.accent
                  font.family: Commons.Style.font.family
                  font.pixelSize: Commons.Style.font.caption
                  font.weight: Font.DemiBold
                }
                Text {
                  visible: modelData.ts > 0
                  textFormat: Text.PlainText
                  text: VoiceModel.formatTime(modelData.ts, Commons.I18n.formatNumber)
                  color: Commons.Util.alpha(Commons.Color.popups.text, 0.52)
                  font.family: Commons.Style.font.family
                  font.pixelSize: Commons.Style.font.caption
                }
              }

              Text {
                visible: modelData.body !== ""
                width: parent.width
                textFormat: Text.PlainText
                text: modelData.body
                wrapMode: Text.Wrap
                color: Commons.Color.popups.text
                font.family: Commons.Style.font.proseFamily
                font.pixelSize: Commons.Style.font.body
              }
            }
          }
        }
      }
    }

    // Footer actions (bounded so translated labels never overflow)
    Item {
      id: historyFooter
      width: parent.width
      height: Commons.Style.space(28)

      CornerRectangle {
        id: clearBtn
        visible: hud.historyTab === "conversation" && hud.historyEntries.length > 0
        anchors { left: parent.left; verticalCenter: parent.verticalCenter }
        width: Math.min(parent.width * 0.44, clearLbl.implicitWidth + Commons.Style.space(20))
        height: Commons.Style.space(28)
        radius: Commons.Style.cornerRadius
        color: drawer.confirmingClear
          ? Commons.Util.alpha(Commons.Color.urgent, 0.24)
          : (clearMouse.containsMouse ? Commons.Style.hoverFill : Commons.Util.alpha(Commons.Color.popups.text, 0.08))

        Text {
          id: clearLbl
          anchors { left: parent.left; right: parent.right; verticalCenter: parent.verticalCenter; margins: Commons.Style.space(8) }
          horizontalAlignment: Text.AlignHCenter
          elide: Text.ElideRight
          textFormat: Text.PlainText
          text: drawer.confirmingClear ? Commons.I18n.t("voice.confirmClear") : Commons.I18n.t("voice.clearHistory")
          color: drawer.confirmingClear ? Commons.Color.urgent : Commons.Color.popups.text
          font.family: Commons.Style.font.family
          font.pixelSize: Commons.Style.font.body
        }

        MouseArea {
          id: clearMouse
          anchors.fill: parent
          hoverEnabled: true
          cursorShape: Qt.PointingHandCursor
          onClicked: {
            if (drawer.confirmingClear) {
              drawer.confirmingClear = false
              hud.historyEntries = []
              Quickshell.execDetached(["omarchy-voice", "history", "clear"])
            } else {
              drawer.confirmingClear = true
            }
          }
        }
      }

      CornerRectangle {
        anchors {
          left: clearBtn.visible ? clearBtn.right : parent.left
          leftMargin: clearBtn.visible ? Commons.Style.space(8) : 0
          verticalCenter: parent.verticalCenter
        }
        width: Math.min(clearBtn.visible ? parent.width - clearBtn.width - Commons.Style.space(8) : parent.width, openLbl.implicitWidth + Commons.Style.space(20))
        height: Commons.Style.space(28)
        radius: Commons.Style.cornerRadius
        color: openMouse.containsMouse ? Commons.Style.hoverFill : Commons.Util.alpha(Commons.Color.popups.text, 0.08)

        Text {
          id: openLbl
          anchors { left: parent.left; right: parent.right; verticalCenter: parent.verticalCenter; margins: Commons.Style.space(8) }
          horizontalAlignment: Text.AlignHCenter
          elide: Text.ElideRight
          textFormat: Text.PlainText
          text: Commons.I18n.t("voice.openTerminal")
          color: Commons.Color.popups.text
          font.family: Commons.Style.font.family
          font.pixelSize: Commons.Style.font.body
        }

        MouseArea {
          id: openMouse
          anchors.fill: parent
          hoverEnabled: true
          cursorShape: Qt.PointingHandCursor
          onClicked: {
            hud.closePopups()
            Quickshell.execDetached(["omarchy-voice", "open"])
          }
        }
      }
    }
  }
}
