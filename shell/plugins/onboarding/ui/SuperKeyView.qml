import QtQuick
import qs.Commons

// The Super key step: one concept before any drills. Catches a bare Super press, which
// nothing in Omarchy binds, so it reaches this view while it has the keyboard.
Lesson {
  id: view

  property bool pressed: false

  focus: true

  Keys.onPressed: function (event) {
    if (event.key === Qt.Key_Super_L || event.key === Qt.Key_Super_R || event.key === Qt.Key_Meta) {
      event.accepted = true;
      if (!view.pressed) {
        view.pressed = true;
        view.host.omiReact("success");
        view.host.advanceSoon();
      }
    }
  }
  Keys.onEscapePressed: view.host.askPause()

  // The bottom-left corner of a keyboard, with Super picked out.
  Row {
    spacing: Style.space(6)
    KeyCap { tones: view.tones; label: "Ctrl"; big: true }
    KeyCap {
      tones: view.tones
      label: "Super" // i18n: ignore
      big: true
      lit: view.pressed
      marked: !view.pressed
      SequentialAnimation on scale {
        running: !view.pressed && !Style.reduceMotion
        loops: Animation.Infinite
        NumberAnimation { to: 1.06; duration: Style.duration(650); easing.type: Easing.InOutSine }
        NumberAnimation { to: 1.0; duration: Style.duration(650); easing.type: Easing.InOutSine }
      }
    }
    KeyCap { tones: view.tones; label: "Alt"; big: true }
    KeyCap { tones: view.tones; label: "Space"; big: true; implicitWidth: Style.space(160) }
  }
}
