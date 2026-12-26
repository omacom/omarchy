import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons

// Icons standing on the desktop, under every window: shell.json's
// desktop.icons names which, in order, down the side desktop.side says. With
// none named, as Omarchy comes, there is nothing here at all. The pictures are
// the icon set's own (skin-<name>), so an icon a set doesn't draw is left out.
Item {
  id: root

  property var shell: null
  property var manifest: null

  readonly property string iconFolder: Quickshell.env("HOME") + "/.local/state/omarchy/current/icons"
  readonly property var config: shell && shell.shellConfig && Util.isPlainObject(shell.shellConfig.desktop) ? shell.shellConfig.desktop : ({})
  // With desktop.list, { title, footer, font }, they are lines of text instead,
  // as a disk's directory was.
  readonly property var list: Util.isPlainObject(config.list) ? config.list : null
  readonly property bool onRight: String(config.side || "left") === "right"

  readonly property var known: ({
    computer: { label: Commons.I18n.t("desktopIcons.computer"), run: "omarchy-launch-about" },
    disk: { label: Commons.I18n.t("desktopIcons.disk"), run: "xdg-open /" },
    home: { label: Commons.I18n.t("desktopIcons.home"), run: "xdg-open \"$HOME\"" },
    documents: { label: Commons.I18n.t("desktopIcons.documents"), run: "xdg-open \"$(xdg-user-dir DOCUMENTS)\"" },
    network: { label: Commons.I18n.t("desktopIcons.network"), panel: "omarchy.network" },
    terminal: { label: Commons.I18n.t("desktopIcons.terminal"), run: "omarchy-launch-terminal" },
    browser: { label: Commons.I18n.t("desktopIcons.browser"), run: "omarchy-launch-browser" },
    settings: { label: Commons.I18n.t("desktopIcons.settings"), panel: "omarchy.menu", payload: { menu: "setup" } },
    trash: { label: Commons.I18n.t("desktopIcons.trash"), run: "mkdir -p \"$HOME/.local/share/Trash/files\" && xdg-open \"$HOME/.local/share/Trash/files\"" }
  })
  // Each is a name from the list above, or { id, label } to call it something else.
  readonly property var icons: (Array.isArray(config.icons) ? config.icons : [])
    .map(function(icon) { return Util.isPlainObject(icon) ? icon : { id: icon } })
    .filter(function(icon) { return root.known[icon.id] !== undefined })
    .map(function(icon) { return { id: icon.id, label: String(icon.label || root.known[icon.id].label) } })

  function open(id) {
    var target = known[id]
    if (target.panel) shell.toggle(target.panel, JSON.stringify(target.payload || {}))
    else Util.execDetached(target.run)
  }

  // The icon set drawn last, so a new one's pictures are read again.
  property int revision: 0
  FileView {
    path: Quickshell.env("HOME") + "/.local/state/omarchy/current/icons.revision"
    watchChanges: true
    printErrors: false
    onFileChanged: { reload(); root.revision++ }
  }

  Variants {
    model: root.icons.length > 0 ? Quickshell.screens : []

    PanelWindow {
      id: panel

      required property var modelData
      property string selected: ""

      screen: modelData
      color: "transparent"
      // Beside the bar and the dock, and claiming no room of its own.
      exclusionMode: ExclusionMode.Normal
      exclusiveZone: 0
      // Only as wide as the column, and no input beside the icons, so the rest
      // of the desktop keeps its own double-clicks.
      anchors { top: true; bottom: true; left: !root.onRight; right: root.onRight }
      implicitWidth: column.width + Style.space(16) + Style.bar.frame
      WlrLayershell.namespace: "omarchy-desktop-icons"
      WlrLayershell.layer: WlrLayer.Bottom
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      mask: Region { item: column }
      readonly property Item column: root.list ? listing : grid

      function inset(item) {
        var gap = Style.space(8) + Style.bar.frame
        return root.onRight ? width - item.width - gap : gap
      }

      Column {
        id: listing

        // At the foot of the screen, clear of the notifications.
        x: panel.inset(this)
        y: panel.height - height - Style.space(12) - Style.bar.frame
        visible: root.list !== null

        Line { text: root.list ? String(root.list.title || "") : ""; reversed: true }

        Repeater {
          model: root.list ? root.icons : []

          Line {
            required property var modelData
            text: modelData.label
            reversed: panel.selected === modelData.id

            MouseArea {
              anchors.fill: parent
              onPressed: panel.selected = parent.modelData.id
              onDoubleClicked: {
                panel.selected = ""
                root.open(parent.modelData.id)
              }
            }
          }
        }

        Line { text: root.list ? String(root.list.footer || "") : "" }
      }

      component Line: Rectangle {
        property alias text: words.text
        property bool reversed: false

        visible: text !== ""
        width: words.width + Style.space(8)
        height: words.height + Style.space(8)
        color: reversed ? Commons.Color.bar.background : "transparent"

        Text {
          id: words
          anchors.centerIn: parent
          textFormat: Text.PlainText
          color: parent.reversed ? Commons.Color.background : Commons.Color.bar.background
          font.family: root.list && root.list.font || Style.font.family
          font.pixelSize: Math.round(Style.font.body * 1.5)
        }
      }

      Grid {
        id: grid

        x: panel.inset(this)
        y: Style.space(12) + Style.bar.frame
        visible: !root.list
        flow: Grid.TopToBottom
        rows: Math.max(1, Math.floor((panel.height - 2 * y) / Style.space(84)))
        layoutDirection: root.onRight ? Qt.RightToLeft : Qt.LeftToRight

        Repeater {
          model: root.list ? [] : root.icons

          Item {
            id: icon

            required property var modelData
            readonly property bool lit: panel.selected === modelData.id

            width: Style.desktopIconWidth
            height: Style.space(84)
            visible: picture.status !== Image.Error

            Image {
              id: picture
              anchors.horizontalCenter: parent.horizontalCenter
              y: Style.space(4)
              width: Style.space(44)
              height: width
              sourceSize: Qt.size(width * 2, height * 2)
              source: Util.fileUrl(root.iconFolder + "/skin-" + icon.modelData.id + ".svg") + "?r=" + root.revision
              opacity: icon.lit ? 0.6 : 1
            }

            Rectangle {
              anchors.centerIn: label
              width: label.contentWidth + Style.space(6)
              height: label.contentHeight + 2
              color: icon.lit ? Commons.Color.menu.selectedBackground : "transparent"
            }

            Text {
              id: label
              anchors.top: picture.bottom
              anchors.topMargin: Style.space(4)
              width: parent.width
              horizontalAlignment: Text.AlignHCenter
              textFormat: Text.PlainText
              text: icon.modelData.label
              color: icon.lit ? Commons.Color.menu.selectedText : "white"
              style: icon.lit ? Text.Normal : Text.Raised
              styleColor: "#80000000"
              font.family: Style.font.family
              font.pixelSize: Style.font.body
              elide: Text.ElideRight
            }

            MouseArea {
              anchors.fill: parent
              onPressed: panel.selected = icon.modelData.id
              onDoubleClicked: {
                panel.selected = ""
                root.open(icon.modelData.id)
              }
            }
          }
        }
      }
    }
  }
}
