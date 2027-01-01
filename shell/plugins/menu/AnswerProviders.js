.pragma library

// Creates an answer provider. A component made in Menu.qml would inherit the
// menu's context, where a provider could read root.shell; a library has none.
function component(url) {
  return Qt.createComponent(url)
}
