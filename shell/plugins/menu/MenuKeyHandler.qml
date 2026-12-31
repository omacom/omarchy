import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Captures keyboard navigation, modifier state (Alt/Ctrl stand-ins), and the
// inline uninstall confirmation dialog for Menu.qml.
Item {
  id: handler

  property bool deleteConfirmOpen: false
  property var deleteTarget: null
  property string filterText: ""
  property bool dmenuActive: false
  property string mode: "menu"
  property int displayCount: 0
  property bool cursorActive: false
  property int selectedIndex: 0
  property color background: Commons.Color.menu.background
  property color foreground: Commons.Color.menu.text
  property color scrim: Commons.Color.menu.scrim
  property color selectedBackground: Commons.Color.menu.selectedBackground
  property color selectedText: Commons.Color.menu.selectedText
  property string fontFamily: Style.font.menuFamily
  property int cornerRadius: Style.cornerRadius

  signal modifiersChanged(int modifiers)
  signal deleteRequested()
  signal filterEdited(string nextFilter)
  signal cancelRequested()
  signal backRequested()
  signal moveSelection(int delta)
  signal activateDmenuInput()
  signal activateRow(int index)
  signal settleCursorRequested()
  signal deleteCanceled()
  signal deleteConfirmed()

  function resetDeleteConfirm() {
    deleteConfirm.selectedIndex = 1
  }

  z: handler.deleteConfirmOpen ? 20 : 0

  // Focus is on filterInput, which forwards every key here first.
  Keys.onReleased: function(event) {
    handler.modifiersChanged(event.modifiers
      & ~(event.key === Qt.Key_Alt ? Qt.AltModifier : 0)
      & ~(event.key === Qt.Key_Control ? Qt.ControlModifier : 0))
  }

  Keys.onPressed: function(event) {
    handler.modifiersChanged(event.modifiers
      | (event.key === Qt.Key_Alt ? Qt.AltModifier : 0)
      | (event.key === Qt.Key_Control ? Qt.ControlModifier : 0))

    if (handler.deleteConfirmOpen) {
      // Swallow the rest too, or it would type into the search line behind the dialog.
      deleteConfirm.handleKey(event)
      event.accepted = true
      return
    }

    if (event.key === Qt.Key_Delete) {
      handler.deleteRequested()
      event.accepted = true
    } else if (event.key === Qt.Key_Escape) {
      if (handler.filterText) handler.filterEdited("")
      else handler.cancelRequested()
      event.accepted = true
    } else if (Util.editsFilter(event, handler.filterText)) {
      handler.filterEdited(Util.editedFilter(event, handler.filterText))
      event.accepted = true
    } else if ((event.key === Qt.Key_Backspace || Util.readingKey(event) === Qt.Key_Left) && !handler.filterText) {
      handler.backRequested()
      event.accepted = true
    } else if (event.key === Qt.Key_Up) {
      handler.moveSelection(-1)
      event.accepted = true
    } else if (event.key === Qt.Key_Down) {
      handler.moveSelection(1)
      event.accepted = true
    } else if (event.key === Qt.Key_PageUp) {
      handler.moveSelection(-6)
      event.accepted = true
    } else if (event.key === Qt.Key_PageDown) {
      handler.moveSelection(6)
      event.accepted = true
    } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter || Util.readingKey(event) === Qt.Key_Right) {
      if (handler.dmenuActive) {
        if (handler.mode === "input") handler.activateDmenuInput()
        else if (handler.displayCount > 0) handler.activateRow(handler.cursorActive ? handler.selectedIndex : 0)
      } else if (handler.cursorActive) handler.activateRow(handler.selectedIndex)
      else handler.settleCursorRequested()
      event.accepted = true
    }
  }

  ConfirmDialog {
    id: deleteConfirm

    anchors.fill: parent
    opened: handler.deleteConfirmOpen
    z: 10
    message: Commons.I18n.t("common.uninstallConfirm").arg((handler.deleteTarget && handler.deleteTarget.label) || "")
    confirmText: Commons.I18n.t("common.uninstall")
    background: handler.background
    foreground: handler.foreground
    scrim: handler.scrim
    selectedBackground: handler.selectedBackground
    selectedText: handler.selectedText
    fontFamily: handler.fontFamily
    cornerRadius: handler.cornerRadius
    onCanceled: handler.deleteCanceled()
    onConfirmed: handler.deleteConfirmed()
  }
}
