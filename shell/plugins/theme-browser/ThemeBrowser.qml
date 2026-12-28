import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "ThemeBrowserModel.js" as ThemeBrowserModel

// The themes on themes.omarchy.org: a wall of previews, with the selected one
// larger beside it. Enter installs it, or switches to it when it's here.
Item {
  id: root

  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  property var shell: null
  property var manifest: null

  property bool opened: false
  property var themes: []
  property var installed: []
  property string mode: "all"
  property string sort: "trending"
  property bool failed: false

  // The theme being installed or switched to, and why the last one wasn't.
  property string busy: ""
  property string error: ""

  readonly property var modes: ["all", "dark", "light"]
  readonly property var sorts: ["trending", "newest", "stars"]
  readonly property var visibleThemes: ThemeBrowserModel.visible(themes, searchInput.text, mode, sort)
  readonly property var current: visibleThemes[grid.currentIndex] || null
  readonly property bool inUse: !!current && current.name === String(activeTheme.text || "").trim()
  readonly property bool isInstalled: !!current && installed.indexOf(current.name) !== -1

  readonly property color background: Commons.Color.menu.background
  readonly property color foreground: Commons.Color.menu.text
  readonly property color accent: Commons.Color.menu.selectedText
  readonly property string fontFamily: Style.font.menuFamily

  // {"search": "dune"} opens it on what was typed in the theme picker.
  function open(payload) {
    var args = {}
    try { args = JSON.parse(payload || "{}") || {} } catch (e) {}
    searchInput.text = String(args.search || "")
    mode = "all"
    error = ""
    opened = true
    showFirst()
    catalogProc.running = true
    installedProc.running = true
    searchInput.forceActiveFocus()
  }

  function close() {
    opened = false
  }

  function dismiss() {
    if (shell) shell.hide("omarchy.theme-browser")
    else close()
  }

  function showFirst() {
    grid.currentIndex = 0
    grid.positionViewAtBeginning()
  }

  function move(by) {
    grid.currentIndex = Math.max(0, Math.min(visibleThemes.length - 1, grid.currentIndex + by))
  }

  function apply() {
    if (!current || inUse || busy) return
    busy = current.name
    error = ""
    applyProc.command = [omarchyPath + "/bin/" + (isInstalled ? "omarchy-theme-set" : "omarchy-theme-install"), busy]
    applyProc.running = true
  }

  function openPage() {
    if (!current) return
    Quickshell.execDetached([omarchyPath + "/bin/omarchy-launch-browser", "https://themes.omarchy.org/themes/" + current.name])
    dismiss()
  }

  function loadCatalog(text) {
    var next = []
    try { next = JSON.parse(text) } catch (e) {}
    failed = next.length === 0 && themes.length === 0
    // The same list again would put the grid back at its top.
    if (next.length > 0 && JSON.stringify(next) !== JSON.stringify(themes)) themes = next
  }

  function sortLabel(value) {
    if (value === "newest") return I18n.t("themeBrowser.newest")
    if (value === "stars") return I18n.t("themeBrowser.stars")
    return I18n.t("themeBrowser.trending")
  }

  function modeLabel(value) {
    if (value === "dark") return I18n.t("themeBrowser.dark")
    if (value === "light") return I18n.t("themeBrowser.light")
    return I18n.t("themeBrowser.all")
  }

  function next(values, value) {
    return values[(values.indexOf(value) + 1) % values.length]
  }

  onModeChanged: showFirst()
  onSortChanged: showFirst()
  onCurrentChanged: error = ""

  WatchedFile {
    id: activeTheme
    path: Quickshell.env("HOME") + "/.local/state/omarchy/current/theme.name"
  }

  Process {
    id: catalogProc
    command: [root.omarchyPath + "/bin/omarchy-theme-catalog"]
    stdout: StdioCollector { onStreamFinished: root.loadCatalog(text) }
  }

  Process {
    id: installedProc
    command: [root.omarchyPath + "/bin/omarchy-theme-list", "--folders"]
    stdout: StdioCollector { onStreamFinished: root.installed = text.trim().split("\n") }
  }

  Process {
    id: applyProc
    environment: ({ GIT_TERMINAL_PROMPT: "0" })
    stdout: StdioCollector { id: applyOutput; waitForEnd: true }
    onExited: function(exitCode) {
      var reason = /^Error: (.+)$/m.exec(applyOutput.text)
      if (exitCode !== 0) root.error = reason ? reason[1] : I18n.t("themeBrowser.applyFailed")
      root.busy = ""
      installedProc.running = true
    }
  }

  OverlayWindow {
    id: panel
    shown: root.opened
    WlrLayershell.namespace: "omarchy-theme-browser"

    Rectangle {
      anchors.fill: parent
      color: Commons.Color.menu.scrim
    }

    MouseArea {
      anchors.fill: parent
      onClicked: root.dismiss()
    }

    BorderSurface {
      id: card
      anchors.centerIn: parent
      width: Math.round(parent.width * 0.86)
      height: Math.round(parent.height * 0.86)
      radius: Style.cornerRadius
      color: root.background
      borderSpec: Border.surfaceSpec("menu", "border", Commons.Color.menu.border, Math.max(1, Style.space(2)))
      padding: Style.spacing.panelPadding
      LayoutMirroring.enabled: I18n.rightToLeft
      LayoutMirroring.childrenInherit: true

      MouseArea { anchors.fill: parent }

      Item {
        id: keyCatcher

        Keys.onPressed: function(event) {
          var control = event.modifiers & Qt.ControlModifier
          event.accepted = true

          if (event.key === Qt.Key_Escape) {
            if (searchInput.text) searchInput.text = ""
            else root.dismiss()
          } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) root.apply()
          else if (Util.editsFilter(event, searchInput.text)) searchInput.text = Util.editedFilter(event, searchInput.text)
          else if (Util.readingKey(event) === Qt.Key_Left) root.move(-1)
          else if (Util.readingKey(event) === Qt.Key_Right) root.move(1)
          else if (event.key === Qt.Key_Up) root.move(-grid.columns)
          else if (event.key === Qt.Key_Down) root.move(grid.columns)
          else if (event.key === Qt.Key_PageUp) root.move(-grid.columns * grid.rows)
          else if (event.key === Qt.Key_PageDown) root.move(grid.columns * grid.rows)
          else if (event.key === Qt.Key_Home) root.move(-root.themes.length)
          else if (event.key === Qt.Key_End) root.move(root.themes.length)
          else if (event.key === Qt.Key_Tab) root.mode = root.next(root.modes, root.mode)
          else if (event.key === Qt.Key_S && control) root.sort = root.next(root.sorts, root.sort)
          else if (event.key === Qt.Key_O && control) root.openPage()
          else event.accepted = false
        }
      }

      Item {
        id: header
        anchors { top: parent.top; left: parent.left; right: parent.right }
        anchors.topMargin: card.contentTopInset
        anchors.leftMargin: card.contentLeftInset
        anchors.rightMargin: card.contentRightInset
        height: Math.max(searchInput.height, filters.height)

        Text {
          id: searchGlyph
          textFormat: Text.PlainText
          anchors.left: parent.left
          anchors.verticalCenter: parent.verticalCenter
          text: "\uf002"
          color: root.foreground
          opacity: 0.6
          font.family: root.fontFamily
          font.pixelSize: Style.font.title
        }

        FilterInput {
          id: searchInput
          keyHandler: keyCatcher
          anchors.left: searchGlyph.right
          anchors.leftMargin: Style.spacing.xl
          anchors.right: filters.left
          anchors.rightMargin: Style.spacing.xl
          anchors.verticalCenter: parent.verticalCenter
          color: root.foreground
          font.family: root.fontFamily
          font.pixelSize: Style.font.title
          onTextChanged: root.showFirst()
        }

        Text {
          textFormat: Text.PlainText
          anchors.fill: searchInput
          verticalAlignment: Text.AlignVCenter
          visible: !searchInput.text && !searchInput.preeditText
          text: root.themes.length > 0
            ? I18n.tn("themeBrowser.search", root.themes.length).arg(I18n.formatNumber(root.themes.length)) : ""
          color: root.foreground
          opacity: 0.5
          font: searchInput.font
          elide: Text.ElideRight
        }

        Row {
          id: filters
          anchors.right: parent.right
          anchors.verticalCenter: parent.verticalCenter
          spacing: Style.spacing.huge

          ButtonGroup {
            focusable: false
            foreground: root.foreground
            accent: root.accent
            background: root.background
            fontFamily: root.fontFamily
            value: root.mode
            options: root.modes.map(function(value) {
              return { value: value, label: root.modeLabel(value), tooltip: "Tab" }
            })
            onChanged: function(value) { root.mode = value }
          }

          ButtonGroup {
            focusable: false
            foreground: root.foreground
            accent: root.accent
            background: root.background
            fontFamily: root.fontFamily
            value: root.sort
            options: root.sorts.map(function(value) {
              return { value: value, label: root.sortLabel(value), tooltip: "Ctrl+S" }
            })
            onChanged: function(value) { root.sort = value }
          }
        }
      }

      GridView {
        id: grid

        readonly property int columns: Math.max(2, Math.round(width / Style.space(300)))
        readonly property int rows: Math.max(1, Math.floor(height / cellHeight))
        readonly property int gap: Style.spacing.xl
        readonly property int labelHeight: Style.font.body + Style.font.bodySmall + Style.spacing.xl * 2

        anchors.top: header.bottom
        anchors.topMargin: Style.spacing.huge
        anchors.bottom: parent.bottom
        anchors.bottomMargin: card.contentBottomInset
        anchors.left: header.left
        anchors.right: detail.left
        anchors.rightMargin: Style.spacing.huge
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        cellWidth: Math.floor(width / columns)
        cellHeight: Math.round((cellWidth - gap) * 9 / 16) + labelHeight + gap
        // Two rows either side, so a scroll meets previews that are here.
        cacheBuffer: cellHeight * 2
        highlightMoveDuration: Style.duration(120)
        model: root.visibleThemes

        delegate: Item {
          id: tile
          required property int index
          required property var modelData
          readonly property bool selected: GridView.isCurrentItem

          width: grid.cellWidth
          height: grid.cellHeight

          Rectangle {
            anchors.fill: parent
            anchors.margins: grid.gap / 2
            radius: Style.cornerRadius
            color: tile.selected ? Commons.Color.menu.selectedBackground : "transparent"

            Preview {
              id: tilePreview
              theme: tile.modelData
              size: 480
              width: parent.width
              border.width: tile.selected ? Math.max(1, Style.space(2)) : 0
            }

            Column {
              anchors.top: tilePreview.bottom
              anchors.topMargin: Style.spacing.md
              anchors.left: parent.left
              anchors.right: parent.right
              anchors.leftMargin: Style.spacing.lg
              anchors.rightMargin: Style.spacing.lg

              Line {
                text: (root.installed.indexOf(tile.modelData.name) !== -1 ? "\uf00c  " : "") + tile.modelData.title
                color: tile.selected ? root.accent : root.foreground
                font.bold: true
              }

              Line {
                text: tile.modelData.artist
                opacity: 0.6
                font.pixelSize: Style.font.bodySmall
              }
            }
          }

          MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: grid.currentIndex = tile.index
            onDoubleClicked: root.apply()
          }
        }
      }

      Text {
        textFormat: Text.PlainText
        anchors.centerIn: grid
        visible: root.visibleThemes.length === 0
        text: root.failed ? I18n.t("themeBrowser.unreachable")
          : root.themes.length === 0 ? I18n.t("themeBrowser.loading") : I18n.t("common.noMatches")
        color: root.foreground
        opacity: 0.7
        font.family: root.fontFamily
        font.pixelSize: Style.font.title
      }

      Column {
        id: detail
        anchors.top: grid.top
        anchors.topMargin: grid.gap / 2
        anchors.right: header.right
        width: Math.round(card.width * 0.3)
        spacing: Style.spacing.xl
        visible: root.current !== null

        Preview {
          theme: root.current
          size: 1200
          width: parent.width
        }

        Column {
          width: parent.width
          spacing: Style.spacing.xs

          Line {
            text: root.current ? root.current.title : ""
            font.pixelSize: Style.font.display
            font.bold: true
          }

          Line {
            text: root.current ? I18n.t("themeBrowser.byArtist").arg(root.current.artist) : ""
            opacity: 0.6
          }

          Line {
            text: root.current ? "\uf005  " + I18n.formatNumber(root.current.stars) + "     \uf019  " + I18n.formatNumber(root.current.installs) : ""
            opacity: 0.6
          }

          Line {
            visible: text !== ""
            text: root.current ? root.current.tags.join("  ·  ") : ""
            opacity: 0.6
            font.pixelSize: Style.font.bodySmall
          }
        }

        Button {
          width: parent.width
          bordered: true
          selected: !root.inUse
          foreground: root.foreground
          accent: root.accent
          fontFamily: root.fontFamily
          fontSize: Style.font.subtitle
          verticalPadding: Style.spacing.xl
          iconText: root.busy ? "\uf110" : root.inUse ? "\uf00c" : ""
          iconSpinning: root.busy !== ""
          text: root.busy && root.installed.indexOf(root.busy) === -1 ? I18n.t("themeBrowser.installing")
            : root.inUse ? I18n.t("themeBrowser.inUse")
            : root.isInstalled ? I18n.t("themeBrowser.use") : I18n.t("themeBrowser.install")
          onClicked: root.apply()
        }

        Button {
          width: parent.width
          bordered: true
          foreground: root.foreground
          accent: root.accent
          fontFamily: root.fontFamily
          text: I18n.t("themeBrowser.page")
          tooltipText: "Ctrl+O" // i18n: ignore
          onClicked: root.openPage()
        }

        Line {
          visible: root.error !== ""
          text: root.error
          color: Commons.Color.urgent
          wrapMode: Text.Wrap
        }
      }
    }
  }

  component Line: Text {
    textFormat: Text.PlainText
    width: parent.width
    horizontalAlignment: Text.AlignLeft
    color: root.foreground
    font.family: root.fontFamily
    font.pixelSize: Style.font.body
    elide: Text.ElideRight
  }

  component Preview: Rectangle {
    property var theme: null
    property int size: 480

    height: Math.round(width * 9 / 16)
    color: theme ? theme.background : "transparent"
    border.color: root.accent

    Image {
      anchors.fill: parent
      anchors.margins: parent.border.width
      source: parent.theme && root.opened ? parent.theme.preview + "/" + parent.size + ".webp" : ""
      fillMode: Image.PreserveAspectCrop
      asynchronous: true
    }
  }
}
