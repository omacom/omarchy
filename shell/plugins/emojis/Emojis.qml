import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "EmojiSearch.js" as EmojiSearch

Item {
  id: root

  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  property var shell: null
  property var manifest: null

  property bool opened: false
  property string filterText: ""
  property int selectedIndex: 0
  property bool cursorActive: false
  property var emojis: []
  property bool emojisLoaded: false
  property var filteredEmojis: []
  property var favorites: []
  property var favoriteEmojis: []
  property bool favoritesLoaded: false
  property bool favoritesWritable: false
  property bool savingFavorites: false
  property bool pendingDismiss: false
  property var pendingFavorites: []
  property int favoritesLimit: 16
  property string favoritesPath: (Quickshell.env("XDG_STATE_HOME") || (Quickshell.env("HOME") + "/.local/state")) + "/omarchy/emoji-favorites.json"

  readonly property bool showFavorites: root.filterText.trim().length === 0 && root.favoriteEmojis.length > 0
  readonly property int favoriteCount: root.showFavorites ? root.favoriteEmojis.length : 0
  readonly property int totalCount: root.favoriteCount + root.filteredEmojis.length

  // Shares the [menu] surface tokens — themes that style the menu also
  // style emojis. Selected-cell colors composed in the
  // singleton so consumers drop them straight into Rectangle bindings.
  property color background: Commons.Color.menu.background
  property color foreground: Commons.Color.menu.text
  property color border: Commons.Color.menu.border
  property var borderSpec: Border.surfaceSpec("menu", "border", border, Math.max(1, Style.space(2)))
  property color scrim: Commons.Color.menu.scrim
  property color selectedBackground: Commons.Color.menu.selectedBackground
  property color selectedText: Commons.Color.menu.selectedText
  readonly property int cornerRadius: Style.cornerRadius
  property string fontFamily: Style.font.menuFamily
  property int contentMargin: Style.spacing.panelPadding
  property int headerHeight: Math.max(Style.space(34), Style.font.title + Style.spacing.controlPaddingY * 2)
  property int contentSpacing: Style.spacing.md
  property int cardWidth: Math.min(Style.space(400), panel.width - Style.gapsOut * 2)
  property int cardHeight: Math.min(Style.space(500), panel.height - Style.gapsOut * 2)

  property int cellWidth: Math.max(Style.space(44), Style.font.display + Style.spacing.md)
  property int cellHeight: Math.max(Style.space(44), Style.font.display + Style.spacing.md)
  property int columns: Math.max(1, Math.floor((cardWidth - card.contentLeftInset - card.contentRightInset) / cellWidth))

  function open(payloadJson) {
    root.pendingDismiss = false
    root.opened = true
    root.filterText = ""
    root.selectedIndex = 0
    root.cursorActive = true
    root.rebuildDisplay()
    Qt.callLater(function() { keyCatcher.forceActiveFocus() })
  }

  function close() {
    root.opened = false
  }

  function finishDismiss() {
    if (!root.pendingDismiss || root.opened) return
    if (root.pendingFavorites.length > 0 || root.savingFavorites) return
    root.pendingDismiss = false
    if (root.shell && typeof root.shell.hide === "function")
      root.shell.hide((root.manifest && root.manifest.id) || "omarchy.emojis")
  }

  function dismiss() {
    root.opened = false
    if (root.pendingFavorites.length > 0 || root.savingFavorites) {
      root.pendingDismiss = true
      return
    }
    root.pendingDismiss = false
    if (root.shell && typeof root.shell.hide === "function")
      root.shell.hide((root.manifest && root.manifest.id) || "omarchy.emojis")
  }

  function toggle() {
    if (root.opened) root.dismiss()
    else root.open("{}")
  }

  function loadEmojis(raw) {
    root.emojis = EmojiSearch.parseEmojis(raw)
    root.emojisLoaded = true
    if (root.opened) root.rebuildDisplay()
    else root.favoriteEmojis = EmojiSearch.resolveFavorites(root.emojis, root.favorites)
  }

  function loadFavorites(raw) {
    if (root.favoritesLoaded) return
    root.favoritesLoaded = true

    var parsed = EmojiSearch.parseFavorites(raw)
    root.favoritesWritable = parsed.ok

    var pending = root.pendingFavorites
    root.pendingFavorites = []

    var next = parsed.items.slice(0, root.favoritesLimit)
    for (var i = 0; i < pending.length; i++)
      next = EmojiSearch.recordFavorite(next, pending[i], root.favoritesLimit)

    root.favorites = next
    if (pending.length > 0) root.saveFavorites()
    if (root.opened) root.rebuildDisplay()
    else root.favoriteEmojis = EmojiSearch.resolveFavorites(root.emojis, root.favorites)
    root.finishDismiss()
  }

  function handleFavoritesLoadFailed(error) {
    if (error === FileViewError.FileNotFound) {
      root.loadFavorites("")
      return
    }
    if (root.favoritesLoaded) return
    root.favoritesLoaded = true
    root.favoritesWritable = false
    console.warn("emoji-favorites.json load failed:", error)

    var pending = root.pendingFavorites
    root.pendingFavorites = []
    if (pending.length > 0) {
      var next = []
      for (var i = 0; i < pending.length; i++)
        next = EmojiSearch.recordFavorite(next, pending[i], root.favoritesLimit)
      root.favorites = next
      if (root.opened) root.rebuildDisplay()
      else root.favoriteEmojis = EmojiSearch.resolveFavorites(root.emojis, root.favorites)
    }
    root.finishDismiss()
  }

  function saveFavorites() {
    if (!root.favoritesLoaded || !root.favoritesWritable) {
      root.finishDismiss()
      return
    }
    root.savingFavorites = true
    favoritesFile.setText(JSON.stringify(root.favorites.slice(0, root.favoritesLimit)) + "\n")
  }

  function recordFavorite(emoji) {
    if (!emoji) return
    if (!root.favoritesLoaded) {
      root.pendingFavorites = root.pendingFavorites.concat([emoji])
      return
    }
    root.favorites = EmojiSearch.recordFavorite(root.favorites, emoji, root.favoritesLimit)
    root.favoriteEmojis = EmojiSearch.resolveFavorites(root.emojis, root.favorites)
    root.saveFavorites()
  }

  function removeFavoriteAt(favIndex) {
    if (!root.showFavorites || favIndex < 0 || favIndex >= root.favoriteEmojis.length) return
    var item = root.favoriteEmojis[favIndex]
    if (!item || !item.e) return

    var oldFavCount = root.favoriteEmojis.length
    var savedY = resultGrid.contentY
    root.favorites = EmojiSearch.removeFavorite(root.favorites, item.e)
    var nextFavorites = EmojiSearch.resolveFavorites(root.emojis, root.favorites)
    var nextFavCount = nextFavorites.length
    root.favoriteEmojis = nextFavorites
    root.saveFavorites()

    if (nextFavCount === 0) {
      root.selectedIndex = root.selectedIndex >= oldFavCount ? Math.max(0, root.selectedIndex - oldFavCount) : 0
    } else if (root.selectedIndex >= oldFavCount) {
      root.selectedIndex = Math.max(0, root.selectedIndex - 1)
    } else if (root.selectedIndex >= nextFavCount) {
      root.selectedIndex = nextFavCount - 1
    } else if (root.selectedIndex > favIndex) {
      root.selectedIndex = root.selectedIndex - 1
    }

    pointerGate.reset()
    var total = nextFavCount + root.filteredEmojis.length
    if (total === 0) root.selectedIndex = 0
    else if (root.selectedIndex >= total) root.selectedIndex = total - 1
    else if (root.selectedIndex < 0) root.selectedIndex = 0
    root.cursorActive = total > 0

    Qt.callLater(function() {
      if (root.totalCount === 0) return
      Util.clampContentY(resultGrid, savedY)
      root.ensureSelectionVisible()
    })
  }

  function ensureSelectionVisible() {
    if (root.totalCount === 0) return
    if (root.selectedIndex < root.favoriteCount) {
      var row = Math.floor(root.selectedIndex / root.columns)
      if (row === 0 || !resultGrid.headerItem) {
        resultGrid.contentY = resultGrid.originY
        return
      }
      var headerGridY = resultGrid.headerItem.favoritesGridY || 0
      var rowTop = resultGrid.originY + headerGridY + row * root.cellHeight
      var rowBottom = rowTop + root.cellHeight
      if (rowTop < resultGrid.contentY) {
        Util.clampContentY(resultGrid, rowTop)
      } else if (rowBottom > resultGrid.contentY + resultGrid.height) {
        Util.clampContentY(resultGrid, rowBottom - resultGrid.height)
      }
    } else {
      resultGrid.positionViewAtIndex(root.selectedIndex - root.favoriteCount, GridView.Contain)
    }
  }

  function rebuildDisplay(preserveScroll, savedY) {
    pointerGate.reset()
    var favs = EmojiSearch.resolveFavorites(root.emojis, root.favorites)
    var out = EmojiSearch.filterEmojis(root.emojis, root.filterText, 1000)
    root.favoriteEmojis = favs
    root.filteredEmojis = out

    var favCount = root.filterText.trim().length === 0 ? favs.length : 0
    var total = favCount + out.length
    if (total === 0) root.selectedIndex = 0
    else if (root.selectedIndex >= total) root.selectedIndex = total - 1
    else if (root.selectedIndex < 0) root.selectedIndex = 0
    root.cursorActive = total > 0

    Qt.callLater(function() {
      if (root.totalCount === 0) return
      if (preserveScroll && savedY !== undefined) Util.clampContentY(resultGrid, savedY)
      root.ensureSelectionVisible()
    })
  }

  function select(delta) {
    var count = root.totalCount
    if (count === 0) return
    pointerGate.reset()
    if (!cursorActive) {
      cursorActive = true
      selectedIndex = delta < 0 ? count - 1 : 0
    } else {
      selectedIndex = (selectedIndex + delta + count) % count
    }
    root.ensureSelectionVisible()
  }

  function selectRow(delta) {
    var count = root.totalCount
    if (count === 0) return
    pointerGate.reset()
    if (!cursorActive) {
      cursorActive = true
      selectedIndex = delta < 0 ? count - 1 : 0
      root.ensureSelectionVisible()
      return
    }
    selectedIndex = EmojiSearch.moveRow(selectedIndex, delta, root.favoriteCount, root.filteredEmojis.length, root.columns)
    root.ensureSelectionVisible()
  }

  function selectPage(delta) {
    var count = root.totalCount
    if (count === 0) return
    pointerGate.reset()
    if (!cursorActive) {
      cursorActive = true
      selectedIndex = delta < 0 ? count - 1 : 0
      root.ensureSelectionVisible()
      return
    }
    var visibleRows = Math.max(1, Math.floor(resultGrid.height / cellHeight))
    selectedIndex = EmojiSearch.moveRow(selectedIndex, delta * visibleRows, root.favoriteCount, root.filteredEmojis.length, root.columns)
    root.ensureSelectionVisible()
  }

  function setFilter(nextFilter) {
    root.filterText = nextFilter
    root.selectedIndex = 0
    root.cursorActive = true
    root.rebuildDisplay()
  }

  function activateIndex(index) {
    if (index < 0 || index >= root.totalCount) return
    var item = index < root.favoriteCount
      ? root.favoriteEmojis[index]
      : root.filteredEmojis[index - root.favoriteCount]
    if (!item || !item.e) return
    root.applySelected(item.e)
  }

  function applySelected(emoji) {
    if (!emoji) return
    root.recordFavorite(emoji)
    root.dismiss()
    Quickshell.execDetached([root.omarchyPath + "/bin/omarchy-menu-emoji-insert", emoji])
  }

  PointerMoveGate {
    id: pointerGate
    referenceItem: card
  }

  FileView {
    path: root.omarchyPath + "/shell/plugins/emojis/emojis.json"
    onLoaded: root.loadEmojis(text())
  }

  FileView {
    id: favoritesFile
    path: root.favoritesPath
    atomicWrites: true
    printErrors: false
    onLoaded: root.loadFavorites(text())
    onLoadFailed: function(error) { root.handleFavoritesLoadFailed(error) }
    onSaved: {
      root.savingFavorites = false
      root.finishDismiss()
    }
    onSaveFailed: function(error) {
      root.savingFavorites = false
      console.warn("emoji-favorites.json save failed:", error)
      root.finishDismiss()
    }
  }
  OverlayWindow {
    id: panel
    shown: root.opened
    WlrLayershell.namespace: "omarchy-emojis"

    Rectangle {
      anchors.fill: parent
      color: root.scrim
    }

    MouseArea {
      anchors.fill: parent
      onClicked: root.dismiss()
    }

    BorderSurface {
      id: card
      shadowSection: "menu"
      width: root.cardWidth
      height: root.cardHeight
      radius: root.cornerRadius
      anchors.centerIn: parent
      color: root.background
      fillGradient: Commons.Color.menu.backgroundGradient
      texture: Border.texture("menu")
      borderSpec: root.borderSpec
      padding: root.contentMargin

      MouseArea { anchors.fill: parent; onClicked: {} }

      Item {
        id: keyCatcher
        anchors.fill: parent
        focus: true

        Keys.priority: Keys.BeforeItem
        Keys.onPressed: function(event) {
          if (event.key === Qt.Key_Escape) {
            if (root.filterText) root.setFilter("")
            else root.dismiss()
            event.accepted = true
          } else if (Util.editsFilter(event, root.filterText)) {
            root.setFilter(Util.editedFilter(event, root.filterText))
            event.accepted = true
          } else if (event.key === Qt.Key_Delete) {
            if (root.cursorActive && root.showFavorites && root.selectedIndex < root.favoriteCount)
              root.removeFavoriteAt(root.selectedIndex)
            event.accepted = true
          } else if (Util.readingKey(event) === Qt.Key_Left) {
            root.select(-1)
            event.accepted = true
          } else if (Util.readingKey(event) === Qt.Key_Right) {
            root.select(1)
            event.accepted = true
          } else if (event.key === Qt.Key_Up) {
            root.selectRow(-1)
            event.accepted = true
          } else if (event.key === Qt.Key_Down) {
            root.selectRow(1)
            event.accepted = true
          } else if (event.key === Qt.Key_PageUp) {
            root.selectPage(-1)
            event.accepted = true
          } else if (event.key === Qt.Key_PageDown) {
            root.selectPage(1)
            event.accepted = true
          } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
            if (root.cursorActive) root.activateIndex(root.selectedIndex)
            else if (root.totalCount > 0) root.cursorActive = true
            event.accepted = true
          } else if (event.text && event.text.length === 1 && event.text.charCodeAt(0) >= 32 && event.text.charCodeAt(0) !== 127) {
            root.setFilter(root.filterText + event.text)
            event.accepted = true
          }
        }
      }

      Column {
        anchors.fill: parent
        anchors.topMargin: card.contentTopInset
        anchors.rightMargin: card.contentRightInset
        anchors.bottomMargin: card.contentBottomInset
        anchors.leftMargin: card.contentLeftInset
        spacing: root.contentSpacing

        CornerRectangle {
          width: parent.width
          height: root.headerHeight
          radius: root.cornerRadius
          color: "transparent"

          Text {
            textFormat: Text.PlainText
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            text: root.filterText || Commons.I18n.t("emojis.search")
            color: root.foreground
            opacity: root.filterText ? 1 : 0.58
            font.family: root.fontFamily
            font.pixelSize: Style.font.heading
            elide: Text.ElideRight
          }
        }

        Item {
          width: parent.width
          height: parent.height - root.headerHeight - root.contentSpacing

          Component {
            id: favoritesHeaderComponent

            Column {
              property int favoritesGridY: favGrid.y
              width: resultGrid.width
              spacing: Style.spacing.sm
              bottomPadding: Style.spacing.xs

              PanelSectionHeader {
                width: parent.width
                text: Commons.I18n.t("emojis.favorites")
                foreground: root.foreground
                fontFamily: root.fontFamily
              }

              Grid {
                id: favGrid
                width: parent.width
                columns: root.columns
                spacing: 0

                Repeater {
                  model: root.favoriteEmojis

                  delegate: Rectangle {
                    id: favCell
                    required property int index
                    required property var modelData

                    readonly property bool hasCursor: root.cursorActive && index === root.selectedIndex

                    width: root.cellWidth
                    height: root.cellHeight
                    radius: root.cornerRadius
                    color: hasCursor ? root.selectedBackground : "transparent"

                    Text {
                      textFormat: Text.PlainText
                      text: favCell.modelData.e
                      font.family: root.fontFamily
                      font.pixelSize: Style.font.display
                      anchors.centerIn: parent
                      horizontalAlignment: Text.AlignHCenter
                      verticalAlignment: Text.AlignVCenter
                    }

                    MouseArea {
                      id: favMouseArea
                      anchors.fill: parent
                      hoverEnabled: true
                      acceptedButtons: Qt.LeftButton | Qt.RightButton
                      cursorShape: Qt.PointingHandCursor
                      onPositionChanged: function(mouse) {
                        if (!pointerGate.moved(favMouseArea, mouse)) return
                        root.cursorActive = true
                        root.selectedIndex = favCell.index
                      }
                      onClicked: function(mouse) {
                        if (mouse.button === Qt.RightButton) {
                          root.removeFavoriteAt(favCell.index)
                          return
                        }
                        root.cursorActive = true
                        root.selectedIndex = favCell.index
                        root.activateIndex(favCell.index)
                      }
                    }

                    Rectangle {
                      visible: favCell.hasCursor
                      anchors.top: parent.top
                      anchors.right: parent.right
                      anchors.topMargin: Style.space(2)
                      anchors.rightMargin: Style.space(2)
                      width: Style.space(16)
                      height: Style.space(16)
                      radius: width / 2
                      color: removeMouse.containsMouse ? Commons.Color.urgent : Util.alpha(root.background, 0.9)

                      Text {
                        textFormat: Text.PlainText
                        text: "×"
                        anchors.centerIn: parent
                        color: removeMouse.containsMouse ? root.background : Util.alpha(root.foreground, 0.8)
                        font.family: root.fontFamily
                        font.pixelSize: Style.font.caption
                      }

                      MouseArea {
                        id: removeMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.removeFavoriteAt(favCell.index)
                      }

                      PanelToolTip {
                        visible: removeMouse.containsMouse
                        text: Commons.I18n.t("emojis.removeFavorite")
                        fontFamily: root.fontFamily
                      }
                    }
                  }
                }
              }

              PanelSeparator {
                width: parent.width
                foreground: root.foreground
              }

              PanelSectionHeader {
                width: parent.width
                text: Commons.I18n.t("emojis.all")
                foreground: root.foreground
                fontFamily: root.fontFamily
              }
            }
          }

          GridView {
            id: resultGrid
            objectName: "emojiGrid"
            anchors.fill: parent
            model: root.filteredEmojis
            clip: true
            cellWidth: root.cellWidth
            cellHeight: root.cellHeight
            boundsBehavior: Flickable.StopAtBounds
            header: root.showFavorites ? favoritesHeaderComponent : null
            onOriginYChanged: if (root.opened && root.selectedIndex < root.favoriteCount) root.ensureSelectionVisible()

            WheelHandler {
              acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
              target: null
              onWheel: function(event) {
                var delta = event.pixelDelta.y * Style.touchpadScrollFactor || event.angleDelta.y / 120 * root.cellHeight * 3
                if (delta === 0) return
                pointerGate.reset()
                var bottom = resultGrid.originY + Math.max(0, resultGrid.contentHeight - resultGrid.height)
                resultGrid.contentY = Math.max(resultGrid.originY, Math.min(bottom, resultGrid.contentY - delta))
                event.accepted = true
              }
            }

            delegate: CornerRectangle {
              required property int index
              required property var modelData

              readonly property int displayIndex: root.favoriteCount + index
              readonly property bool hasCursor: root.cursorActive && displayIndex === root.selectedIndex

              width: root.cellWidth
              height: root.cellHeight
              radius: root.cornerRadius
              color: hasCursor ? root.selectedBackground : "transparent"
              fillGradient: hasCursor ? Commons.Color.menu.selectedBackgroundGradient : null

              Text {
                textFormat: Text.PlainText
                text: parent.modelData.e
                font.family: root.fontFamily
                font.pixelSize: Style.font.display
                anchors.centerIn: parent
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
              }

              MouseArea {
                id: mouseArea
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onPositionChanged: function(mouse) {
                  if (!pointerGate.moved(mouseArea, mouse)) return
                  root.cursorActive = true
                  root.selectedIndex = displayIndex
                }
                onClicked: {
                  root.cursorActive = true
                  root.selectedIndex = displayIndex
                  root.activateIndex(displayIndex)
                }
              }
            }
          }

          Column {
            anchors.centerIn: parent
            width: parent.width - 2 * root.contentMargin
            spacing: Style.space(8)
            visible: root.emojisLoaded && root.filteredEmojis.length === 0

            Text {
              text: "󰈉"
              color: root.selectedText
              opacity: 0.8
              font.family: root.fontFamily
              font.pixelSize: Style.font.displayLarge
              horizontalAlignment: Text.AlignHCenter
              width: parent.width
            }

            Text {
              textFormat: Text.PlainText
              text: Commons.I18n.t("emojis.noMatches").arg(root.filterText)
              color: root.foreground
              opacity: 0.7
              font.family: root.fontFamily
              font.pixelSize: Style.font.title
              horizontalAlignment: Text.AlignHCenter
              width: parent.width
              elide: Text.ElideRight
            }
          }
        }
      }
    }
  }
}
