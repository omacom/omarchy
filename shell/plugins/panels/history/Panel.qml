import QtQuick
import Quickshell
import Quickshell.Hyprland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "Groups.js" as Groups
import "Open.js" as Open

Panel {
  id: root
  moduleName: "omarchy.notification-history"
  ipcTarget: moduleName
  implicitWidth: bell.implicitWidth
  implicitHeight: bell.implicitHeight

  readonly property var notifications: {
    var service = bar?.shell?.firstPartyServiceFor("omarchy.notifications")
    return typeof service?.appHistory === "function" ? service : null
  }
  readonly property int unread: notifications?.unreadAppCount() ?? 0
  readonly property bool quiet: notifications?.doNotDisturb ?? false
  readonly property color ink: Commons.Color.popups.text

  function openMessage(entry) {
    var windows = Hyprland.toplevels.values.map(function(win) { return win.lastIpcObject })
    var target = Open.target(entry.app, DesktopEntries.applications.values, windows)
    var external = entry.url && !target?.acceptsUrl && Qt.openUrlExternally(entry.url)
    if (!external) {
      if (!target) return false
      // A browser on another workspace may open a tab without taking focus.
      if (target.address)
        Hyprland.dispatch('hl.dsp.focus({window = hl.get_window("address:' + target.address + '")})')
      var url = target.acceptsUrl && entry.url
      if (!target.address || url) {
        var args = ["omarchy-launch-app", "--", "gtk-launch", "--", target.desktopId + ".desktop"]
        if (url) args.push(url)
        Util.execArgv(args)
      }
    }
    root.notifications.dismissAppHistoryEntry(entry.key, entry.closed_ts)
    root.close()
    return true
  }

  onOpenedChanged: {
    if (opened && notifications) {
      notifications.markAppHistoryRead()
      if (panel.loadedContent) panel.loadedContent.reset()
    }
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
      readonly property var entries: root.notifications?.appHistory() ?? []
      property var collapsed: []
      // ListView recreates delegates when another group folds or rows move.
      property var expandedMessages: []

      function reset() {
        collapsed = []
        expandedMessages = []
        control = ""
        history.positionViewAtBeginning()
        history.currentIndex = -1
      }

      // Folding or removing a row replaces the list model. Keep the viewport
      // steady and the keyboard cursor on a visible row.
      function restore(target, offset) {
        history.forceLayout()
        var index = -1
        if (target) {
          index = history.model.findIndex(function(row) {
            if (!target.key) return !row.entry && row.name === target.name
            return row.entry?.key === target.key && row.entry.closed_ts === target.closedAt
          })
        }
        history.currentIndex = index
        history.contentY = history.originY + Math.min(offset, Math.max(0, history.contentHeight - history.height))
        if (index >= 0) history.positionViewAtIndex(index, ListView.Contain)
      }

      function toggleGroup(name, keyboard) {
        var offset = history.contentY - history.originY
        control = ""
        collapsed = Groups.toggle(collapsed, name)
        restore(keyboard ? { name: name } : null, offset)
      }

      function dismiss(entry, keyboard) {
        // Removing the newest message can move its app down the list. Keep
        // Delete within that app, and drop the selection when it is empty.
        var target = null
        if (keyboard) {
          var index = history.currentIndex
          var neighbor = history.model[index + 1]?.entry ?? history.model[index - 1]?.entry
          // Values obtained from ListView.model follow their index on reset.
          if (neighbor) target = { key: neighbor.key, closedAt: neighbor.closed_ts }
        }
        var offset = history.contentY - history.originY
        control = ""
        history.currentIndex = -1
        root.notifications.dismissAppHistoryEntry(entry.key, entry.closed_ts)
        restore(target, offset)
      }

      onCloseRequested: root.close()
      onTabRequested: function(direction) { root.switchPanel(direction) }
      onMoveRequested: function(dx, dy) {
        if (dx && history.currentItem) {
          if (history.currentItem.expandable) {
            if ((dx > 0) !== history.currentItem.expanded) history.currentItem.toggleText()
            return
          }
          var name = history.currentItem.modelData.name
          if ((dx < 0) !== (collapsed.indexOf(name) >= 0)) toggleGroup(name, true)
          return
        }
        if (!dy) return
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
        else if (history.currentItem) history.currentItem.activate(true)
      }
      onDeleteRequested: {
        var entry = history.currentItem?.modelData?.entry
        if (!control && entry) dismiss(entry, true)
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
          text: Commons.I18n.t("notifications.clearAll")
          foreground: root.ink
          fontSize: Style.font.bodySmall
          onClicked: {
            body.reset()
            root.notifications.clearAppHistory()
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
        model: Groups.rows(body.entries, body.collapsed)
        highlightMoveDuration: 0
        WheelScroll { flickable: history }

        delegate: Item {
          id: row
          required property var modelData
          readonly property var entry: modelData.entry
          readonly property bool heading: !entry
          readonly property bool redacted: entry?.redacted ?? false
          readonly property string messageId: heading ? "" : Groups.messageId(entry)
          readonly property bool expanded: !heading && body.expandedMessages.indexOf(messageId) >= 0
          readonly property bool expandable: !heading && (expanded || summary.truncated || detail.truncated)
          property bool unavailable: false
          width: history.width - Style.space(8)
          height: heading ? Style.space(36) : labels.implicitHeight + Style.space(16)
          Accessible.role: heading ? Accessible.Button : Accessible.ListItem
          Accessible.name: heading ? modelData.name + " " + countText.text : summary.text
          Accessible.onPressAction: activate(true)

          function activate(keyboard) {
            if (heading) body.toggleGroup(modelData.name, keyboard)
            else if (!root.openMessage(entry)) unavailable = true
          }

          function toggleText() {
            body.expandedMessages = Groups.toggle(body.expandedMessages, messageId)
          }

          Rectangle {
            visible: row.ListView.isCurrentItem || mouse.containsMouse
            anchors.fill: parent
            color: root.ink
            opacity: 0.06
          }
          PanelSeparator {
            foreground: root.ink
            visible: row.heading
          }

          Item {
            visible: row.heading
            anchors.fill: parent
            Text {
              id: arrow
              textFormat: Text.PlainText
              anchors.left: parent.left
              anchors.verticalCenter: parent.verticalCenter
              text: row.modelData.folded ? (Commons.I18n.rightToLeft ? "󰅁" : "󰅂") : "󰅀"
              font.family: Style.font.family
              font.pixelSize: Style.font.heading
              color: Commons.Color.accent
            }
            Loader {
              id: appIcon
              active: row.heading
              anchors.left: arrow.right
              anchors.leftMargin: Style.space(5)
              anchors.verticalCenter: parent.verticalCenter
              width: Style.space(20)
              height: width
              sourceComponent: AppIcon {
                app: row.modelData.name
                hint: row.modelData.icon ?? ""
                library: root.bar?.shell?.appLibrary ?? null
              }
            }
            Text {
              anchors.left: appIcon.right
              anchors.leftMargin: Style.space(7)
              anchors.right: total.left
              anchors.rightMargin: Style.space(8)
              anchors.verticalCenter: parent.verticalCenter
              textFormat: Text.PlainText
              text: row.modelData.name
              elide: Text.ElideRight
              font.family: Style.font.family
              font.pixelSize: Style.font.subtitle
              font.bold: true
              color: Commons.Color.accent
            }
            Rectangle {
              id: total
              anchors.right: parent.right
              anchors.rightMargin: Style.space(3)
              anchors.verticalCenter: parent.verticalCenter
              height: Math.max(Style.space(18), countText.implicitHeight)
              width: Math.max(height, countText.implicitWidth + Style.space(10))
              radius: height / 2
              color: Util.alpha(Commons.Color.accent, 0.13)
              Text {
                id: countText
                textFormat: Text.PlainText
                anchors.centerIn: parent
                text: Commons.I18n.formatNumber(row.modelData.count || 0)
                color: Commons.Color.accent
                font.family: Style.font.family
                font.pixelSize: Style.font.bodySmall
                font.bold: true
              }
            }
          }

          Column {
            id: labels
            visible: !row.heading
            anchors.left: parent.left
            anchors.leftMargin: Style.space(20)
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            spacing: Style.space(3)

            Text {
              id: source
              visible: text.length > 0 && text !== row.modelData.name
              width: parent.width - stamp.width - dismissButton.width - Style.space(12)
              textFormat: Text.PlainText
              text: row.entry?.source ?? ""
              font.family: Style.font.family
              font.pixelSize: Style.font.bodySmall
              color: Commons.Color.accent
              elide: Text.ElideRight
            }
            Text {
              id: summary
              width: parent.width - (source.visible ? 0 : stamp.width + dismissButton.width + Style.space(12))
              visible: text.length > 0
              textFormat: Text.PlainText
              text: row.redacted ? Commons.I18n.t("notifications.redactedSummary") : (row.entry?.summary ?? "")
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
              width: parent.width - (source.visible || summary.visible ? 0 : stamp.width + dismissButton.width + Style.space(12))
              visible: text.length > 0
              textFormat: Text.PlainText
              text: row.heading ? "" : row.redacted ? Commons.I18n.t("notifications.redactedBody")
                : row.entry.body
              font.family: Style.font.family
              font.pixelSize: Style.font.body
              color: root.ink
              opacity: 0.85
              wrapMode: Text.Wrap
              maximumLineCount: row.expanded ? 1000 : 2
              elide: Text.ElideRight
            }
            Text {
              visible: row.unavailable
              textFormat: Text.PlainText
              text: Commons.I18n.t("notifications.appUnavailable")
              width: parent.width
              wrapMode: Text.Wrap
              font.family: Style.font.family
              font.pixelSize: Style.font.bodySmall
              color: Commons.Color.accent
            }
          }
          Text {
            id: stamp
            visible: !row.heading
            anchors.right: dismissButton.left
            anchors.rightMargin: Style.space(4)
            anchors.verticalCenter: dismissButton.verticalCenter
            textFormat: Text.PlainText
            text: row.heading ? "" : new Date((row.entry.ts || row.entry.closed_ts) * 1000)
              .toLocaleString(Qt.locale(Commons.I18n.formatLocale), "ddd HH:mm")
            font.family: Style.font.family
            font.pixelSize: Style.font.bodySmall
            color: root.ink
            opacity: 0.7
          }
          MouseArea {
            id: mouse
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: row.activate(false)
          }
          PanelActionButton {
            visible: row.expandable
            anchors.left: parent.left
            anchors.verticalCenter: dismissButton.verticalCenter
            size: Style.space(19)
            iconText: row.expanded ? "󰅃" : "󰅀"
            tooltipText: row.expanded ? Commons.I18n.t("notifications.collapse") : Commons.I18n.t("notifications.expand")
            Accessible.role: Accessible.Button
            Accessible.name: tooltipText
            foreground: Util.alpha(root.ink, 0.8)
            hoverColor: Commons.Color.accent
            fontSize: Style.font.heading
            onClicked: row.toggleText()
          }
          PanelActionButton {
            id: dismissButton
            visible: !row.heading
            anchors.right: parent.right
            y: labels.y + (Style.font.subtitle - height) / 2 + Style.space(1)
            iconText: "✕"
            tooltipText: Commons.I18n.t("notifications.dismiss")
            Accessible.role: Accessible.Button
            Accessible.name: tooltipText
            foreground: Util.alpha(root.ink, 0.8)
            hoverColor: Commons.Color.urgent
            fontSize: Style.font.heading
            onClicked: body.dismiss(row.entry, false)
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
