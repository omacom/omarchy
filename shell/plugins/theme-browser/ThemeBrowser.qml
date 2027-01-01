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
  property bool superOnly: false
  readonly property bool hasSuperthemes: themes.some(theme => theme.supertheme === true)
  property bool failed: false

  // The theme last installed or switched to, and why that failed if it did.
  property string target: ""
  property string error: ""

  // How much of its download is here, from 0 to 1, and in megabytes of size,
  // which is 0 when it isn't known.
  property real progress: 0
  property real megabytes: 0
  property int size: 0

  readonly property var modes: [
    { value: "all", label: I18n.t("themeBrowser.all"), tooltip: "Tab" },
    { value: "dark", label: I18n.t("themeBrowser.dark"), tooltip: "Tab" },
    { value: "light", label: I18n.t("themeBrowser.light"), tooltip: "Tab" }
  ]
  readonly property var sorts: [
    { value: "trending", label: I18n.t("themeBrowser.trending"), tooltip: "Ctrl+S" },
    { value: "newest", label: I18n.t("themeBrowser.newest"), tooltip: "Ctrl+S" },
    { value: "stars", label: I18n.t("themeBrowser.stars"), tooltip: "Ctrl+S" }
  ]
  readonly property var visibleThemes: ThemeBrowserModel.visible(themes, searchInput.text, mode, sort, superOnly)
  readonly property var current: visibleThemes[grid.currentIndex] || null
  readonly property bool inUse: !!current && current.name === String(activeTheme.text || "").trim()
  readonly property bool isTarget: !!current && current.name === target
  readonly property bool busy: isTarget && applyProc.running
  readonly property bool isInstalled: !!current && installed.indexOf(current.name) !== -1

  readonly property color background: Commons.Color.menu.background
  readonly property color foreground: Commons.Color.menu.text
  readonly property color accent: Commons.Color.menu.selectedText
  readonly property string fontFamily: Style.font.menuFamily

  function open(payload) {
    searchInput.text = ""
    mode = "all"
    superOnly = false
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
    if (!current || inUse || applyProc.running) return
    target = current.name
    error = ""
    progress = 0
    megabytes = 0
    size = 0
    applyProc.command = [omarchyPath + "/bin/" + (isInstalled ? "omarchy-theme-set" : "omarchy-theme-install"), target]
    applyProc.running = true
  }

  // "Downloading 30 MB", when omarchy-theme-fetch could tell, and then git's
  // "Receiving objects:  40% (14/35), 12.06 MiB | 6.09 MiB/s".
  function readProgress(line) {
    var total = /^Downloading (\d+) MB$/m.exec(line)
    if (total) size = Number(total[1])

    var received = /^Receiving objects: +(\d+)%[^,]*(?:, ([\d.]+) ([KMG])iB)?/m.exec(line)
    if (!received) return
    if (received[2]) megabytes = Math.min(size, received[2] * { K: 1 / 1024, M: 1, G: 1024 }[received[3]])
    progress = size > 0 && received[1] !== "100" ? megabytes / size : received[1] / 100
  }

  function installingLabel() {
    var label = I18n.t("themeBrowser.installing")
    if (progress === 0 || progress === 1) return label
    return label + "  " + (size > 0
      ? I18n.formatNumber(megabytes, 0) + " / " + I18n.formatNumber(size) + " MB"
      : I18n.formatNumber(Math.round(progress * 100)) + "%")
  }

  // Days as the site gives them, whatever the time zone here.
  function formatDay(day) {
    return new Date(day.slice(0, 10) + "T00:00").toLocaleDateString(Qt.locale(I18n.formatLocale), Locale.ShortFormat)
  }

  function facts(theme) {
    return [
      { label: I18n.t("themeBrowser.starCount"), value: I18n.formatNumber(theme.stars) },
      { label: I18n.t("themeBrowser.installs"), value: I18n.formatNumber(theme.installs) },
      { label: I18n.t("themeBrowser.wallpapers"),
        value: I18n.formatNumber(theme.wallpapers) + " · " + I18n.formatNumber(Math.max(1, Math.round(theme.bytes / 1048576))) + " MB" },
      { label: I18n.t("themeBrowser.updated"), value: formatDay(theme.updated) },
      { label: I18n.t("themeBrowser.listed"), value: formatDay(theme.added) },
      { label: I18n.t("themeBrowser.license"), value: theme.license || "–" }
    ]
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

  function next(options, value) {
    var index = options.findIndex(function(option) { return option.value === value })
    return options[(index + 1) % options.length].value
  }

  onHasSuperthemesChanged: if (!hasSuperthemes) superOnly = false
  onSuperOnlyChanged: showFirst()
  onModeChanged: showFirst()
  onSortChanged: showFirst()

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
    stderr: SplitParser {
      splitMarker: "\r"
      onRead: function(line) { root.readProgress(line) }
    }
    onExited: function(exitCode) {
      if (exitCode === 0) {
        root.dismiss()
        return
      }

      var reason = /^Error: (.+)$/m.exec(applyOutput.text)
      root.error = reason ? reason[1] : I18n.t("themeBrowser.applyFailed")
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
          else if (event.key === Qt.Key_T && control && root.hasSuperthemes) root.superOnly = !root.superOnly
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
        // Leave room to type even when the translated filter labels are long.
        readonly property bool stackFilters: superButton.visible && width < filters.width + superButton.width + Style.space(200)
        readonly property int searchHeight: Math.max(searchInput.height, superButton.visible ? superButton.height : 0, stackFilters ? 0 : filters.height)
        height: searchHeight + (stackFilters ? Style.spacing.lg + filters.height : 0)

        Text {
          id: searchGlyph
          textFormat: Text.PlainText
          anchors.left: parent.left
          anchors.verticalCenter: searchInput.verticalCenter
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
          anchors.right: superButton.visible ? superButton.left : filters.left
          anchors.rightMargin: Style.spacing.xl
          y: (header.searchHeight - height) / 2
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

        Button {
          id: superButton
          anchors.right: header.stackFilters ? parent.right : filters.left
          anchors.rightMargin: header.stackFilters ? 0 : Style.spacing.huge
          y: (header.searchHeight - height) / 2
          visible: root.hasSuperthemes
          selected: root.superOnly
          bordered: true
          foreground: root.foreground
          accent: root.accent
          background: root.background
          fontFamily: root.fontFamily
          iconText: "\uf0e7"
          iconSize: Style.font.body
          text: I18n.t("themeBrowser.super")
          tooltipText: I18n.t("themeBrowser.superOnly") + "  Ctrl+T"
          onClicked: root.superOnly = !root.superOnly
        }

        Row {
          id: filters
          anchors.right: parent.right
          anchors.bottom: parent.bottom
          spacing: Style.spacing.huge

          ButtonGroup {
            focusable: false
            foreground: root.foreground
            accent: root.accent
            background: root.background
            fontFamily: root.fontFamily
            value: root.mode
            options: root.modes
            onChanged: function(value) { root.mode = value }
          }

          ButtonGroup {
            focusable: false
            foreground: root.foreground
            accent: root.accent
            background: root.background
            fontFamily: root.fontFamily
            value: root.sort
            options: root.sorts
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

              Progress {
                visible: applyProc.running && root.target === tile.modelData.name
                height: Style.space(6)
              }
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

      // Scrolls where a small screen has no room for all of it.
      Flickable {
        id: detail
        anchors.top: grid.top
        anchors.topMargin: grid.gap / 2
        anchors.bottom: grid.bottom
        anchors.right: header.right
        width: Math.round(card.width * 0.3)
        contentHeight: details.height
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        visible: root.current !== null

        Column {
          id: details
          width: parent.width
          spacing: Style.spacing.xl

          Preview {
            theme: root.current
            size: 1200
            showLabel: true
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
          }

          Row {
            width: parent.width
            spacing: Style.spacing.lg

            Button {
              id: applyButton
              width: parent.width - pageButton.width - parent.spacing
              bordered: true
              selected: !root.inUse
              foreground: root.foreground
              accent: root.accent
              fontFamily: root.fontFamily
              fontSize: Style.font.subtitle
              iconSize: Style.font.subtitle
              verticalPadding: Style.spacing.xl
              iconText: root.busy && root.progress % 1 === 0 ? "\uf110" : root.inUse ? "\uf00c" : ""
              iconSpinning: root.busy
              text: root.busy && !root.isInstalled ? root.installingLabel()
                : root.inUse ? I18n.t("themeBrowser.inUse")
                : root.isInstalled ? I18n.t("themeBrowser.use") : I18n.t("themeBrowser.install")
              onClicked: root.apply()

              Progress {
                visible: root.busy
                height: parent.height
                opacity: 0.25
              }
            }

            Button {
              id: pageButton
              height: applyButton.height
              bordered: true
              foreground: root.foreground
              accent: root.accent
              fontFamily: root.fontFamily
              iconText: "\uf08e"
              tooltipText: I18n.t("themeBrowser.page") + "  Ctrl+O"
              onClicked: root.openPage()
            }
          }

          Line {
            visible: root.isTarget && root.error !== ""
            text: root.error
            color: Commons.Color.urgent
            wrapMode: Text.Wrap
          }

          Line {
            visible: text !== ""
            text: root.current ? root.current.description || "" : ""
            wrapMode: Text.Wrap
            maximumLineCount: 3
            font.pixelSize: Style.font.bodySmall
          }

          Grid {
            id: factGrid
            width: parent.width
            columns: 3
            rowSpacing: Style.spacing.xl

            Repeater {
              model: root.current ? root.facts(root.current) : []

              Column {
                required property var modelData
                width: factGrid.width / factGrid.columns

                Line {
                  text: parent.modelData.label
                  opacity: 0.6
                  font.pixelSize: Style.font.bodySmall
                }

                Line { text: parent.modelData.value }
              }
            }
          }

          Row {
            id: swatches
            width: parent.width

            Repeater {
              model: ["background", "foreground", "accent", "red", "yellow", "green", "cyan", "blue", "magenta"]

              Rectangle {
                required property string modelData
                width: swatches.width / 9
                height: Style.space(28)
                color: root.current ? root.current.colors[modelData] : "transparent"
              }
            }
          }

          Line {
            visible: text !== ""
            text: root.current ? root.current.tags.join("  ·  ") : ""
            opacity: 0.6
            font.pixelSize: Style.font.bodySmall
          }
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

  component Progress: Rectangle {
    anchors.left: parent.left
    anchors.bottom: parent.bottom
    width: parent.width * root.progress
    radius: Math.min(parent.radius, height / 2)
    color: root.accent

    Behavior on width {
      enabled: applyProc.running
      NumberAnimation {
        duration: Style.duration(250)
        easing.type: Easing.Bezier
        easing.bezierCurve: Style.easeOut
      }
    }
  }

  component Preview: Rectangle {
    id: preview
    property bool showLabel: false
    property var theme: null
    property int size: 480

    height: Math.round(width * 9 / 16)
    color: theme ? theme.colors.background : "transparent"
    border.color: root.accent

    Image {
      anchors.fill: parent
      anchors.margins: parent.border.width
      source: parent.theme && root.opened ? parent.theme.preview + "/" + parent.size + ".webp" : ""
      fillMode: Image.PreserveAspectCrop
      asynchronous: true
    }

    Rectangle {
      visible: preview.theme?.supertheme === true
      anchors { left: parent.left; top: parent.top; margins: Style.spacing.lg }
      color: root.foreground
      radius: Style.cornerRadius
      width: Math.min(preview.width - Style.spacing.lg * 2, badge.implicitWidth + Style.spacing.lg * 2)
      height: badge.implicitHeight + Style.spacing.sm * 2

      Text {
        id: badge
        anchors.centerIn: parent
        textFormat: Text.PlainText
        width: parent.width - Style.spacing.lg * 2
        elide: Text.ElideRight
        text: preview.showLabel ? "\uf0e7  " + I18n.t("themeBrowser.supertheme") : "\uf0e7"
        font.family: root.fontFamily
        font.pixelSize: Style.font.body
        font.bold: true
        color: Qt.alpha(root.background, 1)
      }
    }
  }
}
