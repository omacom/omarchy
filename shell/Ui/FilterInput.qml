import QtQuick

// The search line of a keyboard-driven panel. It is a TextInput because Qt
// hands input-method text (fcitx5 composing Japanese, Chinese or Korean) only
// to text-input items; a Text fed by Keys.onPressed never receives it.
TextInput {
  id: root

  // Sees every key first; whatever it leaves unaccepted is typed here.
  property Item keyHandler: null

  // Committed text plus any in-progress IME preedit (e.g. a Hangul syllable
  // still being composed), so search panels filter live without waiting for
  // an extra keystroke to commit it.
  readonly property string effectiveText: text + preeditText

  // Drop any in-progress IME composition or candidate popup when the field
  // closes or yields to a modal confirmation dialog.
  onReadOnlyChanged: if (readOnly && (activeFocus || inputMethodComposing || preeditText)) Qt.inputMethod.reset()

  // Clear both committed text and any active IME preedit.
  function clearAll() {
    if (inputMethodComposing || preeditText) Qt.inputMethod.reset()
    text = ""
  }

  // Handle filter-editing shortcuts (Ctrl+U, Backspace, Ctrl+Backspace) with
  // IME awareness: plain Backspace yields to the active preedit so the engine
  // deletes one jamo/stroke at a time, while Ctrl+U and Ctrl+Backspace edit
  // committed + in-progress text together.
  function handleEditKey(event) {
    if (readOnly || !effectiveText) return false
    if (event.modifiers & (Qt.AltModifier | Qt.MetaModifier)) return false
    if (event.key === Qt.Key_U && event.modifiers === Qt.ControlModifier) {
      clearAll()
      return true
    }
    if (event.key !== Qt.Key_Backspace) return false
    if (inputMethodComposing && !(event.modifiers & Qt.ControlModifier)) return false
    var next = (event.modifiers & Qt.ControlModifier)
      ? effectiveText.replace(/\s+$/, "").replace(/\S+$/, "")
      : effectiveText.slice(0, -1)
    if (inputMethodComposing || preeditText) Qt.inputMethod.reset()
    text = next
    return true
  }

  focus: true
  clip: true
  Keys.priority: Keys.BeforeItem
  Keys.forwardTo: keyHandler ? [keyHandler] : []
  // Alt and Super chords are shortcuts, never text.
  Keys.onPressed: function(event) {
    if (event.modifiers & (Qt.AltModifier | Qt.MetaModifier)) event.accepted = true
  }

  // Append-only: the panel owns Left and Right, so the caret stays hidden at
  // the end. An empty delegate holds it hidden; cursorVisible returns on focus.
  cursorDelegate: Item {}
  onCursorPositionChanged: if (cursorPosition !== length) cursorPosition = length
  onSelectedTextChanged: if (selectedText) deselect()
}
