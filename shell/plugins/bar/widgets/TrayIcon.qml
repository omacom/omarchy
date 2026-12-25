import QtQuick
import QtQuick.Effects
import "TrayModel.js" as TrayModel

// Renders a tray icon, recoloring symbolic icons and flat monochrome icons
// so they stay visible on light themes and transparent bars over light
// wallpapers (a raw symbolic or solid-white icon keeps its baked-in fill
// and disappears against a matching background).
Item {
  id: trayIconRoot

  required property var icon
  // Bar icons follow the bar text color; the manage popup passes its
  // own text color so icons stay readable on the popup background.
  property color tintColor: "white"
  property bool probeEnabled: true
  readonly property string iconSource: String(icon || "")
  readonly property bool symbolicByName: TrayModel.iconIsSymbolic(icon)
  property bool monochromeChecked: false
  property bool monochromeDetected: false
  readonly property bool tinted: symbolicByName || monochromeDetected
  readonly property bool probeActive: probeLoader.active || probeLoader.item !== null
  readonly property int imageStatus: trayIconImage.status

  onIconSourceChanged: {
    monochromeChecked = false
    monochromeDetected = false
  }

  Image {
    id: trayIconImage
    anchors.fill: parent
    fillMode: Image.PreserveAspectFit
    // Decode at physical pixels: IconImage uses the logical size,
    // which leaves PNG icons upscaled and blurry on HiDPI displays.
    sourceSize.width: Math.round(Math.min(width, height) * Screen.devicePixelRatio)
    sourceSize.height: Math.round(Math.min(width, height) * Screen.devicePixelRatio)
    source: trayIconRoot.iconSource
    // Kept as a hidden layer so the effect can sample it as a texture.
    visible: !trayIconRoot.tinted
    layer.enabled: trayIconRoot.tinted
  }

  // One-shot pixel probe for icons without a "-symbolic" suffix (such as
  // Electron/Chromium IconPixmap buffers or solid-white SVGs). Unloads
  // itself as soon as the icon is classified so idle icons hold no Canvas.
  Loader {
    id: probeLoader
    active: trayIconRoot.probeEnabled
      && !trayIconRoot.symbolicByName
      && !trayIconRoot.monochromeChecked
      && trayIconRoot.iconSource !== ""
      && trayIconImage.status === Image.Ready
      && trayIconImage.width > 0
      && trayIconImage.height > 0

    sourceComponent: Component {
      Canvas {
        id: probeCanvas
        width: 24
        height: 24
        opacity: 0.001
        readonly property string targetSource: trayIconRoot.iconSource
        property bool probed: false

        function startProbe() {
          probeCanvas.probed = false
          if (probeCanvas.targetSource === "") return
          probeCanvas.loadImage(probeCanvas.targetSource)
          if (probeCanvas.isImageLoaded(probeCanvas.targetSource) || probeCanvas.isImageError(probeCanvas.targetSource))
            probeCanvas.requestPaint()
        }

        Component.onCompleted: probeCanvas.startProbe()
        onTargetSourceChanged: probeCanvas.startProbe()
        onImageLoaded: if (!probeCanvas.probed) probeCanvas.requestPaint()

        onPaint: {
          if (probeCanvas.probed || probeCanvas.targetSource === "") return
          var probedSource = probeCanvas.targetSource
          if (probeCanvas.isImageError(probedSource)) {
            probeCanvas.probed = true
            Qt.callLater(function() {
              if (!trayIconRoot || trayIconRoot.iconSource !== probedSource) return
              trayIconRoot.monochromeDetected = false
              trayIconRoot.monochromeChecked = true
            })
            return
          }
          if (!probeCanvas.isImageLoaded(probedSource)) return
          probeCanvas.probed = true
          var ctx = probeCanvas.getContext("2d")
          if (!ctx) return
          // Qt Quick Canvas backs its QImage at physical pixels (width * dpr),
          // while Context2D.getImageData(0, 0, w, h) routes through
          // QQuickCanvasItem::toImage(rect), which skips dpr scaling for a
          // non-empty rect and crops to the top-left 1/dpr quadrant. Read the
          // full physical backing store so corner badges stay inside the probe
          // on HiDPI screens and under fractional scaling.
          var windowDpr = probeCanvas.Window.window ? probeCanvas.Window.window.devicePixelRatio : 1
          var dpr = Math.max(1, windowDpr || 1, Screen.devicePixelRatio || 1)
          var sampleWidth = Math.ceil(probeCanvas.width * dpr)
          var sampleHeight = Math.ceil(probeCanvas.height * dpr)
          ctx.clearRect(0, 0, probeCanvas.width, probeCanvas.height)
          ctx.drawImage(probedSource, 0, 0, probeCanvas.width, probeCanvas.height)
          var img = ctx.getImageData(0, 0, sampleWidth, sampleHeight)
          var isMono = TrayModel.isMonochromePixels(img ? img.data : null)
          Qt.callLater(function() {
            if (!trayIconRoot || trayIconRoot.iconSource !== probedSource) return
            trayIconRoot.monochromeDetected = isMono
            trayIconRoot.monochromeChecked = true
          })
        }
      }
    }
  }

  // Paint the tint through the icon's alpha. MultiEffect's colorization
  // keeps the source's lightness, so a dark fill stayed dark on a dark bar.
  Rectangle {
    id: tintOverlay
    anchors.fill: trayIconImage
    color: trayIconRoot.tintColor
    visible: trayIconRoot.tinted
    layer.enabled: trayIconRoot.tinted
    layer.effect: MultiEffect {
      maskEnabled: true
      maskSource: trayIconImage
      maskThresholdMin: 0.5
      maskSpreadAtMin: 1.0
    }
  }
}
