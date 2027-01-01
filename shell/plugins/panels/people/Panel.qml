import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "PeopleModel.js" as PeopleModel

// Everyone with an account, and whose desktop is open. Picking someone else
// locks this desktop, and the login screen that covers it takes their password
// (omarchy-login-screen). Administrators can also manage roles, passwords, and
// accounts inline. On the bar once a second person is added.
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
  readonly property var people: status.people || []
  readonly property int admins: PeopleModel.adminCount(people)

  property int cursor: -1
  property bool actionFocused: false
  property string managingName: ""
  property string manageActionId: ""

  readonly property var managedPerson: PeopleModel.findPerson(people, managingName)
  readonly property bool inManageView: managingName !== "" && managedPerson !== null && !!status.admin
  readonly property var manageActions: inManageView ? PeopleModel.manageActions(managedPerson, me, admins) : []
  readonly property string manageNoteKind: inManageView ? PeopleModel.manageNoteKind(managedPerson, me, admins) : ""

  visible: panelAvailable
  implicitWidth: visible ? button.implicitWidth : 0
  implicitHeight: visible ? button.implicitHeight : 0

  onOpenedChanged: {
    if (!opened) {
      managingName = ""
      actionFocused = false
      manageActionId = ""
    }
  }

  function open() {
    if (!panelAvailable) {
      pendingOpen = true
      peopleFile.reload()
      return
    }
    pendingOpen = false
    cursor = -1
    actionFocused = false
    managingName = ""
    manageActionId = ""
    statusProc.running = true
    sizesProc.running = true
    controller.show()
  }

  function size(bytes) {
    return Qt.locale(Commons.I18n.formatLocale).formattedDataSize(bytes, bytes >= 1e9 && bytes < 1e10 ? 1 : 0, Locale.DataSizeSIFormat)
  }

  function roleLabel(person) {
    return person && person.admin ? Commons.I18n.t("people.administrator") : Commons.I18n.t("people.standard")
  }

  function actionLabel(id) {
    if (id === "makeAdmin") return Commons.I18n.t("people.makeAdmin")
    if (id === "makeStandard") return Commons.I18n.t("people.makeStandard")
    if (id === "changePassword") return Commons.I18n.t("people.changePassword")
    if (id === "delete") return Commons.I18n.t("people.remove")
    return ""
  }

  function noteText(kind) {
    if (kind === "lastAdmin") return Commons.I18n.t("people.lastAdminNote")
    if (kind === "selfAdmin") return Commons.I18n.t("people.selfAdminNote")
    return ""
  }

  function statusText(person) {
    if (!person) return ""
    if (person.name === me) return Commons.I18n.t("people.here")
    if (!person.since) return Commons.I18n.t("people.notSignedIn")
    const since = new Date(person.since * 1000)
    const today = since.toDateString() === new Date().toDateString()
    return Commons.I18n.t("people.signedInSince").arg(Qt.locale(Commons.I18n.formatLocale).toString(since, today ? "HH:mm" : "ddd HH:mm"))
  }

  function personDetail(person) {
    return Commons.I18n.t("people.statusWithRole").arg(roleLabel(person)).arg(statusText(person))
  }

  function manageMeta(person) {
    const base = statusText(person)
    const bytes = person && sizes[person.name]
    if (!bytes) return base
    return Commons.I18n.t("people.statusWithRole").arg(base).arg(size(bytes))
  }

  function enterManage(name) {
    const person = PeopleModel.findPerson(people, name)
    if (!status.admin || !person) return
    managingName = name
    const actions = PeopleModel.manageActions(person, me, admins)
    manageActionId = actions.length > 0 ? actions[0].id : ""
    actionFocused = false
  }

  function exitManage() {
    const idx = PeopleModel.indexOfPerson(people, managingName)
    managingName = ""
    actionFocused = false
    manageActionId = ""
    if (idx >= 0) cursor = idx
  }

  function runManageAction(actionId) {
    const name = managingName
    if (!name) return
    close()
    if (actionId === "makeAdmin") {
      Quickshell.execDetached(["omarchy-user-role", name, "--admin"])
    } else if (actionId === "makeStandard") {
      Quickshell.execDetached(["omarchy-user-role", name, "--standard"])
    } else if (actionId === "changePassword") {
      Quickshell.execDetached(["omarchy-user-password", name])
    } else if (actionId === "delete") {
      Quickshell.execDetached(["omarchy-user-delete", name])
    }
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
    onExited: function(exitCode) {
      if (exitCode !== 0) {
        root.managingName = ""
        root.manageActionId = ""
        root.actionFocused = false
      }
    }
    stdout: StdioCollector {
      onStreamFinished: {
        if (!text) {
          root.managingName = ""
          root.manageActionId = ""
          root.actionFocused = false
          return
        }
        try {
          root.status = JSON.parse(text)
        } catch (e) {
          root.managingName = ""
          root.manageActionId = ""
          root.actionFocused = false
          return
        }
        if (root.managingName !== "") {
          if (!root.status.admin || !PeopleModel.findPerson(root.status.people, root.managingName)) {
            root.managingName = ""
            root.manageActionId = ""
          } else {
            root.manageActionId = PeopleModel.resolveActionId(root.manageActions, root.manageActionId)
          }
        }
      }
    }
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
        if (root.inManageView) {
          if (dx < 0) {
            root.exitManage()
          } else if (dy !== 0 && root.manageActions.length > 0) {
            root.manageActionId = PeopleModel.stepActionId(root.manageActions, root.manageActionId, dy)
          }
          return
        }
        if (dy !== 0) {
          const maxRow = root.people.length - (root.status.admin ? 0 : 1)
          if (maxRow >= 0) {
            root.cursor = Math.max(0, Math.min(maxRow, root.cursor + dy))
            root.actionFocused = false
          }
        } else if (dx > 0 && root.status.admin && root.cursor >= 0 && root.cursor < root.people.length) {
          root.actionFocused = true
        } else if (dx < 0) {
          root.actionFocused = false
        }
      }

      onActivateRequested: {
        if (root.inManageView) {
          if (PeopleModel.indexOfAction(root.manageActions, root.manageActionId) >= 0) {
            root.runManageAction(root.manageActionId)
          }
          return
        }
        if (root.actionFocused && root.cursor >= 0 && root.cursor < root.people.length) {
          root.enterManage(root.people[root.cursor].name)
        } else if (root.cursor >= 0) {
          root.pick(root.cursor)
        }
      }

      onCloseRequested: {
        if (root.inManageView) root.exitManage()
        else root.close()
      }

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

          // --- Main users list view ---

          PanelHero {
            visible: !root.inManageView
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

          PanelSeparator {
            visible: !root.inManageView
            foreground: root.foreground
          }

          Column {
            visible: !root.inManageView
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
                  detail: root.personDetail(modelData)
                  trailing: root.sizes[modelData.name] ? root.size(root.sizes[modelData.name]) : ""
                  current: modelData.name === root.me
                  rowHasCursor: !root.inManageView && root.cursor === index && !root.actionFocused
                  showManage: !!root.status.admin
                  manageHasCursor: !root.inManageView && root.cursor === index && root.actionFocused
                  onHovered: {
                    root.cursor = index
                    root.actionFocused = false
                  }
                  onActivated: root.pick(index)
                  onManageHovered: function(on) {
                    if (on) {
                      root.cursor = index
                      root.actionFocused = true
                    } else if (root.cursor === index) {
                      root.actionFocused = false
                    }
                  }
                  onManageClicked: root.enterManage(modelData.name)
                }
              }
            }
          }

          PanelSeparator {
            visible: !root.inManageView && !!root.status.admin
            foreground: root.foreground
          }

          ChoiceRow {
            visible: !root.inManageView && !!root.status.admin
            index: root.people.length
            icon: "\uf234"
            title: Commons.I18n.t("people.add")
            rowHasCursor: !root.inManageView && root.cursor === index && !root.actionFocused
            onHovered: {
              root.cursor = index
              root.actionFocused = false
            }
            onActivated: root.pick(index)
          }

          // --- Inline manage account view ---

          PanelHero {
            visible: root.inManageView
            title: root.managedPerson ? root.managedPerson.name : ""
            detail: root.managedPerson ? root.roleLabel(root.managedPerson) : ""
            meta: root.managedPerson ? root.manageMeta(root.managedPerson) : ""
            foreground: root.foreground
            fontFamily: root.fontFamily
            iconComponent: Component {
              PanelActionButton {
                iconText: "\uf060"
                tooltipText: Commons.I18n.t("people.back")
                foreground: root.foreground
                hoverColor: root.foreground
                fontFamily: root.fontFamily
                fontSize: Style.font.heading
                size: Style.space(32)
                bordered: true
                onClicked: root.exitManage()
              }
            }
          }

          PanelSeparator {
            visible: root.inManageView
            foreground: root.foreground
          }

          Column {
            visible: root.inManageView
            width: parent.width
            spacing: Style.space(10)

            PanelSectionHeader {
              text: Commons.I18n.t("people.manageSection")
              foreground: root.foreground
              fontFamily: root.fontFamily
            }

            Column {
              width: parent.width
              spacing: Style.space(4)

              Repeater {
                model: root.manageActions
                ChoiceRow {
                  required property var modelData
                  icon: modelData.icon
                  title: root.actionLabel(modelData.id)
                  urgent: !!modelData.urgent
                  rowHasCursor: root.inManageView && root.manageActionId === modelData.id
                  onHovered: root.manageActionId = modelData.id
                  onActivated: root.runManageAction(modelData.id)
                }
              }
            }

            Text {
              visible: root.inManageView && root.manageNoteKind !== ""
              width: parent.width - Style.space(20)
              x: Style.space(10)
              textFormat: Text.PlainText
              text: root.noteText(root.manageNoteKind)
              color: Qt.darker(root.foreground, 1.5)
              font.family: root.fontFamily
              font.pixelSize: Style.font.caption
              wrapMode: Text.WordWrap
            }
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
    property bool urgent: false
    property bool rowHasCursor: false
    property bool showManage: false
    property bool manageHasCursor: false

    signal activated()
    signal hovered()
    signal manageClicked()
    signal manageHovered(bool on)

    width: parent.width
    implicitHeight: info.implicitHeight + Style.spacing.rowPaddingX
    foreground: urgent ? Commons.Color.urgent : root.foreground
    accent: urgent ? Commons.Color.urgent : Commons.Color.accent
    hasCursor: rowHasCursor
    onHasCursorChanged: if (hasCursor && panel.loadedContent) panel.loadedContent.flick.reveal(row)

    Label {
      id: iconLabel
      width: Style.font.heading * 1.4
      horizontalAlignment: Text.AlignHCenter
      anchors.left: parent.left
      anchors.leftMargin: Style.space(10)
      anchors.verticalCenter: parent.verticalCenter
      color: row.urgent ? Commons.Color.urgent : root.foreground
      opacity: row.faded ? 0.5 : 1
      font.pixelSize: Style.font.heading
    }

    Column {
      id: info
      anchors.left: iconLabel.right
      anchors.right: trailingLabel.visible ? trailingLabel.left : (manageBtn.visible ? manageBtn.left : parent.right)
      anchors.margins: Style.space(10)
      anchors.verticalCenter: parent.verticalCenter
      spacing: Style.space(1)

      Label {
        id: titleLabel
        width: parent.width
        color: row.urgent ? Commons.Color.urgent : root.foreground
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
      visible: text !== ""
      anchors.right: manageBtn.visible ? manageBtn.left : parent.right
      anchors.rightMargin: manageBtn.visible ? Style.space(8) : Style.space(10)
      anchors.verticalCenter: parent.verticalCenter
    }

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onEntered: row.hovered()
      onClicked: row.activated()
    }

    PanelActionButton {
      id: manageBtn
      visible: row.showManage
      anchors.right: parent.right
      anchors.rightMargin: Style.space(6)
      anchors.verticalCenter: parent.verticalCenter
      iconText: "\uf013"
      tooltipText: Commons.I18n.t("people.manage")
      foreground: root.foreground
      hoverColor: root.foreground
      fontFamily: root.fontFamily
      hasCursor: row.manageHasCursor
      onHovered: function(on) { row.manageHovered(on) }
      onClicked: row.manageClicked()
    }
  }
}
