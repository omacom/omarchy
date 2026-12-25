// Feathered radial patch of the theme's background that melts to nothing with
// no visible edge, keeping unboxed Voice HUD light and captions legible over
// any wallpaper or window. Painted small and scaled smoothly.
import QtQuick
import qs.Commons

Item {
  id: mistPatch

  property color tint: "transparent"
  property real peak: 0.7

  onTintChanged: mistCanvas.requestPaint()
  onPeakChanged: mistCanvas.requestPaint()

  Canvas {
    id: mistCanvas
    width: 160
    height: 160
    transformOrigin: Item.TopLeft
    transform: Scale {
      xScale: mistPatch.width / mistCanvas.width
      yScale: mistPatch.height / mistCanvas.height
    }
    onPaint: {
      var ctx = getContext("2d")
      ctx.reset()
      ctx.clearRect(0, 0, width, height)
      var reach = width / 2
      var fall = [1.0, 0.99, 0.95, 0.86, 0.72, 0.54, 0.36, 0.2, 0.09, 0.03, 0.0]
      var patch = ctx.createRadialGradient(reach, reach, 0, reach, reach, reach)
      for (var i = 0; i < fall.length; i++) {
        patch.addColorStop(i / (fall.length - 1), Util.alpha(mistPatch.tint, mistPatch.peak * fall[i]))
      }
      ctx.fillStyle = patch
      ctx.fillRect(0, 0, width, height)
    }
  }
}
