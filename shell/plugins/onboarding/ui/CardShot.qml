import QtQuick
import "../lib/Ui.js" as Ui

// The picture that is saved: the card in the middle of the theme's background
// colour, or alone, at the picture's own size in pixels. Never seen; it is only drawn into
// a file (grabToImage).
Item {
  id: shot

  property var shape: Ui.SHOTS[0]
  property alias card: card

  // Qt grabs in the screen's pixels, `taken` times its scale: up to one too
  // many, which card.sh cuts off again. Asking for the exact size
  // would blur every edge instead.
  property real scaling: Window.window ? Window.window.devicePixelRatio : 1
  readonly property size taken: Qt.size(Math.ceil(shape.w / scaling - 0.001), Math.ceil(shape.h / scaling - 0.001))
  width: Math.round(taken.width * scaling)
  height: Math.round(taken.height * scaling)

  Rectangle { anchors.fill: parent; color: shot.shape.id === "card" ? card.accent : card.colors.background || "black" }
  CardFace {
    id: card
    x: Math.floor((shot.shape.w - width) / 2)
    y: Math.floor((shot.shape.h - height) / 2)
    cell: shot.shape.cell
    dpr: 1
  }
}
