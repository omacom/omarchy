import QtQuick
import QtQuick.Effects
import Quickshell.Io
import Quickshell
import Quickshell.Wayland
import qs.Commons
import "Actions.js" as Actions
import "Programs.js" as Programs

PanelWindow {
  id: popup
  required property var owner
  required property var strings
  readonly property string userName: Quickshell.env("USER") || Quickshell.env("LOGNAME")
  readonly property var colors: ({
    menuTop: "#75aaf3", menuMid: "#1660c4", menuBottom: "#4892ea", menuBorder: "#1266cf",
    menuSide: "#d3e5fa", menuInk: "#00136b", selection: "#316ac5"
  })
  readonly property var library: owner.bar && owner.bar.shell ? owner.bar.shell.appLibrary : null
  property var catalog: Programs.catalog([])
  readonly property var recentIds: Programs.history(historyFile.text(), catalog.apps)
  readonly property var programs: ["browser", "mail"].concat(Programs.recent(recentIds, catalog.apps), ["programs"])
  readonly property var places: ["documents","pictures","music","computer","network","control","connect","printer","help","search","run"]
  readonly property var footer: ["logoff","off"]
  readonly property var entries: [programs, places, footer]
  property int columnIndex: -1
  property int current: -1
  function select(c, i) { columnIndex = c; current = i }
  function reloadApps() {
    // Clones of the widget have no access to the first-party app library.
    const rows = library ? library.sortedEntries("") : DesktopEntries.applications.values
      .filter(entry => !entry.noDisplay && entry.name)
      .map(entry => ({entry}))
      .sort((a,b) => a.entry.name.localeCompare(b.entry.name))
    catalog = Programs.catalog(rows)
  }
  function displayName(key) {
    const app = catalog.apps[key]
    return app ? (library ? library.entryName(app) : app.name) : strings.t(key)
  }
  function artwork(key) {
    const app = catalog.apps[key]
    return app ? "" : key
  }
  function fallback(key) {
    const app = catalog.apps[key]
    return !app ? "" : library ? library.iconSource([app.icon, app.id]) : Quickshell.iconPath(app.icon || app.id, "application-x-executable")
  }
  function launch(key) {
    if (key === "programs") { showPrograms(); return }
    if (key === "logoff" || key === "off") {
      owner.close()
      owner.sessionPage = key
      return
    }
    if (key === "clearHistory") {
      hidePrograms()
      historyFile.setText("[]\n")
      return
    }
    const app = catalog.apps[key]
    if (app || Programs.shortcuts.includes(key)) {
      const ids = [key].concat(recentIds.filter(id => id !== key)).slice(0, 6)
      historyFile.setText(JSON.stringify(ids) + "\n")
    }
    if (app && library) library.launch(app.id, library.entryName(app))
    else if (app) app.execute()
    else if (Actions.commands[key]) owner.bar.run(Actions.commands[key])
    owner.close()
  }

  FileView {
    id: historyFile
    path: (Quickshell.env("XDG_STATE_HOME") || Quickshell.env("HOME") + "/.local/state") + "/omarchy/xp-recent.json"
    printErrors: false
    blockAllReads: true
    // This menu is destroyed immediately after a launch.
    blockWrites: true
    atomicWrites: true
  }
  Connections {
    target: popup.library ? null : DesktopEntries.applications
    function onValuesChanged() { popup.reloadApps() }
  }
  Connections {
    target: popup.library
    function onAppsChanged() { popup.reloadApps() }
  }

  function keepPrograms() {
    leaveDelay.stop()
    select(0, programs.length - 1)
  }
  function showPrograms(groupIndex) {
    openDelay.stop()
    keepPrograms()
    cascade.visible = true
    cascade.open(groupIndex)
  }
  function hidePrograms() {
    openDelay.stop()
    leaveDelay.stop()
    cascade.visible = false
  }
  function hover(section, index) {
    if (section === 0 && index === programs.length - 1) {
      keepPrograms()
      if (!cascade.visible && !openDelay.running) openDelay.start()
    } else {
      openDelay.stop()
      select(section, index)
      if (cascade.visible && !leaveDelay.running) leaveDelay.start()
    }
  }
  Timer { id: openDelay; interval: 330; onTriggered: popup.showPrograms() }
  Timer { id: leaveDelay; interval: 300; onTriggered: popup.hidePrograms() }

  screen: owner.surface ? owner.surface.screen : null
  visible: owner.menuOpen
  color: "transparent"
  anchors { left: true; top: true; bottom: true; right: true }
  exclusionMode: ExclusionMode.Normal
  exclusiveZone: 0
  WlrLayershell.namespace: "omarchy-xp-start"
  WlrLayershell.layer: WlrLayer.Overlay
  WlrLayershell.keyboardFocus: visible ? WlrKeyboardFocus.OnDemand : WlrKeyboardFocus.None

  MouseArea {
    anchors.fill: parent
    acceptedButtons: Qt.AllButtons
    onPressed: popup.owner.close()
  }
  Component.onCompleted: {
    owner.bar.requestPopout(owner)
    reloadApps()
    card.forceActiveFocus()
  }
  Component.onDestruction: if (owner && owner.bar && owner.bar.activePopout === owner) owner.bar.releasePopout(owner)

  component Label: Text {
    textFormat: Text.PlainText
    font.family: Style.font.family
    font.pixelSize: 11
    verticalAlignment: Text.AlignVCenter
  }
  component Option: Rectangle {
    id: option
    required property int index
    required property string modelData
    required property int section
    readonly property bool lit: popup.columnIndex === section && popup.current === index
    readonly property bool pin: section === 0 && index < 2
    readonly property bool all: modelData === "programs"
    property int side: section === 2 ? 23 : section === 1 ? 24 : all ? 14 : 32
    color: lit ? popup.colors.selection : "transparent"
    width: section === 2 ? title.implicitWidth + 40 : 184
    height: section === 2 ? 30 : section === 1 ? 29 : pin ? 44 : all ? 27 : 36
    Artwork {
      x: option.all ? title.x + title.implicitWidth + 11 : 5
      width: option.side
      anchors.verticalCenter: parent.verticalCenter
      artwork: popup.artwork(option.modelData)
      fallback: artwork ? "" : popup.fallback(option.modelData)
    }
    Label {
      id: title
      x: option.all ? 43 : option.side + 11
      anchors.verticalCenter: parent.verticalCenter
      anchors.verticalCenterOffset: option.pin ? -7 : 0
      text: popup.displayName(option.modelData)
      width: option.section === 2 ? implicitWidth : option.width - x - 3
      elide: Text.ElideRight
      color: option.lit || (option.section === 2) ? "white" : option.section === 0 ? "#101010" : popup.colors.menuInk
      font.bold: option.pin || option.all || (option.section === 1 && option.index < 5)
      font.pixelSize: option.section === 2 ? 12 : 11
    }
    Label {
      visible: option.pin
      x: title.x
      y: 22
      color: option.lit ? "white" : "#737373"
      text: option.pin ? popup.strings.t(option.modelData === "browser" ? "browser.hint" : "mail.hint") : ""
    }
    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      onEntered: popup.hover(option.section, option.index)
      onPositionChanged: popup.hover(option.section, option.index)
      onExited: {
        if (option.all) openDelay.stop()
        if (option.lit && !(option.all && cascade.visible)) popup.select(-1, -1)
      }
      onClicked: popup.launch(option.modelData)
    }
  }
  component Divider: Rectangle {
    height: 1
    width: 176
    anchors.horizontalCenter: parent.horizontalCenter
    gradient: Gradient {
      orientation: Gradient.Horizontal
      GradientStop { position: 0; color: "#006482b2" }
      GradientStop { position: 0.5; color: "#a36482b2" }
      GradientStop { position: 1; color: "#006482b2" }
    }
  }
  Rectangle {
    id: card
    width: 384
    height: 450
    anchors.left: parent.left
    anchors.bottom: parent.bottom
    transformOrigin: Item.BottomLeft
    scale: Math.min(1, popup.height / height, popup.width / width)
    color: popup.colors.menuBorder
    RectangularShadow {
      anchors.fill: parent
      z: -1
      color: "#66000000"
      blur: 7
      radius: 7
      offset: Qt.vector2d(3, 3)
    }
    MouseArea { anchors.fill: parent }
    radius: 7
    focus: true
    Keys.onPressed: event => {
      const key = event.key
      openDelay.stop()
      leaveDelay.stop()
      if (cascade.visible) cascade.navigate(event)
      else if (key === Qt.Key_Escape) popup.owner.close()
      else if (key === Qt.Key_F1) popup.launch("about")
      else if (key === Qt.Key_Right && popup.columnIndex === 0 && popup.current === popup.programs.length - 1) popup.showPrograms()
      else if (key === Qt.Key_Return || key === Qt.Key_Enter || key === Qt.Key_Space) {
        if (popup.current >= 0) popup.launch(popup.entries[popup.columnIndex][popup.current])
      } else if (key === Qt.Key_Left || key === Qt.Key_Right || key === Qt.Key_Tab || key === Qt.Key_Backtab) {
        const c = (popup.columnIndex + (key === Qt.Key_Left || key === Qt.Key_Backtab ? 2 : 1)) % 3
        popup.select(c, Math.max(0, Math.min(popup.current, popup.entries[c].length - 1)))
      } else if (key === Qt.Key_Down || key === Qt.Key_Up) {
        const c = Math.max(0,popup.columnIndex)
        const n = popup.entries[c].length
        const next = popup.current < 0 ? (key === Qt.Key_Up ? n-1 : 0) : (popup.current + (key === Qt.Key_Up ? -1 : 1) + n) % n
        popup.select(c, next)
      } else return
      event.accepted = true
    }
    Rectangle {
      x: 1; y: 1
      width: parent.width - 2
      height: 70
      radius: 7
      gradient: Gradient {
        GradientStop { position: 0; color: popup.colors.menuTop }
        GradientStop { position: 0.05; color: Qt.lighter(popup.colors.menuMid, 1.07) }
        GradientStop { position: 0.19; color: popup.colors.menuMid }
        GradientStop { position: 0.83; color: popup.colors.menuBottom }
        GradientStop { position: 1; color: popup.colors.menuMid }
      }
      Rectangle {
        x: 8; y: 7
        width: 48; height: 48
        radius: 4
        color: "white"
        border.color: account.containsMouse ? "#ffa200" : popup.colors.menuSide
        Image {
          anchors.fill: parent
          anchors.margins: 2
          source: Screen.devicePixelRatio === 1 ? "art/account.png" : "art/user.png"
          mipmap: Screen.devicePixelRatio !== 1
        }
      }
      Label {
        x: 65; y: 18
        height: 24
        color: "white"
        font.pixelSize: 16
        font.bold: true
        style: Text.Raised
        styleColor: Qt.darker(popup.colors.menuMid, 1.4)
        width: parent.width - x - 8
        elide: Text.ElideRight
        text: popup.userName
      }
      MouseArea {
        id: account
        width: parent.width; height: 61
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        Accessible.name: popup.strings.t("aboutOmarchy")
        Accessible.role: Accessible.Button
        Accessible.onPressAction: popup.launch("about")
        onEntered: popup.hidePrograms()
        onClicked: popup.launch("about")
      }
    }
    Rectangle { x: 2; y: 64; width: 190; height: 345; color: "white" }
    Rectangle { x: 192; y: 64; width: 190; height: 345; color: popup.colors.menuSide; border.color: Qt.darker(popup.colors.menuSide, 1.09) }
    Rectangle {
      x: 2; y: 62; width: 380; height: 2
      gradient: Gradient {
        orientation: Gradient.Horizontal
        GradientStop { position: 0; color: "#eaf4ff" }
        GradientStop { position: 0.48; color: "#ff8800" }
        GradientStop { position: 1; color: "#e0eefe" }
      }
    }
    Column {
      x: 5; y: 69
      Repeater {
        model: popup.programs
        delegate: Column {
          required property int index
          required property string modelData
          Item { width: 184; height: index === 2 || index === 8 ? 5 : 0; Divider { visible: parent.height > 0; y: 2 } }
          Option { index: parent.index; modelData: parent.modelData; section: 0 }
        }
      }
    }
    Column {
      x: 195; y: 70
      Repeater {
        model: popup.places
        delegate: Column {
          required property int index
          required property string modelData
          Item { width: 184; height: index === 5 || index === 8 ? 7 : 0; Divider { visible: parent.height > 0; y: 3 } }
          Option { index: parent.index; modelData: parent.modelData; section: 1 }
        }
      }
    }
    Rectangle {
      y: 409
      width: parent.width
      height: 41
      gradient: Gradient {
        GradientStop { position: 0; color: popup.colors.menuBottom }
        GradientStop { position: 0.07; color: Qt.darker(popup.colors.menuBottom, 1.03) }
        GradientStop { position: 0.91; color: popup.colors.menuMid }
        GradientStop { position: 1; color: Qt.darker(popup.colors.menuMid, 1.15) }
      }
      Row {
        anchors.right: parent.right
        anchors.rightMargin: 6
        anchors.verticalCenter: parent.verticalCenter
        spacing: 4
        Repeater { model: popup.footer; delegate: Option { section: 2 } }
      }
    }
    ProgramMenu {
      id: cascade
      visible: false
      host: popup
      x: Math.max(0, Math.min(187, popup.width / Math.max(0.01, card.scale) - width))
      y: 406 - height
      availableHeight: 406
    }
  }
}
