import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Everyone with an account, and whose desktop is open. Picking someone else
// locks this desktop, and the login screen that covers it takes their password
// (omarchy-login-screen). On the bar once a second person is added.
Panel {
  id: root
  moduleName: "omarchy.people"
  ipcTarget: "omarchy.people"

  readonly property string me: Quickshell.env("USER") || Quickshell.env("LOGNAME") || ""
  readonly property color foreground: bar ? bar.foreground : Commons.Color.popups.text
  readonly property string fontFamily: bar ? bar.fontFamily : Style.font.family

  property bool panelAvailable: false
  property bool pendingOpen: false
  property var status: ({ admin: false, people: [] })
  property var sizes: ({})
  readonly property var people: status.people
  property int cursor: -1

  visible: panelAvailable
  implicitWidth: visible ? button.implicitWidth : 0
  implicitHeight: visible ? button.implicitHeight : 0

  function open() {
    if (!panelAvailable) {
      pendingOpen = true
      peopleFile.reload()
      return
    }
    pendingOpen = false
    cursor = -1
    statusProc.running = true
    sizesProc.running = true
    controller.show()
  }

  function size(bytes) {
    return Qt.locale(Commons.I18n.formatLocale).formattedDataSize(bytes, bytes >= 1e9 && bytes < 1e10 ? 1 : 0, Locale.DataSizeSIFormat)
  }

  function statusText(person) {
    if (person.name === me) return Commons.I18n.t("people.here")
    if (!person.since) return Commons.I18n.t("people.notSignedIn")
    const since = new Date(person.since * 1000)
    const today = since.toDateString() === new Date().toDateString()
    return Commons.I18n.t("people.signedInSince").arg(Qt.locale(Commons.I18n.formatLocale).toString(since, today ? "HH:mm" : "ddd HH:mm"))
  }

  // Past the last person is the row to add another, for administrators.
  function pick(index) {
    const person = people[index]
    close()
    if (!person) {
      if (status.admin) Quickshell.execDetached(["omarchy-user-add"])
    } else if (person.name !== me) Quickshell.execDetached(["omarchy-system-lock"])
  }

  FileView {
    id: peopleFile
    path: "/etc/omarchy/people"
    watchChanges: true
    printErrors: false
    onLoaded: {
      root.panelAvailable = true
      if (root.pendingOpen) Qt.callLater(root.open)
    }
    onLoadFailed: {
      root.panelAvailable = false
      root.pendingOpen = false
    }
    onFileChanged: reload()
  }

  Process {
    id: statusProc
    command: ["omarchy-user-status"]
    stdout: StdioCollector { onStreamFinished: if (text) root.status = JSON.parse(text) }
  }

  // Takes a while with a lot of files, so the sizes come in after the rest.
  Process {
    id: sizesProc
    command: ["sudo", "-n", "/usr/bin/omarchy-user-usage"]
    stdout: StdioCollector {
      onStreamFinished: if (text) root.sizes = JSON.parse(text)
    }
  }

  Connections {
    target: root.bar
    ignoreUnknownSignals: true
    function onActivePopoutChanged() {
      if (root.opened && root.bar.activePopout !== root) root.closeForPopoutSwitch()
    }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "\uf0c0"
    tooltipText: Commons.I18n.t("people.users")
    onPressed: root.toggle()
  }

  KeyboardPanel {
    id: panel
    anchorItem: button
    owner: root
    bar: root.bar
    open: root.opened
    focusTarget: panel.loadedContent
    contentWidth: panel.fittedContentWidth(Style.space(380))
    contentHeight: panel.fittedContentHeight(panel.loadedContentHeight)

    content: PanelKeyCatcher {
      property alias flick: flick
      implicitHeight: column.implicitHeight
      anchors.fill: parent

      onMoveRequested: function(dx, dy) {
        if (dy !== 0) root.cursor = Math.max(0, Math.min(root.people.length - (root.status.admin ? 0 : 1), root.cursor + dy))
      }
      onActivateRequested: if (root.cursor >= 0) root.pick(root.cursor)
      onCloseRequested: root.close()
      onTabRequested: function(direction) { root.switchPanel(direction) }

      Flickable {
        id: flick
        anchors.fill: parent
        contentHeight: column.implicitHeight
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        interactive: contentHeight > height
        ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

        function reveal(row) {
          const top = row.mapToItem(column, 0, 0).y
          contentY = Math.max(0, Math.min(top, Math.max(contentY, top + row.height - height)))
        }

        Column {
          id: column
          width: flick.width
          spacing: Style.space(14)

          PanelHero {
            title: Commons.I18n.t("people.users")
            meta: Commons.I18n.t("people.signedInCount")
              .arg(Commons.I18n.formatNumber(root.people.filter(person => person.since).length))
              .arg(Commons.I18n.formatNumber(root.people.length))
            foreground: root.foreground
            fontFamily: root.fontFamily
            iconComponent: Component {
              Text {
                textFormat: Text.PlainText
                text: button.text
                color: root.foreground
                font.family: root.fontFamily
                font.pixelSize: Style.font.display
              }
            }
          }

          PanelSeparator { foreground: root.foreground }

          Column {
            width: parent.width
            spacing: Style.space(10)

            PanelSectionHeader {
              text: Commons.I18n.t("people.title")
              foreground: root.foreground
              fontFamily: root.fontFamily
            }

            Column {
              width: parent.width
              spacing: Style.space(4)

              Repeater {
                model: root.people
                ChoiceRow {
                  required property var modelData
                  icon: "\uf007"
                  faded: !modelData.since
                  title: modelData.name
                  detail: root.statusText(modelData)
                  trailing: root.sizes[modelData.name] ? root.size(root.sizes[modelData.name]) : ""
                  current: modelData.name === root.me
                }
              }
            }
          }

          PanelSeparator {
            visible: root.status.admin
            foreground: root.foreground
          }

          ChoiceRow {
            visible: root.status.admin
            index: root.people.length
            icon: "\uf234"
            title: Commons.I18n.t("people.add")
          }
        }
      }
    }
  }

  component Label: Text {
    textFormat: Text.PlainText
    color: root.foreground
    font.family: root.fontFamily
    font.pixelSize: Style.font.bodySmall
    elide: Text.ElideRight
  }

  component ChoiceRow: CursorSurface {
    id: row
    required property int index
    property alias icon: iconLabel.text
    property alias title: titleLabel.text
    property alias detail: detailLabel.text
    property alias trailing: trailingLabel.text
    property bool faded: false

    width: parent.width
    implicitHeight: info.implicitHeight + Style.spacing.rowPaddingX
    foreground: root.foreground
    hasCursor: root.cursor === index
    onHasCursorChanged: if (hasCursor) panel.loadedContent.flick.reveal(row)

    Label {
      id: iconLabel
      width: Style.font.heading * 1.4
      horizontalAlignment: Text.AlignHCenter
      anchors.left: parent.left
      anchors.leftMargin: Style.space(10)
      anchors.verticalCenter: parent.verticalCenter
      opacity: row.faded ? 0.5 : 1
      font.pixelSize: Style.font.heading
    }

    Column {
      id: info
      anchors.left: iconLabel.right
      anchors.right: trailingLabel.left
      anchors.margins: Style.space(10)
      anchors.verticalCenter: parent.verticalCenter
      spacing: Style.space(1)

      Label {
        id: titleLabel
        width: parent.width
        font.pixelSize: Style.font.body
      }

      Label {
        id: detailLabel
        visible: text !== ""
        width: parent.width
        color: Qt.darker(root.foreground, 1.5)
        font.pixelSize: Style.font.caption
      }
    }

    Label {
      id: trailingLabel
      anchors.right: parent.right
      anchors.rightMargin: Style.space(10)
      anchors.verticalCenter: parent.verticalCenter
    }

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onEntered: root.cursor = row.index
      onClicked: root.pick(row.index)
    }
  }
}
