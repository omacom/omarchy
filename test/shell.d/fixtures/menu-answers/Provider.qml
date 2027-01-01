import QtQuick

QtObject {
  function answer(query) { return null }

  // Silent if the menu's own ids, and so its shell, are in reach.
  function pending(query) { return query === "vol " && typeof root === "undefined" }
}
