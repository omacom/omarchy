import QtQuick
import Quickshell
import Quickshell.Hyprland
import qs.Ui
import qs.Commons
import "xpstart/Actions.js" as Actions
import "xpstart" as XP

BarWidget {
  id: root
  moduleName: "omarchy.xp-start"
  readonly property var surface: root.QsWindow.window
  readonly property bool flushLeft: true
  readonly property bool opened: menuOpen
  readonly property bool marksOwnPanel: true
  property bool menuOpen: false
  property string sessionPage: ""
  property var desktopGroups: ({})
  visible: !vertical
  implicitWidth: launch.visible ? launch.x + launch.width : start.width
  implicitHeight: barSize

  function close() {
    menuOpen = false
    sessionPage = ""
  }
  function toggleMenu() {
    sessionPage = ""
    menuOpen = !menuOpen
  }
  Translations { id: stringsCatalog; directory: Qt.resolvedUrl("xpstart/i18n") }
  OpenWindows {
    id: windows
    window: root.surface
  }
  function minimize(w) {
    if (w && !w.minimized && windows.target(w))
      bar.run("omarchy-hyprland-window-minimize " + w.address)
  }
  function showDesktop() {
    const ws = windows.workspaceId
    if (ws < 1) return
    const batch = desktopGroups[ws] || []
    const restore = windows.windows.filter(w => w.minimized && batch.includes(w.address))
    const next = Object.assign({}, desktopGroups)
    if (restore.length) {
      delete next[ws]
      restore.forEach(w => windows.bringForward(w))
    } else {
      const here = windows.windows.filter(w => !w.minimized && windows.target(w) && w.workspaceId === ws && !w.pinned)
      next[ws] = here.map(w => w.address)
      here.forEach(w => minimize(w))
    }
    desktopGroups = next
  }
  LazyLoader {
    active: !!root.bar && !!root.surface
    component: ShellIpc {
      target: "omarchy.xp-start"
      function toggle(): void {
        const peers = root.bar.moduleWidgets(root.moduleName)
        const current = peers.find(item => item.surface?.screen?.name === Hyprland.focusedMonitor?.name)
        const widget = current || root
        widget.toggleMenu()
      }
      function dismiss(): void { root.broadcast("close") }
    }
  }
  WidgetButton {
    id: start
    width: 102
    height: parent.height
    bar: root.bar
    hasVisualContent: true
    labelVisible: false
    onPressed: button => {
      if (button === Qt.RightButton) { root.close(); root.bar.run("omarchy-menu summon root") }
      else root.toggleMenu()
    }
    readonly property bool down: root.menuOpen || heldButtons !== 0
    readonly property bool hot: tooltipHovered && !down
    onHotChanged: {
      ripple.stop()
      strip.frame = 0
      if (hot && !Style.reduceMotion) ripple.start()
    }
    Image {
      anchors.fill: parent
      visible: !start.hot
      source: start.down ? "xpstart/art/pressed.png" : "xpstart/art/start.png"
      mipmap: true
    }
    Item {
      anchors.fill: parent
      clip: true
      visible: start.hot
      Image {
        id: strip
        property int frame: 0
        x: -frame * parent.width
        width: parent.width * 12
        height: parent.height
        source: "xpstart/art/wave.png"
        mipmap: true
        NumberAnimation on frame {
          id: ripple
          running: false
          from: 0
          to: 11
          duration: Style.duration(285)
          easing.type: Easing.Bezier
          easing.bezierCurve: Style.easeOut
          onFinished: strip.frame = 0
        }
      }
    }
  }
  Row {
    id: launch
    visible: root.surface && root.surface.width >= 680
    x: start.width + 5; height: root.height; spacing: 2
    component Grip: Item {
      width: 7; height: launch.height
      Rectangle { x: 2; y: 5; width: 1; height: parent.height-10; color: "#70000000" }
      Rectangle { x: 3; y: 5; width: 1; height: parent.height-10; color: "#72ffffff" }
    }
    Grip {}
    Repeater {
      model: ["show-desktop", "browser", "folder"]
      delegate: WidgetButton {
        required property string modelData
        bar: root.bar
        width: 23; height: launch.height
        hasVisualContent: true; labelVisible: false
        tooltipText: stringsCatalog.t(modelData)
        onPressed: {
          root.close()
          if (modelData === "show-desktop") root.showDesktop()
          else root.bar.run(Actions.commands[modelData])
        }
        Rectangle {
          anchors.centerIn: parent; width: 23; height: 23; radius: 2
          border.color: parent.heldButtons ? "#55000000" : "#6affffff"
          visible: parent.tooltipHovered || parent.heldButtons !== 0
          color: parent.heldButtons ? "#33000000" : "#24ffffff"
        }
        XP.Artwork { width: 18; anchors.centerIn: parent; artwork: parent.modelData }
      }
    }
    Grip {}
  }
  LazyLoader {
    active: !!root.sessionPage
    component: XP.SessionDialog { owner: root; strings: stringsCatalog }
  }
  LazyLoader {
    active: root.menuOpen
    component: XP.StartMenu { owner: root; strings: stringsCatalog }
  }
}
