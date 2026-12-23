import QtQuick

// The picker owns its query and selection. Leaving search changes neither.
QtObject {
  required property var shell
  property bool filterable: true
  readonly property bool vimMode: shell?.shellConfig?.navigation?.vimMode === true
  property bool searching: false
  property bool suppressSlashRepeat: false
  readonly property bool editing: filterable && (!vimMode || searching)
  onVimModeChanged: searching = false

  // Let the picker handle subsequent Esc presses (clear, then dismiss).
  function handleModeKey(event) {
    if (!vimMode) return false
    if (event.key === Qt.Key_Escape && (searching || event.isAutoRepeat)) {
      searching = false
    } else if (filterable && event.text === "/"
        && !(event.modifiers & (Qt.ControlModifier | Qt.AltModifier | Qt.MetaModifier))) {
      // Only the press that opened search owns its repeats. A new slash
      // pressed while editing is ordinary input, even when held.
      if (!event.isAutoRepeat) suppressSlashRepeat = !searching
      if (searching && !suppressSlashRepeat) return false
      if (!event.isAutoRepeat) searching = true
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
