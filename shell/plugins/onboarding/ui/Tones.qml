import QtQuick
import qs.Commons
import qs.Commons as Commons
import "../lib/Ui.js" as Ui

// The cards' colours, from the shell's theme. A new theme's fade in, as
// long as Omi's own does (omi/Omi.qml).
Item {
  property color background: Commons.Color.background
  property color foreground: Commons.Color.foreground
  // The theme's, or as much lighter or darker as it takes to read: Omi is
  // drawn in thin lines, and some themes' accent is close to the background.
  property color accent: {
    const c = Ui.legible(Commons.Color.accent, Commons.Color.background);
    return Qt.rgba(c.r, c.g, c.b, 1);
  }
  Behavior on background { ColorAnimation { duration: Style.duration(350) } }
  Behavior on foreground { ColorAnimation { duration: Style.duration(350) } }
  Behavior on accent { ColorAnimation { duration: Style.duration(350) } }
  // Secondary text, and hairlines.
  readonly property color soft: over(foreground, 0.7)
  readonly property color line: over(foreground, 0.18)
  // On the accent. Never named on…: QML takes that for a signal handler, and
  // it stays black.
  readonly property color accentInk: Ui.onColor(accent)

  // `color` laid over the background at `strength`.
  function over(color, strength) {
    return Qt.rgba(color.r * strength + background.r * (1 - strength),
           color.g * strength + background.g * (1 - strength),
           color.b * strength + background.b * (1 - strength), 1);
  }
}
