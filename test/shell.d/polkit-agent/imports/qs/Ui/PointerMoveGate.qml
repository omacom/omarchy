import QtQuick

QtObject {
  property real threshold: 1
  function reset() {}
  function moved(item, mouse) { return false }
}
