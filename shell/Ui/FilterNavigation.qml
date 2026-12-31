import QtQuick

// The picker owns its query and selection. Leaving search changes neither.
QtObject {
  required property var shell
  property bool filterable: true
  readonly property bool vimMode: shell?.shellConfig?.navigation?.vimMode === true
  property bool searching: false
  readonly property bool editing: filterable && (!vimMode || searching)
  onVimModeChanged: searching = false

  // Let the picker handle subsequent Esc presses (clear, then dismiss).
  function handleModeKey(event) {
    if (!vimMode) return false
    if (event.key === Qt.Key_Escape && (searching || event.isAutoRepeat)) {
      searching = false
    } else if (filterable && !searching && event.text === "/"
        && !(event.modifiers & (Qt.ControlModifier | Qt.AltModifier | Qt.MetaModifier))) {
      searching = true
    } else {
      return false
    }
    event.accepted = true
    return true
  }

  function navigating(event) {
    return vimMode && !searching && event.modifiers === Qt.NoModifier
  }

  function label(query, placeholder) {
    if (!vimMode) return query || placeholder
    if (searching) return "/ " + query + "▏"
    return query || "/ " + placeholder
  }
}
