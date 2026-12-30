import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import QtQuick.Effects
import QtQuick.Shapes
import qs.Commons
import qs.Commons as Commons
import qs.Ui

Item {
  id: root

  property var shell: null
  property bool suspended: false
  readonly property string home: Quickshell.env("HOME")
  readonly property string stateHome: home + "/.local/state"
  readonly property string currentBackgroundLink: stateHome + "/omarchy/current/background"
  readonly property string currentThemeBackgrounds: stateHome + "/omarchy/current/theme/backgrounds"

  property string currentBackground: ""
  property string displayedBackground: ""
  property string incomingBackground: ""
  property string oldBackground: ""
  // A theme switch names its next background before it has staged the rest of
  // the theme, so the incoming frame can decode while that work runs. A large
  // WebP takes ~130ms to decode at any sourceSize, which the reveal would
  // otherwise wait out after the transition arrives.
  property string preparedBackground: ""
  // The prepare and transition calls travel as separate IPC clients, so a
  // prepare can land after its transition. The path it names then must not be
  // decoded again.
  property string lastTransitionPath: ""
  // Native pixel size per wallpaper path, read from the file header before
  // the image loads. Decoding at screen size only saves memory for wallpapers
  // at least as large as the screen: with PreserveAspectCrop Qt scales the
  // decode up to cover sourceSize, so a smaller wallpaper would cost the
  // screen's worth of pixels instead of its own.
  property var nativeSizes: ({})
  property var sizeQueue: []
  property bool finishingTransition: false
  property int backgroundVersion: 0
  // Bumps whenever displayedBackground is assigned, even to an identical
  // string: a forced theme transition can re-render the same canonical path
  // in place (new SVG raster, new mtime), so the displayed resolvers must
  // re-resolve on assignment, not only on string change.
  property int displayedVersion: 0
  property int revealStartedVersion: -1
  property int pendingThemeVersion: -1
  property string pendingColorsRaw: ""
  property string pendingShellRaw: ""
  property real revealProgress: 1
  readonly property bool ready: {
    if (isVideo(displayedBackground)) return true
    if (panelVariants.instances.length === 0) return false
    for (var panel of panelVariants.instances) {
      if (!panel.backgroundReady) return false
    }
    return true
  }
  // The boot cover waits until the wallpaper is drawn, as clearing over one that
  // is only loaded shows black for a frame. An unreadable wallpaper must not hold
  // it after recovery fails.
  readonly property bool startupReady: isVideo(displayedBackground) || (panelVariants.instances.length > 0
    && panelVariants.instances.every(panel => panel.drawnFrames >= 2
      || (panel.backgroundFailed && unreadableBackgroundVersion === backgroundVersion)))

  function isVideo(path) {
    return Util.isVideoPath(path)
  }

  function imageUrl(path) {
    return Util.fileUrl(path)
  }

  function panelForScreen(screen) {
    if (!screen) return null
    for (var panel of panelVariants.instances) {
      if (panel.screen && (panel.screen === screen || panel.screen.name === screen.name)) return panel
    }
    return null
  }

  // Returns the desktop background's QQuickPixmapCache descriptor for a still
  // wallpaper on screen once that panel's decoded image is ready, or null when
  // another renderer (video), an in-flight transition or decode, an unsized or
  // missing panel, or a newer on-disk file signature means the desktop cache
  // cannot satisfy the request yet.
  function stillCacheEntry(screen, path, signature) {
    if (!screen || !path || !signature || suspended || isVideo(path)) return null
    if (displayedBackground !== path || incomingBackground) return null
    var meta = nativeSizes[path]
    if (!meta || !meta.signature || meta.signature !== signature) return null
    var panel = panelForScreen(screen)
    if (!panel || !panel.backgroundReady || panel.lastDisplayedCanonical !== path) return null
    var size = panel.decodeSize(panel.lastDisplayedPath)
    if (size.width <= 0 || size.height <= 0) return null
    return {
      resolution: panel.displayedResolution,
      version: panel.lastDisplayedVersion,
      width: size.width,
      height: size.height,
      ready: true
    }
  }

  // True while this screen's desktop panel is actively resolving, probing, or
  // decoding path on its own base image (not during an animated reveal of a
  // different wallpaper). Lets the unlocked lock-service preload wait for the
  // desktop's in-flight decode instead of firing a duplicate startup decode.
  function stillPending(screen, path, signature) {
    if (!screen || !path || suspended || isVideo(path)) return false
    if (displayedBackground !== "" && displayedBackground !== path) return false
    var panel = panelForScreen(screen)
    if (!panel) return false
    if (displayedBackground === "") return readlinkProc.running
    if (panel.backgroundReady || panel.backgroundFailed) return false
    if (!panel.displayedResolution.ready) return true
    var meta = nativeSizes[path]
    if (meta === undefined) return sizeProbe.running || sizeQueue.indexOf(path) !== -1
    if (signature && (!meta.signature || meta.signature !== signature)) return false
    if (sizeQueue.indexOf(panel.lastDisplayedPath) !== -1) return true
    var size = panel.decodeSize(panel.lastDisplayedPath)
    return size.width > 0 && size.height > 0
  }

  function refreshBackground() {
    if (!readlinkProc.running) readlinkProc.running = true
  }

  // The desktop must never be left without a wallpaper. A path that stops
  // loading, say one that ran through a theme since replaced, is resolved
  // again from the background link, which a theme switch always repoints.
  // Only a different path is taken, so a file that is there but unreadable
  // cannot loop. Resolving runs out of process, so a background chosen in the
  // meantime wins over what it finds; if that one fails too, it is resolved
  // in turn once the running lookup is done.
  property string failedBackground: ""
  property int recoverVersion: -1
  property int unreadableBackgroundVersion: -1

  function recoverBackground(failedPath) {
    if (!failedPath || failedPath !== displayedBackground) return
    failedBackground = failedPath
    if (recoverProc.running) return
    recoverVersion = backgroundVersion
    recoverProc.running = true
  }

  function finishRecovery(path) {
    path = String(path || "").trim()
    var failedPath = failedBackground
    failedBackground = ""
    if (recoverVersion !== backgroundVersion) {
      recoverBackground(failedPath)
      return
    }
    if (!path || path === failedPath) {
      unreadableBackgroundVersion = recoverVersion
    } else {
      setBackground(path, true)
    }
  }

  function setBackground(path, instant) {
    transitionBackground("", path, path, instant, instant)
  }

  function transitionBackground(fromPath, path, finalPath, instant, force) {
    path = String(path || "").trim()
    finalPath = String(finalPath || path).trim()
    fromPath = String(fromPath || "").trim()
    if (!path || (!force && finalPath === currentBackground)) return
    if (path !== preparedBackground) preparedBackground = ""
    preparedBackgroundTimer.stop()
    lastTransitionPath = path
    // The incoming frame gates the reveal, so its size is read first.
    requestNativeSize(path)
    requestNativeSize(fromPath || displayedBackground)
    // The next theme, or its other mode, can have another picture at this path.
    requestNativeSize(finalPath, true)
    currentBackground = finalPath
    backgroundVersion += 1
    failedBackground = ""
    revealStartedVersion = -1

    // OWE draws a video background and fades the last still into it. That
    // still stays on screen until OWE has the first frame and suspends this
    // layer, so the desktop does not show an empty background meanwhile. A
    // running reveal finishes on its incoming still, which OWE fades from.
    if (!instant && !root.suspended && displayedBackground && isVideo(path) && !isVideo(displayedBackground)) return

    revealAnimation.stop()
    revealGraceTimer.stop()
    finishingTransition = false

    // Video frames are not fed through the image-only reveal stack. Switching
    // instantly also avoids decoding two full videos during a transition.
    if (instant || !displayedBackground || isVideo(path) || isVideo(displayedBackground)) {
      oldBackground = ""
      incomingBackground = ""
      preparedBackground = ""
      displayedBackground = finalPath
      displayedVersion += 1
      revealProgress = 1
      return
    }

    oldBackground = fromPath || displayedBackground
    incomingBackground = path
    revealProgress = 0
  }

  function setPendingTheme(colorsB64, shellB64) {
    pendingColorsRaw = Util.decodeBase64(colorsB64)
    pendingShellRaw = Util.decodeBase64(shellB64)
    pendingThemeVersion = backgroundVersion
    pendingThemeFallbackTimer.restart()
  }

  function applyPendingTheme(refreshStill) {
    // Background polling can advance backgroundVersion while a theme switch is
    // pending; the latest theme payload should still apply.
    if (pendingThemeVersion < 0) return
    pendingThemeFallbackTimer.stop()
    Commons.Color.loadColors(pendingColorsRaw)
    // Commons.Color.loadShell also refreshes Style so the type scale flips with the
    // background reveal instead of waiting for a separate reload path.
    Commons.Color.loadShell(pendingShellRaw)
    Style.scheduleRefresh()
    pendingThemeVersion = -1
    pendingColorsRaw = ""
    pendingShellRaw = ""

    // A palette-only refresh can also replace the file or its framing in
    // place. An active reveal will invalidate the base when it finishes;
    // don't reload the outgoing frame underneath it.
    if (refreshStill && currentBackground && !isVideo(currentBackground)) {
      requestNativeSize(currentBackground, true)
      if (!incomingBackground || finishingTransition) displayedVersion += 1
    }
  }

  function transitionBackgroundWithTheme(fromPath, path, finalPath, colorsB64, shellB64) {
    transitionBackground(fromPath, path, finalPath, false, true)
    setPendingTheme(colorsB64, shellB64)
    if (!incomingBackground || revealProgress >= 1) applyPendingTheme()
  }

  // Every screen slides together, so the reveal waits until each one has
  // decoded its incoming frame. A screen that cannot decode in time, or at
  // all, does not hold the others past a short grace; it joins the running
  // reveal once its frame is ready.
  function startReveal(panel) {
    if (!incomingBackground) return
    if (revealStartedVersion === backgroundVersion) {
      panel.maskReady = true
      return
    }
    for (var other of panelVariants.instances) {
      if (!other.incomingReady()) {
        revealGraceTimer.start()
        return
      }
    }
    beginReveal()
  }

  function beginReveal() {
    if (!incomingBackground || revealStartedVersion === backgroundVersion) return
    revealGraceTimer.stop()
    revealStartedVersion = backgroundVersion
    for (var panel of panelVariants.instances) {
      if (panel.incomingReady()) panel.maskReady = true
    }
    applyPendingTheme()
    revealAnimation.restart()
  }

  function finishTransitionWithoutReveal() {
    const panels = panelVariants.instances
    for (let i = 0; i < panels.length; i++) {
      if (!panels[i].incomingAbandoned) return
    }
    revealAnimation.stop()
    displayedBackground = currentBackground || displayedBackground
    displayedVersion += 1
    incomingBackground = ""
    oldBackground = ""
    preparedBackground = ""
    finishingTransition = false
    revealProgress = 1
    applyPendingTheme()
    pruneNativeSizes()
  }

  function maybeFinishTransition() {
    // Multi-monitor resolves and decodes land with real skew (a large panel's
    // cold SVG raster can trail a small one by hundreds of ms), so the shared
    // incoming/old sources are only cleared once EVERY panel's base layer has
    // settled on the final background — clearing on the first ready panel
    // would yank the slower panels back to the old wallpaper.
    if (!finishingTransition) return
    const panels = panelVariants.instances
    for (let i = 0; i < panels.length; i++) {
      if (!panels[i].incomingAbandoned && (!panels[i].baseSettled() || !panels[i].backgroundReady)) return
    }
    incomingBackground = ""
    oldBackground = ""
    preparedBackground = ""
    finishingTransition = false
    pruneNativeSizes()
  }

  onReadyChanged: maybeFinishTransition()

  function prepareBackground(path) {
    path = String(path || "").trim()
    // Only a still that is not already on screen is worth decoding ahead.
    if (!path || isVideo(path) || path === lastTransitionPath || path === displayedBackground) return
    requestNativeSize(path)
    preparedBackground = path
    preparedBackgroundTimer.restart()
  }

  function requestNativeSize(path, refresh) {
    if (!path || String(path).charAt(0) !== "/" || isVideo(path) || (!refresh && nativeSizes[path] !== undefined) || sizeQueue.indexOf(path) !== -1) return
    sizeQueue = sizeQueue.concat([path])
    probeNextSize()
  }

  function probeNextSize() {
    if (sizeProbe.running || sizeQueue.length === 0) return
    sizeProbe.path = sizeQueue[0]
    sizeProbe.command = [
      "bash", "-c",
      "dims=$(magick identify -ping -format '%w %h' -- \"$1\" 2>/dev/null) || dims=''; sig=$(stat -Lc '%y:%s:%i' -- \"$1\" 2>/dev/null) || sig=''; printf '%s\\n%s\\n' \"$dims\" \"$sig\"",
      "_", sizeProbe.path
    ]
    sizeProbe.running = true
  }

  // Each theme switch names fresh snapshot paths, so keep only the sizes of
  // the wallpapers still in play.
  function pruneNativeSizes() {
    var kept = {}
    var paths = [displayedBackground, incomingBackground, oldBackground, preparedBackground]
    for (var i = 0; i < paths.length; i++) {
      if (paths[i] && nativeSizes[paths[i]] !== undefined) kept[paths[i]] = nativeSizes[paths[i]]
    }
    const panels = panelVariants.instances
    for (let i = 0; i < panels.length; i++) {
      for (const path of [panels[i].lastDisplayedPath, panels[i].incomingPath]) {
        if (path && nativeSizes[path] !== undefined) kept[path] = nativeSizes[path]
      }
    }
    nativeSizes = kept
  }

  function openSelector() {
    var payload = JSON.stringify({ source: "backgrounds" })

    // A cloned background may not summon the picker in-process, so it takes
    // the IPC route instead.
    if (!root.shell || !root.shell.summon("omarchy.image-picker", payload))
      Util.execArgv(["omarchy-shell", "shell", "summon", "omarchy.image-picker", payload])
  }

  function openThemeSwitcher() {
    var payload = JSON.stringify({ source: "themes" })

    // A cloned background may not summon the picker in-process, so it takes
    // the IPC route instead.
    if (!root.shell || !root.shell.summon("omarchy.image-picker", payload))
      Util.execArgv(["omarchy-shell", "shell", "summon", "omarchy.image-picker", payload])
  }

  // A small picture of how light the wallpaper is, for a theme's widgets that
  // come in several colors. Kept here so the lock screen has it at once.
  property var shades: null
  readonly property string shadesKey: {
    var sections = [shell?.shellConfig?.desktop, shell?.shellConfig?.lock]
    var wanted = sections.some(function(section) {
      return Util.widgetList(section?.widgets).some(function(widget) { return Array.isArray(widget.color) })
    })
    var signature = nativeSizes[currentBackground]?.signature
    return wanted && signature ? currentBackground + "\n" + signature : ""
  }
  onShadesKeyChanged: readShades()

  function readShades() {
    if (isVideo(currentBackground)) shades = null
    if (!shadesKey || shadesProc.running) return
    shadesProc.key = shadesKey
    shadesProc.command = ["timeout", "5s", "magick", "-define", "jpeg:size=64x64", currentBackground + "[0]",
      "-auto-orient", "-strip", "-colorspace", "LinearGray", "-resize", "32x32", "-depth", "16", "-compress", "none", "pgm:-"]
    shadesProc.running = true
  }

  Process {
    id: shadesProc
    property string key: ""
    stdout: StdioCollector { id: shadesOut }
    onExited: function(exitCode) {
      var values = String(shadesOut.text || "").trim().split(/\s+/)
      root.shades = exitCode !== 0 || values[0] !== "P2" ? null : {
        columns: Number(values[1]), rows: Number(values[2]),
        light: values.slice(4).map(function(value) { return value / 65535 })
      }
      if (root.shadesKey !== key) root.readShades()
    }
  }

  Process {
    id: sizeProbe
    property string path: ""
    stdout: StdioCollector { id: sizeProbeOut }
    onExited: function(exitCode) {
      var lines = String(sizeProbeOut.text || "").split("\n")
      var parts = String(lines[0] || "").trim().split(/\s+/)
      var signature = String(lines[1] || "").trim()
      var width = exitCode === 0 ? parseInt(parts[0], 10) : 0
      var height = exitCode === 0 ? parseInt(parts[1], 10) : 0
      var known = Object.assign({}, root.nativeSizes)
      // An unreadable header records 0x0, which decodes at screen size.
      var probedSig = exitCode === 0 ? signature : ""
      // A switch advances displayedVersion when it hands over the base. Only
      // a late or idle probe may invalidate pixels already on screen.
      var previous = known[path]?.signature
      if (probedSig && previous && previous !== probedSig && path === root.displayedBackground
          && (!root.incomingBackground || root.finishingTransition)) {
        root.displayedVersion += 1
      }
      known[path] = {
        width: width > 0 ? width : 0,
        height: height > 0 ? height : 0,
        signature: probedSig
      }
      root.nativeSizes = known
      root.sizeQueue = root.sizeQueue.filter(function(queued) { return queued !== sizeProbe.path })
      root.probeNextSize()
    }
  }

  Process {
    id: readlinkProc
    command: ["readlink", "-f", root.currentBackgroundLink]
    stdout: StdioCollector {
      onStreamFinished: root.setBackground(String(text || "").trim(), false)
    }
  }

  // The link's target when it exists, or else the theme's first background,
  // so a link left dangling still finds a wallpaper.
  Process {
    id: recoverProc
    command: [
      "bash", "-c",
      'target=$(readlink -f "$1"); if [[ -e $target ]]; then echo "$target"; else ' +
      'find "$2" -maxdepth 1 -type f ! -name "*@*" \\( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" -o -iname "*.svg" \\) | sort | head -n 1; fi',
      "resolve", root.currentBackgroundLink, root.currentThemeBackgrounds
    ]
    stdout: StdioCollector {
      onStreamFinished: root.finishRecovery(text)
    }
  }

  ShellIpc {
    target: "background"

    function refresh(): void {
      root.refreshBackground()
    }

    function set(path: string): void {
      root.setBackground(path, false)
    }

    function setInstant(path: string): void {
      root.setBackground(path, true)
    }

    function setSuspended(value: string): void {
      root.suspended = value === "true"
    }

    function transition(fromPath: string, path: string): void {
      root.transitionBackground(fromPath, path, path, false, false)
    }

    function themeTransition(fromPath: string, path: string, finalPath: string, colorsB64: string, shellB64: string): void {
      root.transitionBackgroundWithTheme(fromPath, path, finalPath, colorsB64, shellB64)
    }

    function prepare(path: string): void {
      root.prepareBackground(path)
    }
  }

  // A prepared frame that no transition claims, say from a theme switch that
  // failed after naming it, must not hold its decoded texture indefinitely.
  Timer {
    id: preparedBackgroundTimer
    interval: 5000
    repeat: false
    onTriggered: root.preparedBackground = ""
  }

  Timer {
    id: revealGraceTimer
    interval: 250
    repeat: false
    onTriggered: root.beginReveal()
  }

  Timer {
    id: pendingThemeFallbackTimer
    interval: 300
    repeat: false
    onTriggered: root.applyPendingTheme()
  }

  NumberAnimation {
    id: revealAnimation
    target: root
    property: "revealProgress"
    from: 0
    to: 1
    duration: Style.duration(840)
    easing.type: Easing.OutCubic
    onFinished: {
      if (root.incomingBackground) {
        // After a video was chosen during the reveal, the incoming still
        // stays until OWE takes the background.
        root.displayedBackground = root.currentBackground && !root.isVideo(root.currentBackground)
          ? root.currentBackground : root.incomingBackground
        root.displayedVersion += 1
        root.finishingTransition = true
      }
      root.revealProgress = 1
      // A base already holding the new background stays ready, so no
      // change of ready would end the transition.
      Qt.callLater(root.maybeFinishTransition)
    }
  }

  Component.onCompleted: refreshBackground()

  // Freeze the per-screen pixels and framing before the next wallpaper resolves.
  function introFrames() {
    const frames = {}
    for (const panel of panelVariants.instances) {
      const frame = panel.introFrame()
      if (frame) frames[panel.modelData.name] = frame
    }
    return frames
  }

  Variants {
    id: panelVariants
    model: Quickshell.screens

    PanelWindow {
      id: panel
      required property var modelData

      screen: modelData
      visible: !root.suspended
      anchors { top: true; bottom: true; left: true; right: true }

      color: "transparent"
      // Keep render updates enabled. The background layer has been observed to
      // lose its committed buffer while parked with updatesEnabled=false,
      // leaving a black desktop until omarchy-shell is restarted. A still
      // wallpaper costs nothing to keep enabled. OWE manages video layers.
      updatesEnabled: true

      property int readyFrames: 0
      readonly property var displayedResolution: displayedResolver
      readonly property bool backgroundReady: displayedResolver.ready && lastDisplayedCanonical === root.displayedBackground
        && lastDisplayedVersion === root.displayedVersion && base.ready && readyFrames >= 2
      onBackgroundReadyChanged: root.maybeFinishTransition()
      readonly property bool backgroundFailed: base.failed || (displayedResolver.ready && !displayedResolver.resolvedPath)

      FrameAnimation {
        running: base.ready && panel.readyFrames < 2
        onTriggered: panel.readyFrames += 1
      }

      // Frames this window has drawn with the wallpaper loaded. Two, as one
      // without it can still be in flight.
      property int drawnFrames: 0
      Connections {
        target: base.ready && panel.drawnFrames < 2 ? base.Window.window : null
        function onFrameSwapped() {
          panel.drawnFrames += 1
          base.Window.window.update()
        }
      }

      // Decode the wallpaper at the size this screen can show, not the size
      // it was shipped at. With PreserveAspectCrop Qt takes sourceSize as the
      // area to cover, so this is the smallest decode that still fills the
      // screen. Stock wallpapers go up to 10456x3455 (144 MB as RGBA); a
      // 1080p laptop paid all of that for the 8 MB it can display, and paid
      // it up to three times over during a transition. The images wait for
      // the window's size and the wallpaper's native size so nothing is ever
      // decoded at native size first, and a wallpaper smaller than the screen
      // is decoded at its own size rather than scaled up to cover the screen.
      readonly property real effectiveWidth: width > 0 ? width : (modelData && modelData.width > 0 ? modelData.width : 0)
      readonly property real effectiveHeight: height > 0 ? height : (modelData && modelData.height > 0 ? modelData.height : 0)
      readonly property real effectiveDpr: (screen && screen.devicePixelRatio > 0) ? screen.devicePixelRatio : (modelData && modelData.devicePixelRatio > 0 ? modelData.devicePixelRatio : 1)
      readonly property bool sized: effectiveWidth > 0 && effectiveHeight > 0
      readonly property int decodeWidth: sized ? Math.ceil(effectiveWidth * effectiveDpr) : 0
      readonly property int decodeHeight: sized ? Math.ceil(effectiveHeight * effectiveDpr) : 0

      function decodeSize(path) {
        if (!sized || !path) return Qt.size(0, 0)
        var native = root.nativeSizes[path]
        if (native === undefined) return Qt.size(0, 0)
        if (native.width > 0 && (native.width < decodeWidth || native.height < decodeHeight)) return Qt.size(native.width, native.height)
        return Qt.size(decodeWidth, decodeHeight)
      }

      property bool maskReady: false
      // Read the decode status directly; its binding can trail the callback.
      function incomingReady() {
        return root.incomingBackground !== "" && incomingLockedVersion === root.backgroundVersion && incomingFrame.status === Image.Ready
      }

      // Last successful displayed resolution for this panel. It drives the
      // base layer throughout the outgoing reveal and supplies fallback meta
      // for an incoming snapshot whose directory carries no metadata.
      property string lastDisplayedCanonical: ""
      property string lastDisplayedPath: ""
      property int lastDisplayedVersion: 0
      property string lastDisplayedFill: "crop"
      property string lastDisplayedBackdrop: "solid"
      property color lastDisplayedFillColor: Commons.Color.background
      property real lastDisplayedFocalX: 0.5
      property real lastDisplayedFocalY: 0.5
      property bool lastDisplayedResponsive: false

      // Commit incoming pixels with their own metadata once per transition.
      // Keep the outgoing layer while resolving instead of revealing a new
      // image using the previous wallpaper's fill and focal settings.
      property int incomingLockedVersion: -1
      property bool incomingFallbackTried: false
      property bool incomingAbandoned: false
      property string incomingPath: ""
      property string incomingFill: "crop"
      property string incomingBackdrop: "solid"
      property color incomingFillColor: Commons.Color.background
      property real incomingFocalX: 0.5
      property real incomingFocalY: 0.5
      property bool incomingResponsive: false

      function lockIncoming(path, fillMode, backdropMode, tint, fx, fy, responsive) {
        // A raw SVG snapshot cannot decode in WallpaperImage. Leave the lock
        // free for its bounded raster, or keep that raster decoding.
        if (incomingAbandoned || !path || /\.svg$/i.test(path)) return
        if (incomingLockedVersion === root.backgroundVersion) {
          // Between deadlines a snapshot can rescue a stalled variant, or a
          // late variant a broken snapshot. Never replace a ready frame.
          if (!incomingFallbackTried || maskReady || incomingPath === path || incomingFrame.status === Image.Ready) return
        }
        incomingLockedVersion = root.backgroundVersion
        root.requestNativeSize(path)
        incomingPath = path
        incomingFill = fillMode
        incomingBackdrop = backdropMode
        incomingFillColor = tint
        incomingFocalX = fx
        incomingFocalY = fy
        incomingResponsive = responsive === true
        maybeStartReveal()
      }

      // True once this panel's base layer is painting the final background:
      // its resolver has published for the current displayed canonical and
      // the decode is no longer in flight.
      function recoverDisplayedImage() {
        if (!displayedResolver.canonicalOnly && panel.lastDisplayedPath !== root.displayedBackground) {
          // Qt may reject a variant whose header ImageMagick can probe. Retry
          // this screen using the canonical asset rather than the same variant.
          displayedResolver.canonicalOnly = true
        } else {
          root.recoverBackground(root.displayedBackground)
        }
      }

      function tryIncomingFallback() {
        if (!root.incomingBackground || maskReady || incomingAbandoned) return
        if (incomingFallbackTried) {
          // Abandon only this panel and let its base resolve independently.
          // Other panels retain their incoming pixels until their bases settle.
          incomingAbandoned = true
          incomingPath = ""
          root.finishTransitionWithoutReveal()
          root.maybeFinishTransition()
          return
        }
        incomingFallbackTried = true
        lockSnapshotFallback()
        incomingFallbackTimer.restart()
      }

      function lockSnapshotFallback() {
        // Metadata can be read without waiting for variant probing, cold SVG
        // rasterization or edge sampling. Never frame new pixels with old meta.
        if (!incomingFallbackTried || incomingAbandoned || !snapshotResolver.ready || snapshotResolver.usedFallback) return
        lockIncoming(root.incomingBackground, snapshotResolver.fill,
          snapshotResolver.backdrop, snapshotResolver.fillColor,
          snapshotResolver.focalX, snapshotResolver.focalY)
      }

      Timer {
        id: incomingFallbackTimer
        interval: 1500
        repeat: false
        onTriggered: panel.tryIncomingFallback()
      }

      function introFrame() {
        if (base.status !== Image.Ready || !lastDisplayedPath) return null
        return {
          path: lastDisplayedPath,
          version: lastDisplayedVersion,
          fill: lastDisplayedFill,
          backdrop: lastDisplayedBackdrop,
          fillColor: lastDisplayedFillColor,
          focalX: lastDisplayedFocalX,
          focalY: lastDisplayedFocalY,
          responsiveRaster: lastDisplayedResponsive,
          decodeSize: decodeSize(lastDisplayedPath)
        }
      }

      function baseSettled() {
        if (root.displayedBackground === "") return true
        if (!displayedResolver.ready || lastDisplayedCanonical !== root.displayedBackground) return false
        return base.status === Image.Ready || base.status === Image.Error
      }

      function maybeStartReveal() {
        // Join tolerance: a panel whose incoming frame becomes ready after
        // the reveal's first tick still raises its mask at the current
        // spread instead of staying hidden for the rest of the animation.
        if (!incomingReady() || root.revealProgress >= 1 || maskReady) return
        Qt.callLater(function() {
          if (!incomingReady() || root.revealProgress >= 1 || maskReady) return
          root.startReveal(panel)
        })
      }

      WlrLayershell.namespace: "omarchy-background"
      WlrLayershell.layer: WlrLayer.Background
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      exclusionMode: ExclusionMode.Ignore

      BackgroundResolver {
        id: displayedResolver
        canonicalPath: panel.incomingAbandoned ? root.currentBackground : root.displayedBackground
        screenWidth: panel.modelData.width
        screenHeight: panel.modelData.height
        devicePixelRatio: panel.effectiveDpr
        refreshToken: panel.incomingAbandoned ? root.backgroundVersion : root.displayedVersion
        onResolveVersionChanged: {
          if (ready && resolvedPath === "" && canonicalPath !== "" && screenWidth > 0 && screenHeight > 0) {
            // A failed SVG resolution has no Qt image to emit a decode error.
            root.recoverBackground(canonicalPath)
          } else if (ready && resolvedPath !== "") {
            root.requestNativeSize(resolvedPath)
          }
          root.maybeFinishTransition()
        }

        // Even after the reveal deadline, keep the old source until the new
        // one can load. An empty source during the probe would clear it.
        readonly property bool sizedResolution: ready && resolvedPath !== "" && root.nativeSizes[resolvedPath] !== undefined
        onSizedResolutionChanged: {
          if (!sizedResolution) return
          if (resolvedPath !== canonicalPath && resolvedPath === panel.lastDisplayedPath)
            root.requestNativeSize(resolvedPath, true)
          // Publish the new identity last: a synchronous ready signal from
          // the old base would release the incoming layer and prune its size.
          panel.readyFrames = 0
          panel.lastDisplayedPath = resolvedPath
          panel.lastDisplayedFill = fill
          panel.lastDisplayedBackdrop = backdrop
          panel.lastDisplayedFillColor = fillColor
          panel.lastDisplayedFocalX = focalX
          panel.lastDisplayedFocalY = focalY
          panel.lastDisplayedResponsive = responsiveRaster
          panel.lastDisplayedVersion = refreshToken
          panel.lastDisplayedCanonical = canonicalPath
        }
      }

      BackgroundResolver {
        id: snapshotResolver
        canonicalPath: root.incomingBackground !== "" ? root.currentBackground : ""
        screenWidth: panel.modelData.width
        screenHeight: panel.modelData.height
        devicePixelRatio: panel.effectiveDpr
        refreshToken: root.backgroundVersion
        metadataOnly: true
        onResolveVersionChanged: panel.lockSnapshotFallback()
      }

      // A theme switch hands transitionBackground a snapshot copy for pixels
      // while root.currentBackground already holds the real post-swap
      // canonical, whose directory carries the variants and metadata — so the
      // incoming layer resolves against the final path and only falls back to
      // the snapshot when that resolve fails or has not landed yet.
      BackgroundResolver {
        id: incomingResolver
        canonicalPath: root.incomingBackground ? root.currentBackground || root.incomingBackground : ""
        screenWidth: panel.modelData.width
        screenHeight: panel.modelData.height
        devicePixelRatio: panel.effectiveDpr
        // A forced theme transition can keep the canonical string identical
        // while re-rendering its content in place; keying on the version
        // guarantees a fresh resolve for every transition.
        refreshToken: root.backgroundVersion
        onResolveVersionChanged: {
          if (!ready || root.incomingBackground === "") return
          panel.lockIncoming(usedFallback || resolvedPath === canonicalPath ? root.incomingBackground : resolvedPath, fill, backdrop, fillColor, focalX, focalY, responsiveRaster)
        }
      }

      // Keep the already-decoded per-screen pixels beneath the reveal. The
      // canonical snapshot can differ from this variant, and the old theme
      // directory may already have been replaced. Only advance the base once
      // the reveal finishes; no outgoing source needs to be decoded again.
      BackgroundMedia {
        id: base
        anchors.fill: parent
        path: panel.lastDisplayedPath
        version: panel.lastDisplayedVersion
        fill: panel.lastDisplayedFill
        backdrop: panel.lastDisplayedBackdrop
        fillColor: panel.lastDisplayedFillColor
        focalX: panel.lastDisplayedFocalX
        focalY: panel.lastDisplayedFocalY
        responsiveRaster: panel.lastDisplayedResponsive
        cached: true
        retainWhileLoading: !panel.maskReady
        constrainDecode: true
        decodeSize: panel.decodeSize(panel.lastDisplayedPath)
        onFailedChanged: if (failed) panel.recoverDisplayedImage()
        onStatusChanged: {
          panel.readyFrames = 0
          root.maybeFinishTransition()
        }
      }

      Item {
        id: incomingLayer
        anchors.fill: parent
        visible: root.incomingBackground !== "" && incomingFrame.status === Image.Ready && (root.revealProgress >= 1 || panel.maskReady)
        // The mask stays on until the base takes over: turning the layer off
        // as the reveal ends redraws the frame unmasked mid-transition.
        layer.enabled: root.incomingBackground !== "" && panel.maskReady
        layer.smooth: true
        layer.effect: MultiEffect {
          maskEnabled: true
          maskSource: revealMask
          maskThresholdMin: 0.5
          maskSpreadAtMin: 0.02
        }

        WallpaperImage {
          id: incomingFrame
          anchors.fill: parent
          // Lock the resolved pixels and metadata for the whole reveal.
          // Canonical raster snapshots retain the predecoded preparation;
          // variants and SVG rasters come from the per-screen resolver.
          readonly property string framePath: panel.incomingPath || root.preparedBackground
          path: framePath
          useSourceSizeCap: true
          constrainDecode: true
          decodeSize: panel.decodeSize(framePath)
          fill: panel.incomingFill
          backdrop: panel.incomingBackdrop
          fillColor: panel.incomingFillColor
          focalX: panel.incomingFocalX
          focalY: panel.incomingFocalY
          responsiveRaster: panel.incomingResponsive
          asynchronous: true
          cache: false
          smooth: true
          mipmap: true
          onStatusChanged: panel.maybeStartReveal()
        }
      }

      Item {
        id: revealMask
        anchors.fill: parent
        visible: false
        // Only allocate the full-screen mask layer while a transition is active.
        layer.enabled: root.incomingBackground !== ""

        readonly property real slant: -0.18
        readonly property real centerTop: width / 2 - slant * height / 2
        readonly property real centerBottom: width / 2 + slant * height / 2
        readonly property real reach: width / 2 + Math.abs(slant) * height / 2 + 4
        readonly property real spread: reach * root.revealProgress

        Shape {
          anchors.fill: parent
          antialiasing: true
          preferredRendererType: Shape.CurveRenderer
          ShapePath {
            fillColor: "white"
            strokeColor: "transparent"
            startX: revealMask.centerTop - revealMask.spread; startY: 0
            PathLine { x: revealMask.centerTop + revealMask.spread; y: 0 }
            PathLine { x: revealMask.centerBottom + revealMask.spread; y: revealMask.height }
            PathLine { x: revealMask.centerBottom - revealMask.spread; y: revealMask.height }
            PathLine { x: revealMask.centerTop - revealMask.spread; y: 0 }
          }
        }
      }

      Connections {
        target: root
        function onIncomingBackgroundChanged() {
          panel.maskReady = false
          panel.incomingLockedVersion = -1
          panel.incomingFallbackTried = false
          panel.incomingAbandoned = false
          panel.incomingPath = ""
          if (root.incomingBackground) incomingFallbackTimer.restart()
          else incomingFallbackTimer.stop()
          panel.maybeStartReveal()
        }
      }

      DesktopClicks { service: root }
    }
  }

  // OWE's video layer takes no clicks, and this service's own layer is hidden
  // under it while a video plays. A clear layer above the video and below
  // every window keeps the desktop's double-clicks working meanwhile.
  Variants {
    model: Quickshell.screens

    PanelWindow {
      required property var modelData

      screen: modelData
      visible: root.suspended
      color: "transparent"
      anchors { top: true; bottom: true; left: true; right: true }
      exclusionMode: ExclusionMode.Ignore
      WlrLayershell.namespace: "omarchy-background"
      WlrLayershell.layer: WlrLayer.Bottom
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

      DesktopClicks { service: root }
    }
  }

  // What lies on every wallpaper, still or video.
  // Inline components do not see this file's ids, so each one is handed the service.
  component DesktopClicks: MouseArea {
    required property var service
    anchors.fill: parent
    acceptedButtons: Qt.LeftButton | Qt.RightButton
    onDoubleClicked: function(mouse) {
      if (mouse.button === Qt.RightButton) service.openThemeSwitcher()
      else service.openSelector()
      mouse.accepted = true
    }

    // The bar's color, carried around the desktop by a theme's [bar] frame.
    Rectangle {
      anchors.fill: parent
      visible: border.width > 0
      color: "transparent"
      border { width: Style.bar.frame; color: Commons.Color.bar.background }
    }
  }
}
