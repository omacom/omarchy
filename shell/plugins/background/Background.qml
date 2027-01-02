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
  property var seenPathSignatures: ({})
  property var sizeQueue: []
  property bool finishingTransition: false
  property int backgroundVersion: 0
  property int reloadVersion: 0
  property bool reloadVersionPending: false
  property int revealStartedVersion: -1
  property int pendingThemeVersion: -1
  property string pendingColorsRaw: ""
  property string pendingShellRaw: ""
  property real revealProgress: 1
  // The transition style picked at random for each still-to-still switch.
  // Kept in sync across every screen so all monitors reveal together.
  property string revealKind: ""
  property string lastRevealKind: ""
  // Where the circle transitions start, as a share of the screen. Picked
  // with the kind so each switch grows from a different place.
  property real revealCenterX: 0.5
  property real revealCenterY: 0.5
  // The angle wipe and wave sweep along, in degrees. Picked with the kind
  // so each switch travels a different way, diagonals included.
  property real revealAngle: 0
  // The wave's strength and wiggle count for this switch: amplitude as a
  // share of the screen's smaller side, frequency in cycles per diagonal.
  property real revealWaveAmp: 0.07
  property real revealWaveFreq: 2

  function pickRevealKind() {
    var kinds = ["band", "wipe", "wave", "grow", "outer", "fade"]
    var k
    do {
      k = kinds[Math.floor(Math.random() * kinds.length)]
    } while (k === root.lastRevealKind && kinds.length > 1)
    root.lastRevealKind = k
    root.revealCenterX = 0.15 + Math.random() * 0.7
    root.revealCenterY = 0.15 + Math.random() * 0.7
    root.revealAngle = Math.floor(Math.random() * 360)
    root.revealWaveAmp = 0.03 + Math.random() * 0.09
    root.revealWaveFreq = 1 + Math.floor(Math.random() * 3)
    return k
  }
  readonly property bool ready: {
    if (isVideo(displayedBackground)) return true
    if (backgrounds.instances.length === 0) return false
    for (var panel of backgrounds.instances) {
      if (!panel.backgroundReady) return false
    }
    return true
  }
  // The boot cover waits until the wallpaper is drawn, as clearing over one that
  // is only loaded shows black for a frame. An unreadable wallpaper must not hold
  // it after recovery fails.
  readonly property bool startupReady: isVideo(displayedBackground) || (backgrounds.instances.length > 0
    && backgrounds.instances.every(panel => panel.drawnFrames >= 2
      || (panel.backgroundFailed && unreadableBackgroundVersion === backgroundVersion)))

  function isVideo(path) {
    return Util.isVideoPath(path)
  }

  function imageUrl(path) {
    return Util.fileUrl(path)
  }

  function panelForScreen(screen) {
    if (!screen) return null
    for (var panel of backgrounds.instances) {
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
    if (!panel || !panel.backgroundReady) return null
    var size = panel.decodeSize(path)
    if (size.width <= 0 || size.height <= 0) return null
    return {
      version: reloadVersion,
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
    var meta = nativeSizes[path]
    if (meta === undefined) return sizeProbe.running || sizeQueue.indexOf(path) !== -1
    if (signature && (!meta.signature || meta.signature !== signature)) return false
    var size = panel.decodeSize(path)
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
      if (instant || reloadVersionPending) {
        reloadVersion += 1
        reloadVersionPending = false
      }
      revealProgress = 1
      return
    }

    oldBackground = fromPath || displayedBackground
    incomingBackground = path
    revealProgress = 0
    revealKind = pickRevealKind()
  }

  function setPendingTheme(colorsB64, shellB64) {
    pendingColorsRaw = Util.decodeBase64(colorsB64)
    pendingShellRaw = Util.decodeBase64(shellB64)
    pendingThemeVersion = backgroundVersion
    pendingThemeFallbackTimer.restart()
  }

  function applyPendingTheme() {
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
    for (var other of backgrounds.instances) {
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
    for (var panel of backgrounds.instances) {
      if (panel.incomingReady()) panel.maskReady = true
    }
    applyPendingTheme()
    revealAnimation.restart()
  }

  // The incoming frame stays over the base until the base has drawn the new
  // background on every screen. Ending it when the first screen is ready
  // left a larger screen, still decoding, black for a moment.
  function maybeFinishTransition() {
    if (!finishingTransition || !ready) return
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

  function requestNativeSize(path, again) {
    if (!path || String(path).charAt(0) !== "/" || isVideo(path) || (!again && nativeSizes[path] !== undefined) || sizeQueue.indexOf(path) !== -1) return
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
      if (probedSig && path.indexOf("/background-transitions/") === -1) {
        var prevSig = root.seenPathSignatures[path]
        if (prevSig !== undefined && prevSig !== probedSig) {
          // Probing an incoming or prepared wallpaper must not bump reloadVersion
          // while base still shows the outgoing still, or base clears to
          // transparent mid-transition. Apply the bump when base switches.
          if ((root.incomingBackground && !root.finishingTransition) || path !== root.displayedBackground) {
            root.reloadVersionPending = true
          } else {
            root.reloadVersion += 1
            root.reloadVersionPending = false
          }
        }
        root.seenPathSignatures[path] = probedSig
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
      'find "$2" -maxdepth 1 -type f \\( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \\) | sort | head -n 1; fi',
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
        if (root.reloadVersionPending) {
          root.reloadVersion += 1
          root.reloadVersionPending = false
        }
        root.finishingTransition = true
      }
      root.revealProgress = 1
      // A base already holding the new background stays ready, so no
      // change of ready would end the transition.
      Qt.callLater(root.maybeFinishTransition)
    }
  }

  Component.onCompleted: refreshBackground()

  Variants {
    id: backgrounds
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

      property bool maskReady: false
      // A function, not a binding: onStatusChanged can run before a binding
      // on the same status has caught up.
      function incomingReady() {
        return root.incomingBackground !== "" && incomingFrame.status === Image.Ready
      }
      property int readyFrames: 0
      readonly property bool backgroundReady: base.ready && readyFrames >= 2
      readonly property bool backgroundFailed: base.failed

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

      function maybeStartReveal() {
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

      // OWE owns video backgrounds. This layer draws stills, and stays empty
      // behind a video so OWE's own layer shows through.
      BackgroundMedia {
        id: base
        anchors.fill: parent
        path: root.displayedBackground
        version: root.reloadVersion
        cached: true
        constrainDecode: true
        decodeSize: panel.decodeSize(root.displayedBackground)
        onFailedChanged: if (failed) root.recoverBackground(path)
        onReadyChanged: panel.readyFrames = 0
      }

      Image {
        id: oldFrame
        anchors.fill: parent
        readonly property size decode: panel.decodeSize(root.oldBackground)
        source: decode.width > 0 ? root.imageUrl(root.oldBackground) : ""
        sourceSize.width: decode.width
        sourceSize.height: decode.height
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        cache: false
        smooth: true
        mipmap: true
        visible: root.oldBackground !== "" && root.revealProgress < 1
        onStatusChanged: panel.maybeStartReveal()
      }

      Item {
        id: incomingLayer
        anchors.fill: parent
        visible: root.incomingBackground !== "" && incomingFrame.status === Image.Ready && (root.revealProgress >= 1 || panel.maskReady)
        // The mask stays on until the base takes over: turning the layer off
        // as the reveal ends redraws the frame unmasked mid-transition.
        layer.enabled: root.incomingBackground !== "" && panel.maskReady && root.revealKind !== "fade"
        layer.smooth: true
        // fade: plain opacity crossfade, no mask.
        opacity: root.revealKind === "fade" ? root.revealProgress : 1
        layer.effect: MultiEffect {
          maskEnabled: true
          maskSource: revealMask
          maskThresholdMin: 0.5
          maskSpreadAtMin: 0.02
          // outer: mask inverted, so the shrinking circle hides the new image
          // and it arrives from the edges toward the middle.
          maskInverted: root.revealKind === "outer"
        }

        Image {
          id: incomingFrame
          anchors.fill: parent
          // The same URL and size as a prepared frame keeps its decoded
          // image, so a transition to it can reveal at once.
          readonly property string framePath: root.incomingBackground || root.preparedBackground
          readonly property size decode: panel.decodeSize(framePath)
          source: decode.width > 0 ? root.imageUrl(framePath) : ""
          sourceSize.width: decode.width
          sourceSize.height: decode.height
          fillMode: Image.PreserveAspectCrop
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
        // Wipe and wave sweep along the switch's random angle: u is the
        // travel direction, perp the front line, sweep where the front
        // sits. Both fronts are long enough to cover the corners, and run
        // a full diagonal behind themselves so the entry side is all in.
        readonly property real diag: Math.sqrt(Math.pow(width, 2) + Math.pow(height, 2))
        readonly property real uX: Math.cos(root.revealAngle * Math.PI / 180)
        readonly property real uY: Math.sin(root.revealAngle * Math.PI / 180)
        readonly property real pX: -uY
        readonly property real pY: uX
        readonly property real sweep: diag * (root.revealProgress - 0.5)
        readonly property real waveAmp: Math.min(width, height) * root.revealWaveAmp * Math.sin(Math.PI * root.revealProgress)

        function wipePath() {
          var cx = width / 2 + uX * sweep, cy = height / 2 + uY * sweep
          var x1 = cx + pX * diag, y1 = cy + pY * diag
          var x2 = cx - pX * diag, y2 = cy - pY * diag
          var bx = uX * diag * 2, by = uY * diag * 2
          return "M" + x1 + " " + y1 + " L" + x2 + " " + y2 + " L" + (x2 - bx) + " " + (y2 - by) + " L" + (x1 - bx) + " " + (y1 - by) + " Z"
        }

        // Forty points along the front ride a sine across the sweep, phase
        // turning as it moves, so the edge curves smoothly end to end.
        function wavePath() {
          var cx = width / 2 + uX * sweep, cy = height / 2 + uY * sweep
          var d = ""
          var steps = 40
          for (var k = 0; k <= steps; k++) {
            var a = -diag + 2 * diag * k / steps
            var off = waveAmp * Math.sin(a / diag * 6.283 * root.revealWaveFreq + root.revealProgress * 6.283)
            var x = cx + pX * a + uX * off, y = cy + pY * a + uY * off
            d += (k === 0 ? "M" : " L") + x.toFixed(1) + " " + y.toFixed(1)
          }
          var x1 = cx + pX * diag, y1 = cy + pY * diag
          var x2 = cx - pX * diag, y2 = cy - pY * diag
          var bx = uX * diag * 2, by = uY * diag * 2
          d += " L" + (x1 - bx).toFixed(1) + " " + (y1 - by).toFixed(1) + " L" + (x2 - bx).toFixed(1) + " " + (y2 - by).toFixed(1) + " Z"
          return d
        }
        // (wave geometry lives with the sweep helpers above.)
        // grow / outer: a smooth circle from the switch's random point. Its
        // full radius reaches the farthest corner, so the ends cover all.
        readonly property real cx: width * root.revealCenterX
        readonly property real cy: height * root.revealCenterY
        readonly property real coverR: Math.sqrt(Math.pow(Math.max(cx, width - cx), 2) + Math.pow(Math.max(cy, height - cy), 2))
        readonly property real growR: coverR * root.revealProgress
        readonly property real outerR: coverR * (1 - root.revealProgress)

        // band: today's slanted centre-open wipe, unchanged. The active
        // shape paints white into the mask; the others stay transparent.
        Shape {
          anchors.fill: parent
          antialiasing: true
          preferredRendererType: Shape.CurveRenderer
          ShapePath {
            fillColor: root.revealKind === "band" ? "white" : "transparent"
            strokeColor: "transparent"
            startX: revealMask.centerTop - revealMask.spread; startY: 0
            PathLine { x: revealMask.centerTop + revealMask.spread; y: 0 }
            PathLine { x: revealMask.centerBottom + revealMask.spread; y: revealMask.height }
            PathLine { x: revealMask.centerBottom - revealMask.spread; y: revealMask.height }
            PathLine { x: revealMask.centerTop - revealMask.spread; y: 0 }
          }
        }

        // wipe: a straight front sweeping along the random angle.
        Shape {
          anchors.fill: parent
          antialiasing: true
          preferredRendererType: Shape.CurveRenderer
          ShapePath {
            fillColor: root.revealKind === "wipe" ? "white" : "transparent"
            strokeColor: "transparent"
            PathSvg { path: root.revealKind === "wipe" ? revealMask.wipePath() : "" }
          }
        }

        // wave: a smooth wavy front sweeping along the random angle.
        Shape {
          anchors.fill: parent
          antialiasing: true
          preferredRendererType: Shape.CurveRenderer
          ShapePath {
            fillColor: root.revealKind === "wave" ? "white" : "transparent"
            strokeColor: "transparent"
            PathSvg { path: root.revealKind === "wave" ? revealMask.wavePath() : "" }
          }
        }

        // grow: a smooth circle expanding from the switch's random point.
        // Four cubic quarter-arcs (kappa 0.5523) make the round edge.
        Shape {
          anchors.fill: parent
          antialiasing: true
          preferredRendererType: Shape.CurveRenderer
          ShapePath {
            fillColor: root.revealKind === "grow" ? "white" : "transparent"
            strokeColor: "transparent"
            startX: revealMask.cx + revealMask.growR; startY: revealMask.cy
            PathCubic { x: revealMask.cx; y: revealMask.cy + revealMask.growR; control1X: revealMask.cx + revealMask.growR; control1Y: revealMask.cy + revealMask.growR * 0.5523; control2X: revealMask.cx + revealMask.growR * 0.5523; control2Y: revealMask.cy + revealMask.growR }
            PathCubic { x: revealMask.cx - revealMask.growR; y: revealMask.cy; control1X: revealMask.cx - revealMask.growR * 0.5523; control1Y: revealMask.cy + revealMask.growR; control2X: revealMask.cx - revealMask.growR; control2Y: revealMask.cy + revealMask.growR * 0.5523 }
            PathCubic { x: revealMask.cx; y: revealMask.cy - revealMask.growR; control1X: revealMask.cx - revealMask.growR; control1Y: revealMask.cy - revealMask.growR * 0.5523; control2X: revealMask.cx - revealMask.growR * 0.5523; control2Y: revealMask.cy - revealMask.growR }
            PathCubic { x: revealMask.cx + revealMask.growR; y: revealMask.cy; control1X: revealMask.cx + revealMask.growR * 0.5523; control1Y: revealMask.cy - revealMask.growR; control2X: revealMask.cx + revealMask.growR; control2Y: revealMask.cy - revealMask.growR * 0.5523 }
          }
        }

        // outer: a smooth circle shrinking away from the switch's random
        // point, so the new image arrives from the edges toward it. Mask
        // is inverted.
        Shape {
          anchors.fill: parent
          antialiasing: true
          preferredRendererType: Shape.CurveRenderer
          ShapePath {
            fillColor: root.revealKind === "outer" ? "white" : "transparent"
            strokeColor: "transparent"
            startX: revealMask.cx + revealMask.outerR; startY: revealMask.cy
            PathCubic { x: revealMask.cx; y: revealMask.cy + revealMask.outerR; control1X: revealMask.cx + revealMask.outerR; control1Y: revealMask.cy + revealMask.outerR * 0.5523; control2X: revealMask.cx + revealMask.outerR * 0.5523; control2Y: revealMask.cy + revealMask.outerR }
            PathCubic { x: revealMask.cx - revealMask.outerR; y: revealMask.cy; control1X: revealMask.cx - revealMask.outerR * 0.5523; control1Y: revealMask.cy + revealMask.outerR; control2X: revealMask.cx - revealMask.outerR; control2Y: revealMask.cy + revealMask.outerR * 0.5523 }
            PathCubic { x: revealMask.cx; y: revealMask.cy - revealMask.outerR; control1X: revealMask.cx - revealMask.outerR; control1Y: revealMask.cy - revealMask.outerR * 0.5523; control2X: revealMask.cx - revealMask.outerR * 0.5523; control2Y: revealMask.cy - revealMask.outerR }
            PathCubic { x: revealMask.cx + revealMask.outerR; y: revealMask.cy; control1X: revealMask.cx + revealMask.outerR * 0.5523; control1Y: revealMask.cy - revealMask.outerR; control2X: revealMask.cx + revealMask.outerR; control2Y: revealMask.cy - revealMask.outerR * 0.5523 }
          }
        }
      }

      Connections {
        target: root
        function onIncomingBackgroundChanged() {
          panel.maskReady = false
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
