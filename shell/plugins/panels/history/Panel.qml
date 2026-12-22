import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "../../notifications/Store.js" as Store
import "../../notifications/Delivery.js" as Delivery
import "../../notifications/Markup.js" as Markup

Panel {
  id: root
  moduleName: "omarchy.notification-history"
  ipcTarget: moduleName
  implicitWidth: bell.implicitWidth
  implicitHeight: bell.implicitHeight

  readonly property var notifications: bar?.shell?.firstPartyServiceFor("omarchy.notifications") ?? null
  readonly property var entries: (notifications?.historyEntries ?? []).filter(Delivery.isAppNotification)
  readonly property int unread: entries.filter(Delivery.unread).length
  readonly property bool quiet: notifications?.doNotDisturb ?? false
  readonly property color ink: Commons.Color.popups.text
  property bool confirming: false

  onOpenedChanged: {
    confirming = false
    if (opened && notifications) {
      notifications.markAppHistoryRead()
      if (panel.loadedContent) panel.loadedContent.reset()
    }
  }

  // Reap the oldest row at its deadline even when no new alerts arrive.
  onEntriesChanged: {
    expiry.stop()
    if (entries.length) {
      var oldest = entries[entries.length - 1].closed_ts
      var remaining = (oldest + Store.RETENTION_HOURS * 3600) * 1000 - Date.now()
      expiry.interval = Math.min(2147483647, Math.max(1, Math.ceil(remaining)))
      expiry.start()
    }
  }
  Timer {
    id: expiry
    onTriggered: if (root.notifications) root.notifications.currentHistory()
  }

  WidgetButton {
    id: bell
    anchors.fill: parent
    bar: root.bar
    hasVisualContent: true
    labelVisible: false
    fixedWidth: vertical ? barSize : Style.bar.iconSlot + badgeSpace
    fixedHeight: vertical ? Style.bar.iconSlot + badgeSpace : barSize
    readonly property int badgeSpace: root.unread ? (vertical ? badge.height : badge.width) - Style.space(4) : 0
    tooltipText: Commons.I18n.t("notifications.history")
    onPressed: function(button) {
      if (!root.notifications) return
      if (button === Qt.RightButton) root.notifications.setDoNotDisturb(!root.quiet)
      else if (button === Qt.LeftButton) root.toggle()
    }

    OpticalGlyph {
      width: Style.bar.iconCanvas
      height: width
      anchors.centerIn: parent
      anchors.horizontalCenterOffset: bell.vertical ? 0 : -bell.badgeSpace / 2
      anchors.verticalCenterOffset: bell.vertical ? bell.badgeSpace / 2 : 0
      text: root.quiet ? "󰂛" : "󰂚"
      fontFamily: bell.fontFamily
      fontSize: Style.bar.iconFont
      paintedSize: Style.bar.iconSize
      color: root.barForeground
      scale: bell.pressScale
    }

    Rectangle {
      id: badge
      visible: root.unread > 0
      anchors.top: parent.top
      anchors.right: parent.right
      anchors.rightMargin: bell.vertical ? (parent.width - width) / 2 : Style.space(2)
      anchors.topMargin: Style.space(2)
      height: Math.max(Style.space(13), number.implicitHeight)
      width: Math.max(height, number.implicitWidth + Style.space(5))
      radius: height / 2
      color: Commons.Color.accent

      Text {
        id: number
        anchors.centerIn: parent
        textFormat: Text.PlainText
        text: Commons.I18n.formatNumber(root.unread)
        font.family: Style.font.family
        font.pixelSize: Style.font.caption
        font.bold: true
        color: Commons.Color.background
      }
    }
  }

  KeyboardPanel {
    id: panel
    anchorItem: bell
    owner: root
    bar: root.bar
    open: root.opened
    focusTarget: panel.loadedContent
    contentWidth: panel.fittedContentWidth(Style.space(394))
    contentHeight: panel.fittedContentHeight(panel.loadedContentHeight)

    content: PanelKeyCatcher {
      id: body
      anchors.fill: parent
      implicitHeight: header.height + footer.height + Style.space(20)
        + (history.count ? Math.min(history.contentHeight, Style.space(420)) : Style.space(88))

      property string control: ""

      function reset() {
        control = ""
        history.positionViewAtBeginning()
        history.currentIndex = -1
      }

      function dismiss(entry, keyboard) {
        var index = history.currentIndex
        var offset = history.contentY - history.originY
        root.confirming = false
        control = ""
        root.notifications.dismissAppHistoryEntry(entry.key, entry.closed_ts)
        // The archive is a snapshot. Replacing the list resets its scroll.
        history.forceLayout()
        history.currentIndex = keyboard ? Math.min(index, history.count - 1) : -1
        history.contentY = history.originY + Math.min(offset, Math.max(0, history.contentHeight - history.height))
        if (keyboard && history.currentIndex >= 0)
          history.positionViewAtIndex(history.currentIndex, ListView.Contain)
      }

      onCloseRequested: root.close()
      onTabRequested: function(direction) { root.switchPanel(direction) }
      onMoveRequested: function(dx, dy) {
        if (!dy) return
        root.confirming = false
        var count = history.count
        // Walk from Clear all through the messages to Do Not Disturb.
        var index = control === "clear" ? -1 : control === "quiet" ? count : history.currentIndex
        if (!control && index === -1 && dy < 0) index = 0
        index += dy
        if (index < -1) index = count
        if (index > count) index = -1
        control = !count || index === count ? "quiet" : index < 0 ? "clear" : ""
        history.currentIndex = control ? -1 : index
      }
      onActivateRequested: {
        if (control === "clear" && clear.visible) clear.clicked()
        else if (control === "quiet") footer.clicked()
        else if (history.currentItem) history.currentItem.toggleExpanded()
      }
      onDeleteRequested: {
        if (!control && history.currentItem) dismiss(history.currentItem.modelData, true)
      }

      Item {
        id: header
        width: parent.width
        height: Math.max(title.implicitHeight, clear.implicitHeight)

        Text {
          id: title
          anchors.left: parent.left
          anchors.right: clear.left
          anchors.rightMargin: Style.space(6)
          anchors.verticalCenter: parent.verticalCenter
          textFormat: Text.PlainText
          text: Commons.I18n.t("notifications.history")
          color: root.ink
          font.family: Style.font.family
          font.pixelSize: Style.font.heading
          font.bold: true
          elide: Text.ElideRight
        }

        Button {
          id: clear
          hasCursor: body.control === "clear"
          visible: history.count > 0
          anchors.right: parent.right
          anchors.verticalCenter: parent.verticalCenter
          text: root.confirming ? Commons.I18n.t("notifications.confirmClear") : Commons.I18n.t("notifications.clearAll")
          foreground: root.confirming ? Commons.Color.urgent : root.ink
          fontSize: Style.font.bodySmall
          onClicked: {
            if (root.confirming) {
              body.reset()
              root.notifications.clearAppHistory()
            } else confirmTimeout.restart()
            root.confirming = !root.confirming
          }
          Timer {
            id: confirmTimeout
            interval: 3000
            onTriggered: root.confirming = false
          }
        }
      }

      Text {
        anchors.centerIn: history
        visible: history.count === 0
        textFormat: Text.PlainText
        text: Commons.I18n.t("notifications.noneRecent")
        color: root.ink
        opacity: 0.7
        font.family: Style.font.family
        font.pixelSize: Style.font.body
      }

      ListView {
        id: history
        anchors.top: header.bottom
        anchors.bottom: footer.top
        anchors.topMargin: Style.space(10)
        anchors.bottomMargin: Style.space(10)
        width: parent.width
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        currentIndex: -1
        model: root.entries
        highlightMoveDuration: 0
        WheelScroll { flickable: history }

        delegate: Item {
          id: row
          required property var modelData
          readonly property bool redacted: Store.redacted(modelData)
          property bool expanded: false
          width: history.width - Style.space(8)
          height: labels.implicitHeight + Style.space(22)

          function toggleExpanded() {
            if (expanded || summary.truncated || detail.truncated) expanded = !expanded
          }

          PanelSeparator { foreground: root.ink }
          Column {
            id: labels
            width: parent.width
            anchors.verticalCenter: parent.verticalCenter
            spacing: Style.space(3)

            Item {
              width: parent.width
              height: app.implicitHeight
              Text {
                id: app
                anchors.left: parent.left
                anchors.right: stamp.left
                anchors.rightMargin: Style.space(8)
                textFormat: Text.PlainText
                text: row.modelData.source || row.modelData.app
                font.family: Style.font.family
                font.pixelSize: Style.font.bodySmall
                font.bold: true
                color: Commons.Color.accent
                elide: Text.ElideRight
              }
              Text {
                id: stamp
                anchors.right: parent.right
                anchors.rightMargin: dismissButton.width + Style.space(4)
                textFormat: Text.PlainText
                text: new Date((row.modelData.ts || row.modelData.closed_ts) * 1000)
                  .toLocaleString(Qt.locale(Commons.I18n.formatLocale), "ddd HH:mm")
                font.family: Style.font.family
                font.pixelSize: Style.font.bodySmall
                color: root.ink
                opacity: 0.7
              }
            }
            Text {
              id: summary
              width: parent.width
              visible: text.length > 0
              textFormat: Text.PlainText
              text: row.redacted ? Commons.I18n.t("notifications.redactedSummary") : row.modelData.summary
              font.family: Style.font.family
              font.pixelSize: Style.font.subtitle
              font.bold: true
              color: root.ink
              wrapMode: Text.Wrap
              maximumLineCount: row.expanded ? 1000 : 2
              elide: Text.ElideRight
            }
            Text {
              id: detail
              width: parent.width
              visible: text.length > 0
              textFormat: Text.PlainText
              text: row.redacted ? Commons.I18n.t("notifications.redactedBody")
                : (row.modelData.plainBody ? row.modelData.body : Markup.oneLine(row.modelData.body))
              font.family: Style.font.family
              font.pixelSize: Style.font.body
              color: root.ink
              opacity: 0.85
              wrapMode: Text.Wrap
              maximumLineCount: row.expanded ? 1000 : 2
              elide: Text.ElideRight
            }
          }
          Rectangle {
            visible: row.ListView.isCurrentItem || mouse.containsMouse
            anchors.fill: parent
            color: root.ink
            opacity: 0.06
          }
          MouseArea {
            id: mouse
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: row.expanded || summary.truncated || detail.truncated ? Qt.PointingHandCursor : Qt.ArrowCursor
            onClicked: row.toggleExpanded()
          }
          PanelActionButton {
            id: dismissButton
            anchors.right: parent.right
            y: labels.y + (app.height - height) / 2
            iconText: "✕"
            tooltipText: Commons.I18n.t("notifications.dismiss")
            Accessible.role: Accessible.Button
            Accessible.name: tooltipText
            foreground: Util.alpha(root.ink, 0.8)
            hoverColor: Commons.Color.urgent
            fontSize: Style.font.heading
            onClicked: body.dismiss(row.modelData, false)
          }
        }
      }

      Rectangle {
        anchors.right: history.right
        y: history.y + history.visibleArea.yPosition * history.height
        width: Style.space(3)
        height: history.visibleArea.heightRatio * history.height
        visible: history.contentHeight > history.height
        color: root.ink
        opacity: 0.45
      }

      Toggle {
        id: footer
        hasCursor: body.control === "quiet"
        anchors.bottom: parent.bottom
        width: parent.width
        label: Commons.I18n.t("notifications.doNotDisturb")
        foreground: root.ink
        checked: root.quiet
        onClicked: root.notifications.setDoNotDisturb(!root.quiet)
      }
    }
  }
}
