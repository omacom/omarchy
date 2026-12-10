import QtQuick
import qs.Commons

// A soft band of one color along a screen edge, dense at the edge and gone
// by its far side: the mist behind a clear bar. The bar's own mist window and
// a background switch's cover both draw it, so the mist stays put while the
// cover is up over the bar's.
Rectangle {
  id: root

  property color tint: "black"
  // The edge the band hugs: top, bottom, left or right.
  property string edge: "top"

  readonly property bool vertical: edge === "left" || edge === "right"
  readonly property bool near: edge === "top" || edge === "left"

  gradient: Gradient {
    orientation: root.vertical ? Gradient.Horizontal : Gradient.Vertical
    GradientStop { position: 0.00; color: Util.alpha(root.tint, root.near ? 0.62 : 0.00) }
    GradientStop { position: 0.14; color: Util.alpha(root.tint, root.near ? 0.61 : 0.02) }
    GradientStop { position: 0.28; color: Util.alpha(root.tint, root.near ? 0.54 : 0.10) }
    GradientStop { position: 0.42; color: Util.alpha(root.tint, root.near ? 0.40 : 0.24) }
    GradientStop { position: 0.58; color: Util.alpha(root.tint, root.near ? 0.24 : 0.40) }
    GradientStop { position: 0.72; color: Util.alpha(root.tint, root.near ? 0.10 : 0.54) }
    GradientStop { position: 0.86; color: Util.alpha(root.tint, root.near ? 0.02 : 0.61) }
    GradientStop { position: 1.00; color: Util.alpha(root.tint, root.near ? 0.00 : 0.62) }
  }
}
