import QtQuick
import Quickshell
import Quickshell.Hyprland
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// A menu bar, as on a computer that keeps one along the top of the screen: the
// system's menu, the focused app's, and what can be done with its windows.
// Every entry does what it says, so there are none for what only the app
// itself knows about.
//   app - "start" names the app beside the system's menu, "end" leaves it out,
//         for a layout with omarchy.active-window at the other end.
BarWidget {
  id: root
  moduleName: "omarchy.menu-bar"

  readonly property var monitor: {
    var window = root.QsWindow.window
    return window && window.screen ? Hyprland.monitorFor(window.screen) : Hyprland.focusedMonitor
  }
  readonly property var active: {
    for (var i = 0; i < open.windows.length; i++)
      if (!open.windows[i].minimized && open.windows[i].toplevel.activated) return open.windows[i]
    return null
  }
  readonly property var entry: active ? DesktopEntries.heuristicLookup(active.appId) : null
  readonly property string appName: entry ? entry.name : active ? active.appId : Commons.I18n.t("menuBar.desktop")
  readonly property bool namesApp: String(setting("app", "start")) !== "end"

  // The menu that is down, by its place in the bar, or -1. With one down the
  // pointer opens the next by moving to it.
  property int openMenu: -1
  readonly property bool marksOwnPanel: true

  // PopupCard's, when a click lands elsewhere or another popup opens.
  function close() {
    root.openMenu = -1
  }

  function send(mods, key) {
    // Once the menu is gone and the window has its focus back.
    shortcut.command = "o.send_shortcut(\"" + mods + "\", \"" + key + "\")"
    shortcut.restart()
  }

  function run(command) {
    if (root.bar) root.bar.run(command)
  }

  // A copy of this widget may not summon the menu itself, and asks for it.
  function omarchyMenu(menu) {
    var shell = root.bar ? root.bar.shell : null
    var payload = JSON.stringify({ menu: menu })
    if (!shell || typeof shell.summon !== "function" || !shell.summon("omarchy.menu", payload))
      root.run("omarchy-shell shell summon omarchy.menu " + Util.shellQuote(payload))
  }

  function onWindow(action) {
    if (root.active) Hyprland.dispatch(action.replace("%", open.target(root.active)))
  }

  function folder(kind) {
    return function() { root.run("xdg-open \"$(xdg-user-dir " + kind + ")\"") }
  }

  // On every workspace, not only the windows listed here.
  function closeApp() {
    if (!root.active) return
    var appId = root.active.appId
    var windows = Hyprland.toplevels.values.map(function(window) { return window.wayland })
      .filter(function(toplevel) { return toplevel && toplevel.appId === appId })
    for (var i = 0; i < windows.length; i++) windows[i].close()
  }

  // { title, items: [{ text, run, enabled, checked } or null for a line] }
  readonly property var menus: {
    var t = Commons.I18n.t
    var has = !!root.active
    var out = [{ mark: true, title: "\ue900", items: [
      { text: t("menuBar.about"), run: function() { root.run("omarchy-launch-about") } },
      null,
      { text: t("menuBar.omarchyMenu"), run: function() { root.omarchyMenu("root") } },
      { text: t("menuBar.settings"), run: function() { root.omarchyMenu("setup") } },
      null,
      { text: t("menuBar.lock"), run: function() { root.run("omarchy-system-lock") } },
      { text: t("menuBar.sleep"), run: function() { root.run("omarchy-system suspend") } },
      { text: t("menuBar.restart"), run: function() { root.run("omarchy-system reboot") } },
      { text: t("menuBar.shutDown"), run: function() { root.run("omarchy-system shutdown") } },
      { text: t("menuBar.logOut"), run: function() { root.run("omarchy-system logout") } }
    ] }]

    if (root.namesApp) out.push({ title: root.appName, bold: true, items: [
      { text: t("menuBar.minimize"), enabled: has, run: function() { root.run("omarchy-hyprland-window-minimize " + Util.shellQuote(root.active.address)) } },
      null,
      { text: t("menuBar.quit").arg(root.appName), enabled: has, run: root.closeApp }
    ] })

    out.push({ title: t("menuBar.file"), items: [
      { text: t("menuBar.newWindow"), enabled: !!root.entry, run: function() { root.entry.execute() } },
      { text: t("menuBar.newTerminal"), run: function() { root.run("xdg-terminal-exec") } },
      null,
      { text: t("menuBar.closeWindow"), enabled: has, run: function() { root.active.toplevel.close() } }
    ] })
    out.push({ title: t("menuBar.edit"), items: [
      { text: t("menuBar.undo"), enabled: has, run: function() { root.send("CTRL", "Z") } },
      null,
      { text: t("menuBar.cut"), enabled: has, run: function() { root.send("CTRL", "X") } },
      { text: t("menuBar.copy"), enabled: has, run: function() { shortcut.command = "o.universal_copy"; shortcut.restart() } },
      { text: t("menuBar.paste"), enabled: has, run: function() { shortcut.command = "o.universal_paste"; shortcut.restart() } },
      { text: t("menuBar.selectAll"), enabled: has, run: function() { root.send("CTRL", "A") } }
    ] })
    out.push({ title: t("menuBar.go"), items: [
      { text: t("menuBar.home"), run: function() { root.run("xdg-open \"$HOME\"") } },
      { text: t("menuBar.documents"), run: root.folder("DOCUMENTS") },
      { text: t("menuBar.downloads"), run: root.folder("DOWNLOAD") },
      { text: t("menuBar.pictures"), run: root.folder("PICTURES") }
    ] })
    out.push({ title: t("menuBar.window"), items: [
      { text: t("menuBar.minimize"), enabled: has, run: function() { root.run("omarchy-hyprland-window-minimize " + Util.shellQuote(root.active.address)) } },
      { text: t("menuBar.zoom"), enabled: has, run: function() { root.onWindow("hl.dsp.window.fullscreen({ mode = \"maximized\", action = \"toggle\", % })") } }
    ].concat(open.windows.length > 0 ? [null] : [], open.windows.map(function(window) {
      return { text: window.title, checked: window === root.active, run: function() { open.bringForward(window) } }
    })) })
    return out
  }

  visible: !vertical
  implicitWidth: visible ? row.implicitWidth : 0
  implicitHeight: barSize

  OpenWindows {
    id: open
    workspaceId: root.monitor && root.monitor.activeWorkspace ? root.monitor.activeWorkspace.id : -1
  }

  Timer {
    id: shortcut
    property string command: ""
    interval: 120
    onTriggered: Hyprland.dispatch(command)
  }

  Row {
    id: row

    Repeater {
      model: root.menus.length

      Rectangle {
        id: heading

        required property int index
        readonly property var menu: root.menus[index] || ({ title: "", items: [] })
        readonly property bool down: root.openMenu === index

        width: title.implicitWidth + Style.space(18)
        height: root.barSize
        color: down ? Commons.Color.menu.selectedBackground : "transparent"

        Text {
          id: title
          anchors.centerIn: parent
          textFormat: Text.PlainText
          text: heading.menu.title
          color: heading.down ? Commons.Color.menu.selectedText : Commons.Color.bar.text
          font.family: heading.menu.mark ? "omarchy" : Style.font.family
          font.pixelSize: heading.menu.mark ? Style.font.icon : Style.font.body
          font.bold: !!heading.menu.bold
        }

        MouseArea {
          anchors.fill: parent
          hoverEnabled: true
          onClicked: root.openMenu = heading.down ? -1 : heading.index
          // The one that is down goes first, or it takes the next one's grab and
          // place as the open popup with it.
          onEntered: {
            if (root.openMenu < 0 || heading.down) return
            root.openMenu = -1
            root.openMenu = heading.index
          }
        }

        PopupCard {
          id: popup
          anchorItem: heading
          owner: root
          bar: root.bar
          open: heading.down
          margin: 0
          padding: Style.space(3)
          contentWidth: Math.max(Style.space(170), column.naturalWidth + padding * 2 + Border.left(borderSpec) + Border.right(borderSpec))
          contentHeight: fittedContentHeight(column.implicitHeight)

          Flickable {
            id: scroller
            anchors.fill: parent
            contentHeight: column.implicitHeight
            clip: true
            interactive: contentHeight > height
            boundsBehavior: Flickable.StopAtBounds

            WheelScroll { flickable: scroller }

            Column {
              id: column
              readonly property real naturalWidth: {
                var most = 0
                for (var i = 0; i < children.length; i++) most = Math.max(most, children[i].contentWidth || 0)
                return Math.min(most, Style.space(360))
              }
              width: parent.width

              Repeater {
                model: heading.down ? heading.menu.items : []

                Item {
                  id: line

                  required property var modelData
                  readonly property bool usable: !!modelData && modelData.enabled !== false
                  readonly property bool lit: usable && lineMouse.containsMouse
                  readonly property real contentWidth: modelData ? text.implicitWidth + Style.space(40) : 0

                  width: column.width
                  height: modelData ? Style.spacing.popupRowHeight - Style.space(6) : Style.space(9)

                  PanelSeparator {
                    visible: !line.modelData
                    anchors.verticalCenter: parent.verticalCenter
                    foreground: Commons.Color.popups.text
                    strength: 0.35
                  }

                  Rectangle {
                    anchors.fill: parent
                    visible: line.lit
                    color: Commons.Color.menu.selectedBackground
                  }

                  Text {
                    anchors.verticalCenter: parent.verticalCenter
                    x: Style.space(5)
                    visible: !!line.modelData && !!line.modelData.checked
                    textFormat: Text.PlainText
                    text: "✓"
                    color: text.color
                    font: text.font
                  }

                  Text {
                    id: text
                    anchors.verticalCenter: parent.verticalCenter
                    x: Style.space(20)
                    width: Math.min(implicitWidth, line.width - x - Style.space(8))
                    textFormat: Text.PlainText
                    text: line.modelData ? line.modelData.text : ""
                    color: line.lit ? Commons.Color.menu.selectedText : Commons.Color.popups.text
                    opacity: line.usable ? 1 : 0.45
                    font.family: Style.font.family
                    font.pixelSize: Style.font.body
                    elide: Text.ElideRight
                  }

                  MouseArea {
                    id: lineMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    enabled: line.usable
                    onClicked: {
                      var chosen = line.modelData
                      root.openMenu = -1
                      chosen.run()
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}
