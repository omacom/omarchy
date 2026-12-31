import QtQuick
import qs.Commons
import qs.Commons as Commons
import "../omi"
import "../lib/Ui.js" as Ui

// Omi on a card, speaking its text: the overlay's omiMode, with a short
// reaction when the overlay calls omiReact(). Small, so no whole-body motion:
// a bob a few pixels high steps instead of gliding once snapped to pixels.
Omi {
  id: omi

  property var host

  // The size asked for; drawn at the next even size up (Ui.evenOmiSize).
  property real size: Style.space(48)
  width: Ui.evenOmiSize(size, dpr)
  height: width
  // Its frame is 15 of the 22 squares across, 3.5 in: the rest is room to move.
  readonly property real bodyLeft: width * 3.5 / 22
  readonly property real bodyWidth: width * 15 / 22
  color: Commons.Color.accent
  bodyMotion: false
  // With animations off Omi holds still and lands each change in one frame.
  animate: !Style.reduceMotion
  speed: Style.reduceMotion ? 1000 : 1
  colorFade: Style.duration(350)
  mode: host ? host.omiMode : "idle"
  look: host && host.omiLook ? host.omiLook : [0, 0]

  Connections {
    target: omi.host || null
    ignoreUnknownSignals: true
    function onOmiReacted(reaction) { omi.react(reaction); }
  }
}
