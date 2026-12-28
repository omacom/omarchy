import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Icons standing on the desktop, under every window: down the side shell.json's
// desktop.side says, and those desktop.icons names, or all of them. With no
// side, as Omarchy comes, there is nothing here at all. With desktop.list,
// { title, footer }, they are lines of text, as a disk's directory was.
Item {
  id: root

  property var shell: null
  property var manifest: null

  readonly property var config: shell && shell.shellConfig && Util.isPlainObject(shell.shellConfig.desktop) ? shell.shellConfig.desktop : ({})
  readonly property var appLibrary: shell ? shell.appLibrary : null
  readonly property string side: String(config.side || "off")
  readonly property bool onRight: side === "right"
  readonly property var list: Util.isPlainObject(config.list) ? config.list : null

  // Each is drawn by the icon set, or by the system's own icons where it has none.
  readonly property var known: ({
    computer: { label: Commons.I18n.t("desktopIcons.computer"), icon: "computer", run: "omarchy-launch-about" },
    disk: { label: Commons.I18n.t("desktopIcons.disk"), icon: "drive-harddisk", run: "xdg-open /" },
    home: { label: Commons.I18n.t("desktopIcons.home"), icon: "user-home", run: "xdg-open \"$HOME\"" },
    documents: { label: Commons.I18n.t("desktopIcons.documents"), icon: "folder-documents", run: "xdg-open \"$(xdg-user-dir DOCUMENTS)\"" },
    network: { label: Commons.I18n.t("desktopIcons.network"), icon: "network-workgroup", panel: "omarchy.network", menu: "setup.network" },
    terminal: { label: Commons.I18n.t("desktopIcons.terminal"), icon: "omarchy-terminal", run: "omarchy-launch-terminal" },
    browser: { label: Commons.I18n.t("desktopIcons.browser"), icon: "omarchy-browser", run: "omarchy-launch-browser" },
    settings: { label: Commons.I18n.t("desktopIcons.settings"), icon: "preferences-system", menu: "setup" },
    trash: { label: Commons.I18n.t("desktopIcons.trash"), icon: "user-trash", run: "trash=\"${XDG_DATA_HOME:-$HOME/.local/share}/Trash/files\"; mkdir -p \"$trash\" && xdg-open \"$trash\"" }
  })
  // Each is a name from the list above, or { id, label } to call it something else.
  readonly property var icons: side !== "left" && side !== "right" ? [] : (Array.isArray(config.icons) ? config.icons : Object.keys(known))
    .map(function(icon) { return Util.isPlainObject(icon) ? icon : { id: icon } })
    .filter(function(icon) { return root.known[icon.id] !== undefined })
    .map(function(icon) { return { id: icon.id, label: String(icon.label || root.known[icon.id].label) } })
  readonly property bool hasHomeIcon: icons.some(function(icon) { return icon.id === "home" })
  // Classic right-aligned desktops anchor Trash in the bottom-right corner.
  readonly property bool wantsPinnedTrash: !root.list && root.onRight && icons.some(function(icon) { return icon.id === "trash" })
  readonly property var trashIcon: wantsPinnedTrash ? icons.find(function(icon) { return icon.id === "trash" }) : null
  readonly property var nonTrashIcons: wantsPinnedTrash ? icons.filter(function(icon) { return icon.id !== "trash" }) : icons

  // As wide as the longest name needs, since many languages have one that
  // doesn't fit beside the usual width. Past the limit a name is cut short.
  readonly property real tileWidth: {
    var font = labelMetrics.font // measured again when a theme changes it
    var longest = 0
    for (var i = 0; i < icons.length; i++) longest = Math.max(longest, labelMetrics.advanceWidth(icons[i].label))
    return Math.max(Style.space(100), Math.min(Style.space(160), Math.ceil(longest) + Style.space(14)))
  }

  FontMetrics {
    id: labelMetrics
    font.family: Style.font.family
    font.pixelSize: Style.font.body
  }

  function open(id) {
    if (id === "disk" && !root.hasHomeIcon) {
      Util.execDetached(known.home.run)
      return
    }
    var target = known[id]
    if (target.run) Util.execDetached(target.run)
    else if (!target.panel || !shell.toggle(target.panel, "{}")) shell.toggle("omarchy.menu", JSON.stringify({ menu: target.menu }))
  }

  component IconTile: Item {
    id: tile

    required property var iconData
    required property string selectedId
    signal selectedRequested(string id)
    signal activated(string id)

    readonly property bool lit: selectedId === iconData.id

    width: root.tileWidth
    height: Style.space(92)

    Image {
      anchors.horizontalCenter: parent.horizontalCenter
      y: Style.space(4)
      width: Style.space(56)
      height: width
      sourceSize: Qt.size(width * 2, height * 2)
      source: root.appLibrary ? root.appLibrary.iconSource(root.known[tile.iconData.id].icon) : ""
      opacity: mouse.pressed ? 0.7 : 1
      scale: mouse.containsMouse && Style.cornerRadius > 0 ? 1.06 : 1

      Behavior on scale { NumberAnimation { duration: Style.duration(140); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }
    }

    // On a plate of the theme's own background, so it reads on any wallpaper.
    CornerRectangle {
      anchors.centerIn: label
      width: label.contentWidth + Style.space(12)
      height: label.contentHeight + Style.space(4)
      radius: Style.cornerRadius
      color: tile.lit ? Commons.Color.accent : Util.alpha(Commons.Color.background, mouse.containsMouse ? 0.9 : 0.75)

      Behavior on color { ColorAnimation { duration: Style.duration(120); easing.type: Easing.InOutQuad } }
    }

    Text {
      id: label
      anchors.bottom: parent.bottom
      anchors.bottomMargin: Style.space(3)
      x: Style.space(6)
      width: parent.width - 2 * x
      horizontalAlignment: Text.AlignHCenter
      textFormat: Text.PlainText
      text: tile.iconData.label
      color: tile.lit ? Commons.Color.background : Commons.Color.foreground
      font.family: Style.font.family
      font.pixelSize: Style.font.body
      elide: Text.ElideRight
    }

    MouseArea {
      id: mouse
      anchors.fill: parent
      hoverEnabled: true
      onPressed: tile.selectedRequested(tile.iconData.id)
      onDoubleClicked: tile.activated(tile.iconData.id)
    }
  }

  Variants {
    model: root.icons.length > 0 ? Quickshell.screens : []

    PanelWindow {
      id: panel

      required property var modelData
      property string selected: ""
      readonly property int rowPitch: Style.space(92) + Style.space(10)
      readonly property int maxRows: Math.max(1, Math.floor((panel.height - 2 * Style.space(16) + Style.space(10)) / rowPitch))
      // Pin Trash only when a column fits at least two rows, so it never overlaps a top icon.
      readonly property bool pinTrash: root.wantsPinnedTrash && maxRows >= 2
      readonly property bool hasPlaceholder: pinTrash && root.nonTrashIcons.length >= maxRows
      readonly property var gridIcons: {
        if (!pinTrash) return root.icons
        // Reserve only the bottom-right slot (row maxRows - 1 of column 0),
        // keeping every other column at full height.
        if (!hasPlaceholder) return root.nonTrashIcons
        return root.nonTrashIcons.slice(0, maxRows - 1).concat([null], root.nonTrashIcons.slice(maxRows - 1))
      }

      screen: modelData
      color: "transparent"
      // Beside the bar and the dock, and claiming no room of its own.
      exclusionMode: ExclusionMode.Normal
      exclusiveZone: 0
      // Only as wide as the icons, and no input beside them, so the rest of the
      // desktop keeps its own double-clicks. The last column can be a short one.
      anchors { top: true; bottom: true; left: !root.onRight; right: root.onRight }
      // qmllint disable unresolved-type
      margins { top: Style.bar.frame; bottom: Style.bar.frame; left: Style.bar.frame; right: Style.bar.frame }
      // qmllint enable unresolved-type
      implicitWidth: (root.list ? listing.width : Math.max(grid.width, panel.pinTrash ? root.tileWidth : 0)) + Style.space(24)
      WlrLayershell.namespace: "omarchy-desktop-icons"
      WlrLayershell.layer: WlrLayer.Bottom
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      mask: Region {
        item: root.list ? listing : fullColumns
        Region { item: root.list || !panel.hasPlaceholder ? null : firstColumn }
        Region { item: root.list ? null : lastColumn }
        Region { item: panel.pinTrash ? trashTile : null }
      }

      function open(id) {
        selected = ""
        root.open(id)
      }

      Item {
        id: firstColumn
        x: grid.x + grid.width - width
        y: grid.y
        width: panel.hasPlaceholder ? root.tileWidth : 0
        height: Math.max(0, (panel.maxRows - 1) * panel.rowPitch - grid.rowSpacing)
      }

      Item {
        id: fullColumns
        readonly property int count: Math.max(0, Math.floor(panel.gridIcons.length / grid.rows) - (panel.hasPlaceholder ? 1 : 0))
        x: grid.x + (root.onRight ? grid.width - width - (panel.hasPlaceholder ? root.tileWidth : 0) : 0)
        y: grid.y
        width: count * root.tileWidth
        height: grid.height
      }

      Item {
        id: lastColumn
        readonly property int count: panel.gridIcons.length % grid.rows
        x: root.onRight ? grid.x : grid.x + fullColumns.width
        y: grid.y
        width: count > 0 ? root.tileWidth : 0
        height: count * panel.rowPitch
      }

      Rectangle {
        id: listing

        // At the foot of the screen, clear of the notifications.
        x: Style.space(12)
        y: panel.height - height - Style.space(16)
        width: lines.width + Style.space(12)
        height: lines.height + Style.space(8)
        visible: !!root.list
        color: Util.alpha(Commons.Color.background, 0.75)

        Column {
          id: lines
          anchors.centerIn: parent

          Repeater {
            model: root.list ? [{ label: String(root.list.title || "") }].concat(root.icons, { label: String(root.list.footer || "") }) : []

            Rectangle {
              id: line

              required property var modelData
              required property int index
              readonly property bool lit: index === 0 || !!modelData.id && panel.selected === modelData.id

              visible: modelData.label !== ""
              width: words.width + Style.space(8)
              height: words.height + Style.space(6)
              color: lit ? Commons.Color.foreground : "transparent"

              Text {
                id: words
                anchors.centerIn: parent
                textFormat: Text.PlainText
                text: line.modelData.label
                color: line.lit ? Commons.Color.background : Commons.Color.foreground
                font.family: Style.font.family
                font.pixelSize: Math.round(Style.font.body * 1.5)
              }

              MouseArea {
                anchors.fill: parent
                enabled: !!line.modelData.id
                onPressed: panel.selected = line.modelData.id
                onDoubleClicked: panel.open(line.modelData.id)
              }
            }
          }
        }
      }

      Grid {
        id: grid

        visible: !root.list
        x: Style.space(12)
        y: Style.space(16)
        flow: Grid.TopToBottom
        rowSpacing: Style.space(10)
        rows: panel.maxRows
        layoutDirection: root.onRight ? Qt.RightToLeft : Qt.LeftToRight

        Repeater {
          model: root.list ? [] : panel.gridIcons

          Item {
            id: cell
            required property var modelData
            width: root.tileWidth
            height: Style.space(92)

            IconTile {
              visible: !!cell.modelData
              iconData: cell.modelData || ({ id: "trash", label: "" })
              selectedId: panel.selected
              onSelectedRequested: function(id) { panel.selected = id }
              onActivated: function(id) { panel.open(id) }
            }
          }
        }
      }

      IconTile {
        id: trashTile
        visible: panel.pinTrash
        x: panel.width - width - Style.space(12)
        y: panel.height - height - Style.space(16)
        iconData: root.trashIcon || ({ id: "trash", label: "" })
        selectedId: panel.selected
        onSelectedRequested: function(id) { panel.selected = id }
        onActivated: function(id) { panel.open(id) }
      }
    }
  }
}
