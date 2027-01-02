import QtQuick

// The dialog registers IPC handlers; the tests never call them.
QtObject {
  property string target
}
