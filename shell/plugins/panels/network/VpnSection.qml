import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Io
import qs.Ui
import qs.Commons
import qs.Commons as Commons
import "Model.js" as Model

// NetworkManager's WireGuard and other VPN profiles, one switch each. Hidden
// when there are none, which is most machines.
Column {
  id: section

  // The network panel, which owns the cursor.
  required property var panel

  property var profiles: []  // [{ uuid, name, active }]
  // Profiles can come and go while the panel is open, so the cursor goes by
  // profile rather than by row.
  property string cursorUuid: ""
  readonly property int cursor: Math.max(0, profiles.findIndex(function(p) { return p.uuid === cursorUuid }))

  // The profile being turned on or off, until the list shows the result.
  property string actionUuid: ""
  property bool actionUp: false
  // How the last change went wrong, and the state it left the profile in. Once
  // a read shows another state, the failure is forgotten.
  property string failureUuid: ""
  property bool failureActive: false
  property bool failureNoTraffic: false
  property string failureText: ""
  // A read that was running when something changed is out of date.
  property bool readAgain: false

  visible: profiles.length > 0
  spacing: Style.space(12)

  onProfilesChanged: if (profiles.length === 0 && panel.focusSection === "vpn") panel.focusSection = "dns"

  function read() {
    if (listProc.running) readAgain = true
    else listProc.running = true
  }

  function finishRead(exitCode, raw) {
    if (readAgain) {
      readAgain = false
      Qt.callLater(read)
      return
    }
    if (exitCode === 0) {
      profiles = Model.parseVpnProfiles(raw)
      if (!profiles.some(function(p) { return p.uuid === failureUuid && p.active === failureActive })) failureUuid = ""
    }
    if (!actionProc.running) actionUuid = ""
  }

  function select(index) {
    cursorUuid = profiles[index].uuid
  }

  function cursorItem() {
    return list.itemAtIndex(cursor)
  }

  function toggle(profile) {
    if (!profile || actionUuid !== "") return
    failureUuid = ""
    actionUuid = profile.uuid
    actionUp = !profile.active
    actionProc.command = ["omarchy-network-vpn", actionUp ? "up" : "down", profile.uuid]
    actionProc.running = true
  }

  function finishToggle(exitCode, errorText) {
    if (exitCode !== 0) {
      // 75 is omarchy-network-vpn's own, for a VPN that is up but carries nothing.
      failureNoTraffic = exitCode === 75
      failureText = Model.nmcliError(errorText)
      failureActive = failureNoTraffic || !actionUp
      failureUuid = actionUuid
    }
    read()
  }

  Process {
    id: listProc
    command: ["omarchy-network-vpn"]
    stdout: StdioCollector { id: listStdout; waitForEnd: true }
    onExited: function(exitCode) { section.finishRead(exitCode, listStdout.text) }
  }

  Process {
    id: actionProc
    stderr: StdioCollector { id: actionStderr; waitForEnd: true }
    onExited: function(exitCode) { section.finishToggle(exitCode, actionStderr.text) }
  }

  // Prints a line for every change NetworkManager makes, and one when it starts.
  Process {
    running: section.panel.opened
    command: ["nmcli", "monitor"]
    stdout: SplitParser { onRead: changed.restart() }
  }

  // A connection coming up is a burst of them.
  Timer {
    id: changed
    interval: 100
    onTriggered: section.read()
  }

  PanelSeparator {
    foreground: section.panel.bar.foreground
  }

  Column {
    width: parent.width
    spacing: Style.space(6)

    PanelSectionHeader {
      text: Commons.I18n.t("network.vpn")
      foreground: section.panel.bar.foreground
      fontFamily: section.panel.bar.fontFamily
    }

    // Capped like the Wi-Fi list below it.
    ListView {
      id: list
      width: parent.width
      height: Math.min(contentHeight, Style.space(240))
      spacing: Style.space(4)
      clip: true
      boundsBehavior: Flickable.StopAtBounds
      interactive: contentHeight > height
      ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

      model: ScriptModel {
        objectProp: "uuid"
        values: section.profiles
      }
      currentIndex: -1

      Connections {
        target: section
        function onCursorChanged() { list.positionViewAtIndex(section.cursor, ListView.Contain) }
      }

      delegate: CursorSurface {
        id: row
        required property var modelData
        required property int index

        readonly property var bar: section.panel.bar
        readonly property bool busy: section.actionUuid === modelData.uuid
        readonly property bool failed: !busy && section.failureUuid === modelData.uuid
        readonly property bool on: busy ? section.actionUp : modelData.active

        width: ListView.view.width
        implicitHeight: Math.max(icon.implicitHeight, labels.implicitHeight, powerSwitch.implicitHeight) + Style.spacing.rowPaddingX
        hasCursor: section.panel.cursorActive && section.panel.focusSection === "vpn" && section.cursor === index
        current: modelData.active
        foreground: bar.foreground
        fill: section.panel.hoverFill
        currentFill: section.panel.selectedFill

        MouseArea {
          anchors.fill: parent
          hoverEnabled: true
          cursorShape: Qt.PointingHandCursor
          // One change at a time; the command would queue a second one.
          enabled: section.actionUuid === ""
          onContainsMouseChanged: if (containsMouse) {
            section.panel.cursorActive = true
            section.panel.focusSection = "vpn"
            section.cursorUuid = row.modelData.uuid
          }
          onClicked: section.toggle(row.modelData)
        }

        Text {
          id: icon
          textFormat: Text.PlainText
          text: "󰖂"
          color: status.color
          font.family: row.bar.fontFamily
          font.pixelSize: Style.font.title
          anchors.left: parent.left
          anchors.leftMargin: Style.space(10)
          anchors.verticalCenter: parent.verticalCenter
        }

        Column {
          id: labels
          spacing: Style.space(1)
          anchors.left: icon.right
          anchors.leftMargin: Style.space(10)
          anchors.right: powerSwitch.left
          anchors.rightMargin: Style.space(8)
          anchors.verticalCenter: parent.verticalCenter

          Text {
            textFormat: Text.PlainText
            text: row.modelData.name
            color: row.bar.foreground
            font.family: row.bar.fontFamily
            font.pixelSize: Style.font.body
            elide: Text.ElideRight
            width: parent.width
          }

          Text {
            id: status
            textFormat: Text.PlainText
            text: {
              if (row.busy) return section.actionUp ? Commons.I18n.t("network.connecting") : Commons.I18n.t("network.disconnecting")
              if (row.failed) return section.failureNoTraffic ? Commons.I18n.t("network.vpnNoTraffic") : (section.failureText || Commons.I18n.t("network.failed"))
              return row.modelData.active ? Commons.I18n.t("network.connected") : ""
            }
            visible: text !== ""
            color: row.failed ? row.bar.urgent : (row.on ? row.bar.foreground : Qt.darker(row.bar.foreground, 1.5))
            font.family: row.bar.fontFamily
            font.pixelSize: Style.font.caption
            elide: Text.ElideRight
            width: parent.width
          }
        }

        // The row takes the click; the switch shows the state.
        ToggleSwitch {
          id: powerSwitch
          interactive: false
          checked: row.on
          busy: row.busy
          foreground: row.bar.foreground
          anchors.right: parent.right
          anchors.rightMargin: Style.space(10)
          anchors.verticalCenter: parent.verticalCenter
        }
      }
    }
  }
}
