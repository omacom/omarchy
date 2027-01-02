import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// A menu bar, as on a computer that keeps one along the top of the screen: the
// system's menu, the focused app's, and what can be done with its windows.
// Every entry does what it says, so there are none for what only the app
// itself knows about.
//   app - "end" leaves the app's own menu out, for a layout that names it at the
//         other end with omarchy.active-window
//   mark - "accent" tints the system menu mark in the theme's accent color
BarWidget {
  id: root
  moduleName: "omarchy.menu-bar"

  readonly property var active: {
    // A dialog's menu is that of the window it belongs to.
    var toplevel = ToplevelManager.activeToplevel
    while (toplevel && toplevel.parent) toplevel = toplevel.parent
    for (var i = 0; i < open.windows.length; i++)
      if (!open.windows[i].minimized && open.windows[i].toplevel === toplevel) return open.windows[i]
    return null
  }
  readonly property var entry: active ? DesktopEntries.heuristicLookup(active.appId) : null
  readonly property string appName: entry ? entry.name : active ? active.appId : Commons.I18n.t("menuBar.desktop")

  // One Omarchy mark is enough: with the Omarchy menu on the bar too, it has
  // what the system's menu does.
  readonly property bool systemMenu: {
    var layout = bar && bar.layoutConfig ? bar.layoutConfig : ({})
    return !Object.values(layout).some(section => Array.isArray(section) && section.some(entry => (entry && entry.id || entry) === "omarchy.menu"))
  }

  // The menu that is down, by its place in the bar, or -1. With one down the
  // pointer opens the next by moving to it.
  property int openMenu: -1
  readonly property bool marksOwnPanel: true

  Connections {
    target: root.bar
    function onPositionChanged() { root.close() }
  }

  // Setup can turn suspend off.
  property bool canSleep: true
  onOpenMenuChanged: if (openMenu === 0 && systemMenu) sleepCheck.running = true

  // PopupCard's, when a click lands elsewhere or another popup opens.
  function close() {
    root.openMenu = -1
  }

  // Once the menu is gone, to the window it was opened over, which can be a
  // dialog of the active one.
  function send(command) {
    return function() {
      var window = Hyprland.toplevels.values.find(window => window.wayland && window.wayland === ToplevelManager.activeToplevel)
      if (!window) return
      shortcut.command = "o.in_window('0x" + String(window.address).replace(/^0x/, "") + "', " + command + ")"
      shortcut.restart()
    }
  }

  function minimize() {
    root.run("omarchy-hyprland-window-minimize " + Util.shellQuote(root.active.address))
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

  // As the dock launches it. A copy of this widget has no app library.
  function newWindow() {
    var library = root.bar && root.bar.shell ? root.bar.shell.appLibrary : null
    if (library) library.launch(root.entry.id, root.entry.name)
    else root.entry.execute()
  }

  function folder(kind) {
    return function() { root.run("xdg-open \"$(xdg-user-dir " + kind + ")\"") }
  }

  // On every workspace, not only the windows listed here.
  function closeApp() {
    if (!root.active) return
    var appId = root.active.appId
    if (!appId) {
      root.active.toplevel.close()
      return
    }
    var windows = Hyprland.toplevels.values.map(function(window) { return window.wayland })
      .filter(function(toplevel) { return toplevel && toplevel.appId === appId })
    for (var i = 0; i < windows.length; i++) windows[i].close()
  }

  // { title, items: [{ text, run, enabled, checked } or null for a line] }
  readonly property var menus: {
    var t = Commons.I18n.t
    var has = !!root.active
    // A terminal has no undo, cut or select all to send a shortcut for.
    var edits = has && !(root.entry && root.entry.categories.indexOf("TerminalEmulator") >= 0)
    var out = !root.systemMenu ? [] : [{ mark: true, title: "\ue900", items: [
      { text: t("menuBar.about"), run: function() { root.run("omarchy-launch-about") } },
      null,
      { text: t("menuBar.applications"), run: function() { root.omarchyMenu("apps") } },
      { text: t("menuBar.omarchyMenu"), run: function() { root.omarchyMenu("root") } },
      { text: t("menuBar.settings"), run: function() { root.omarchyMenu("setup") } },
      null,
      { text: t("menuBar.lock"), run: function() { root.run("omarchy-system-lock") } },
      { text: t("menuBar.sleep"), enabled: root.canSleep, run: function() { root.run("omarchy-system suspend") } },
      { text: t("menuBar.restart"), run: function() { root.run("omarchy-system reboot") } },
      { text: t("menuBar.shutDown"), run: function() { root.run("omarchy-system shutdown") } },
      { text: t("menuBar.logOut"), run: function() { root.run("omarchy-system logout") } }
    ] }]

    if (setting("app", "start") !== "end") out.push({ title: root.appName, bold: true, items: [
      { text: t("menuBar.minimize"), enabled: has, run: root.minimize },
      null,
      { text: t("menuBar.quit").arg(root.appName), enabled: has, run: root.closeApp }
    ] })

    out.push({ title: t("menuBar.file"), items: [
      { text: t("menuBar.newWindow"), enabled: !!root.entry, run: root.newWindow },
      { text: t("menuBar.newTerminal"), run: function() { root.run("xdg-terminal-exec") } },
      null,
      { text: t("menuBar.closeWindow"), enabled: has, run: function() { ToplevelManager.activeToplevel.close() } }
    ] })
    out.push({ title: t("menuBar.edit"), items: [
      { text: t("menuBar.undo"), enabled: edits, run: root.send("o.send_app_shortcut('CTRL', 'Z')") },
      null,
      { text: t("menuBar.cut"), enabled: edits, run: root.send("o.send_app_shortcut('CTRL', 'X')") },
      { text: t("menuBar.copy"), enabled: has, run: root.send("o.universal_copy") },
      { text: t("menuBar.paste"), enabled: has, run: root.send("o.universal_paste") },
      { text: t("menuBar.selectAll"), enabled: edits, run: root.send("o.send_app_shortcut('CTRL', 'A')") }
    ] })
    out.push({ title: t("menuBar.go"), items: [
      { text: t("menuBar.home"), run: function() { root.run("xdg-open \"$HOME\"") } },
      { text: t("menuBar.documents"), run: root.folder("DOCUMENTS") },
      { text: t("menuBar.downloads"), run: root.folder("DOWNLOAD") },
      { text: t("menuBar.pictures"), run: root.folder("PICTURES") }
    ] })
    out.push({ title: t("menuBar.window"), items: [
      { text: t("menuBar.minimize"), enabled: has, run: root.minimize },
      { text: t("menuBar.zoom"), enabled: has, run: function() { root.onWindow("hl.dsp.window.fullscreen({ mode = \"maximized\", action = \"toggle\", % })") } }
    ].concat(open.windows.length > 0 ? [null] : [], open.windows.map(function(window) {
      return { window: window, checked: window === root.active, run: function() { open.bringForward(window) } }
    })) })
    return out
  }

  visible: headings.count > 0
  implicitWidth: row.implicitWidth
  implicitHeight: barSize

  OpenWindows {
    id: open
    window: root.QsWindow.window
    // Off beside a notch that leaves its section no room.
    bringsBack: root.enabled && !root.vertical && !(root.bar && root.bar.barHidden)
  }

  Process {
    id: sleepCheck
    command: ["bash", "-c", "! omarchy-toggle-enabled suspend-off && ! omarchy-sleep-disabled"]
    onExited: function(code) { root.canSleep = code === 0 }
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
      id: headings
      // A bar on the side has no room for words, only for the system's mark.
      model: root.vertical ? (root.systemMenu ? 1 : 0) : root.menus.length

      Item {
        id: heading

        required property int index
        readonly property var menu: root.menus[index] || ({ title: "", items: [] })
        readonly property bool down: root.openMenu === index

        width: root.vertical ? root.barSize : title.implicitWidth + Style.space(18)
        height: root.barSize

        BarChip {
          anchors.fill: parent
          anchors.margins: Style.space(2)
          ink: title.color
          lit: heading.down
          hovered: headingMouse.containsMouse
        }

        Text {
          id: title
          anchors.centerIn: parent
          textFormat: Text.PlainText
          text: heading.menu.title
          color: heading.menu.mark && root.setting("mark", "") === "accent"
            ? Commons.Color.accent
            : (root.bar ? root.bar.barForeground : Commons.Color.bar.text)
          font.family: heading.menu.mark ? "omarchy" : Style.font.family
          font.pixelSize: heading.menu.mark ? Style.font.icon : Style.font.body
          font.bold: !!heading.menu.bold
        }

        MouseArea {
          id: headingMouse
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
          alignStart: true
          padding: Style.space(6)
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
                model: popup.visible ? heading.menu.items : []

                Item {
                  id: line

                  required property var modelData
                  readonly property bool usable: !!modelData && modelData.enabled !== false
                  readonly property bool lit: usable && lineMouse.containsMouse
                  readonly property real contentWidth: modelData ? text.implicitWidth + Style.space(40) : 0

                  width: column.width
                  height: modelData ? Style.spacing.popupRowHeight - Style.space(2) : Style.space(9)

                  PanelSeparator {
                    visible: !line.modelData
                    anchors.verticalCenter: parent.verticalCenter
                    foreground: Commons.Color.popups.text
                    strength: 0.35
                  }

                  CornerRectangle {
                    anchors.fill: parent
                    visible: line.lit
                    radius: Style.cornerRadius
                    color: Commons.Color.menu.selectedBackground
                    fillGradient: Commons.Color.menu.selectedBackgroundGradient
                  }

                  Text {
                    anchors.verticalCenter: parent.verticalCenter
                    x: line.LayoutMirroring.enabled ? line.width - width - Style.space(5) : Style.space(5)
                    visible: !!line.modelData && !!line.modelData.checked
                    textFormat: Text.PlainText
                    text: "✓"
                    color: text.color
                    font: text.font
                  }

                  Text {
                    id: text
                    anchors.verticalCenter: parent.verticalCenter
                    x: line.LayoutMirroring.enabled ? line.width - width - Style.space(20) : Style.space(20)
                    width: Math.min(implicitWidth, line.width - Style.space(28))
                    textFormat: Text.PlainText
                    text: !line.modelData ? "" : line.modelData.window ? open.title(line.modelData.window) : line.modelData.text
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
