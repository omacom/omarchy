import QtQuick
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons

// Non-visual helper: resolves a background's per-screen variant and render
// metadata through omarchy-theme-bg-resolve. Failed raster resolutions retain
// the historical canonical fallback. Raw SVGs are never decoded by Qt: only
// the resolver can safely supply their bounded per-screen raster.
Item {
  id: root

  property string canonicalPath: ""
  property bool canonicalOnly: false
  property bool metadataOnly: false
  property int screenWidth: 0
  property int screenHeight: 0
  property real devicePixelRatio: Screen.devicePixelRatio
  // Consumers bump this to force a re-resolve when the inputs are
  // string-identical but the underlying content may have changed (a forced
  // theme transition re-renders the same canonical path in place, giving a
  // new mtime and thus a new raster cache key).
  property int refreshToken: 0

  property string resolvedPath: ""
  property string fill: "crop"
  property string backdrop: "solid"
  property color fillColor: Commons.Color.background
  property real focalX: 0.5
  property real focalY: 0.5
  property bool responsiveRaster: false
  // True once the current inputs have a published resolution (a fallback
  // counts: it means the resolution settled, not that an image exists).
  property bool ready: false
  // True when the last publish came from the fallback path rather than a
  // successful resolve; consumers holding a safer pixel source (a transition
  // snapshot) can prefer it over the canonical echo.
  property bool usedFallback: false
  // Bumps on every publish so consumers can react to a re-resolution even
  // when it lands on the same values.
  property int resolveVersion: 0

  property int requestSeq: 0
  property bool resolvePending: false

  visible: false

  onCanonicalPathChanged: resetChoice()
  onCanonicalOnlyChanged: requestResolve()
  onMetadataOnlyChanged: requestResolve()
  onScreenWidthChanged: resetChoice()
  onScreenHeightChanged: resetChoice()
  onDevicePixelRatioChanged: resetChoice()
  onRefreshTokenChanged: resetChoice()
  Component.onCompleted: requestResolve()

  // A consumer can report a Qt decode failure even after ImageMagick probed
  // the variant successfully. Retry once through the canonical resolver.
  function retryCanonical(failedPath) {
    if (!ready || canonicalOnly || !failedPath || failedPath !== resolvedPath) return
    canonicalOnly = true
  }

  function resetChoice() {
    if (canonicalOnly) canonicalOnly = false
    else requestResolve()
  }

  function requestResolve() {
    requestSeq += 1
    ready = false
    if (!canonicalPath || screenWidth <= 0 || screenHeight <= 0) {
      // Also drop any queued relaunch: a resolve spawned for the now-invalid
      // inputs would run with an empty --canonical, which silently resolves
      // the current background link instead of failing.
      resolvePending = false
      publishFallback(requestSeq)
      return
    }
    if (resolveProc.running) {
      resolvePending = true
      return
    }
    // A single switch updates the path, version and screen bindings together.
    // Resolve the settled request once, rather than launching stale renders.
    Qt.callLater(startResolve)
  }

  function startResolve() {
    resolvePending = false
    // Re-validate: inputs can go invalid between queueing and a relaunch.
    if (!canonicalPath || screenWidth <= 0 || screenHeight <= 0) {
      publishFallback(requestSeq)
      return
    }
    resolveProc.seq = requestSeq
    resolveProc.command = [
      "timeout", "--kill-after=2", "45", "omarchy-theme-bg-resolve",
      "--screen", Math.round(screenWidth * devicePixelRatio) + "x" + Math.round(screenHeight * devicePixelRatio),
      "--canonical", canonicalPath
    ]
    if (canonicalOnly) resolveProc.command = resolveProc.command.concat(["--canonical-only"])
    if (metadataOnly) resolveProc.command = resolveProc.command.concat(["--metadata-only"])
    resolveProc.running = true
  }

  function publishFallback(seq) {
    if (seq !== requestSeq) return
    resolvedPath = /\.svg$/i.test(canonicalPath) ? "" : canonicalPath
    fill = "crop"
    backdrop = "solid"
    fillColor = Commons.Color.background
    focalX = 0.5
    focalY = 0.5
    responsiveRaster = false
    usedFallback = true
    ready = true
    resolveVersion += 1
  }

  function parseFillColor(value) {
    const hex = String(value)
    if (!/^#[0-9A-Fa-f]{6}(?:[0-9A-Fa-f]{2})?$/.test(hex)) return Commons.Color.background
    // Metadata follows CSS RGBA; QML eight-digit strings use ARGB instead.
    return Qt.rgba(parseInt(hex.slice(1, 3), 16) / 255,
      parseInt(hex.slice(3, 5), 16) / 255,
      parseInt(hex.slice(5, 7), 16) / 255,
      hex.length === 9 ? parseInt(hex.slice(7, 9), 16) / 255 : 1)
  }

  function publishResult(seq, raw) {
    if (seq !== requestSeq) return
    var meta = null
    try {
      meta = JSON.parse(raw)
    } catch (error) {
      meta = null
    }
    if (!meta || typeof meta.path !== "string" || meta.path.length === 0) {
      publishFallback(seq)
      return
    }
    resolvedPath = meta.path
    fill = ["crop", "fit", "center", "tile"].indexOf(meta.fill) >= 0 ? meta.fill : "crop"
    backdrop = ["solid", "edge", "blur"].indexOf(meta.backdrop) >= 0 ? meta.backdrop : "solid"
    fillColor = parseFillColor(meta.fill_color)
    focalX = isFinite(Number(meta.focal_x)) ? Util.clamp(meta.focal_x, 0, 1) : 0.5
    focalY = isFinite(Number(meta.focal_y)) ? Util.clamp(meta.focal_y, 0, 1) : 0.5
    responsiveRaster = meta.responsive_raster === true
    usedFallback = false
    ready = true
    resolveVersion += 1
  }

  Process {
    id: resolveProc

    stdout: StdioCollector { id: resolveStdout; waitForEnd: true }

    property int seq: 0

    onExited: function(exitCode) {
      // Inputs changed while the resolve ran: its answer is stale either way.
      if (root.resolvePending) {
        root.startResolve()
        return
      }
      if (exitCode === 0) root.publishResult(resolveProc.seq, String(resolveStdout.text || "").trim())
      else root.publishFallback(resolveProc.seq)
    }
  }
}
