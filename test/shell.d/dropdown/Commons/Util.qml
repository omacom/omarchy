pragma Singleton
import QtQuick

QtObject {
  function alpha(c, a) { return Qt.rgba(c.r, c.g, c.b, a) }
  function dim(c, factor) {
    var f = Number(factor)
    var opacity = (!isFinite(f) || f <= 0) ? 0.7 : (f > 1 ? 1 / f : f)
    return Qt.rgba(c.r, c.g, c.b, Math.max(0, Math.min(1, c.a * opacity)))
  }
}
