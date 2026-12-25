pragma Singleton
import QtQuick

// Only env(), which the dialog reads when it looks up who asked.
QtObject {
  function env(name) { return "" }
}
