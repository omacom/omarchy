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
  property int revealStartedVersion: -1
  property int pendingThemeVersion: -1
  property string pendingColorsRaw: ""
  property string pendingShellRaw: ""
  property real revealProgress: 1
  readonly property bool ready: {
    if (isVideo(displayedBackground)) return true
    if (!needsQt) return suspended || drawnKey === wantedKey
    if (backgrounds.instances.length === 0) return false
    for (var panel of backgrounds.instances) {
      if (!panel.backgroundReady) return false
    }
    return true
  }
  // An unreadable wallpaper must not hold the boot cover after recovery fails.
  readonly property bool startupReady: ready || (unreadableBackgroundVersion === backgroundVersion
    && backgrounds.instances.length > 0
    && backgrounds.instances.every(panel => panel.backgroundReady || panel.backgroundFailed))

  // --- The light painter ---
  //
  // A Qt window as large as the screen holds several buffers of that size, even
  // for a picture that never changes, and a transition holds many more.
  // The painter hands the picture to the compositor once and keeps nothing, and
  // moves a transition with ordinary memory that it gives back. It is a thread
  // of the shell, from the optional QML module LightWallpaper.
  // The panels below exist only when it is missing or cannot do its job.

  // What the desktop should show. The version changes when the file behind the
  // same path may have.
  readonly property string wantedKey: displayedBackground + "\n" + reloadVersion
  // What the painter has put on every screen.
  property string drawnKey: ""
  // The painter could not read this one. Qt knows more kinds of pictures.
  property string unreadablePath: ""
  // The painter ended or does not answer, so Qt draws until it is back.
  property bool painterFailed: false
  property int painterTries: 0
  property int painterRequest: 0
  // What the last request will have drawn, or "" for a transition.
  property string painterRequestKey: ""
  // The painter moves this transition, not the panels. Stays until all is done.
  property bool painterReveals: false

  // The painter draws only the picture, not a theme's [bar] frame around it.
  readonly property bool framed: Style.bar.frame > 0
  readonly property bool needsQt: painterFailed || framed || unreadablePath !== ""
    && (unreadablePath === displayedBackground || unreadablePath === incomingBackground)
  readonly property bool painterCan: !framed && displayedBackground !== "" && !isVideo(displayedBackground)
    && unreadablePath !== displayedBackground && painterTries < 4
  // Its last picture stays up until the panels have drawn theirs.
  property bool painterLingers: false
  readonly property bool painterWanted: painterCan || painterLingers && !suspended && !isVideo(displayedBackground)
  // The panels wait for the end of a transition that the painter moves.
  readonly property bool panelsNeeded: painterReveals && !finishingTransition ? false
    : needsQt || !suspended && incomingBackground !== "" && !painterReveals

  onWantedKeyChanged: paint()
  onPainterCanChanged: {
    painterLingers = !painterCan && painterRunning
    drawnKey = ""
    paint()
    Qt.callLater(updatePainter)
  }
  onStartupReadyChanged: Qt.callLater(updatePainter)
  onReloadVersionChanged: unreadablePath = ""
  // Without the frame again, the panels stay until the painter has drawn.
  onFramedChanged: if (framed) painterFailed = true
  onPainterWantedChanged: Qt.callLater(updatePainter)
  onPreparedBackgroundChanged: {
    if (painterRunning) painter.write(preparedBackground ? "prepare " + preparedBackground + "\n" : "forget\n")
    if (suspended && !preparedBackground) paint()
  }
  // The painter's picture would lie over OWE's video.
  onSuspendedChanged: {
    if (suspended && painterRunning) {
      painterTimeout.stop()
      painterDrawn.stop()
      // No answer to what was asked before counts now.
      painterRequest += 1
      drawnKey = ""
      painter.write("hide\n")
      // Nobody sees the rest of the transition.
      if (painterReveals && !finishingTransition) finishReveal()
    }
    paint()
  }

  function updatePainter() {
    if (startupReady && !(painterReveals && !finishingTransition)) painterLingers = false
    if (painterRunning === painterWanted) return
    if (!painterWanted) drawnKey = ""
    if (painter) painter.running = painterWanted
    if (painterWanted && !painterRunning) painterGone()
  }

  function paint() {
    if (!painterRunning || !painterCan || drawnKey === wantedKey) return
    // A transition that still moves ends with this.
    if (painterReveals && !finishingTransition) return
    // Ready for the moment the video ends.
    if (suspended) {
      painter.write("forget\nprepare " + displayedBackground + "\n")
      return
    }
    painterRequest += 1
    painterRequestKey = wantedKey
    painter.write("show " + painterRequest + " " + displayedBackground + "\n")
    painterTimeout.restart()
  }

  // Whether the painter takes over the transition that was just set up.
  function painterTakesReveal() {
    if (!painterRunning || !painterCan || suspended || needsQt || drawnKey === "") return false
    painterRequest += 1
    painterRequestKey = ""
    painter.write("reveal " + painterRequest + " " + revealAnimation.duration + " " + incomingBackground + "\n")
    painterTimeout.restart()
    return true
  }

  function painterSaid(line) {
    var words = String(line).split(" ")
    if (words[0] === "click") {
      if (words[1] === "right") openThemeSwitcher()
      else openSelector()
      return
    }
    // An answer to an earlier request says nothing about this one.
    if (Number(words[1]) !== painterRequest) return
    if (words[0] === "started") {
      if (!painterReveals || finishingTransition) return
      revealStartedVersion = backgroundVersion
      applyPendingTheme()
    } else if (words[0] === "ready") {
      painterTimeout.stop()
      // With animations off there is no start to wait for.
      applyPendingTheme()
      painterDrawn.restart()
    } else if (words[0] === "failed") {
      painterTimeout.stop()
      var path = painterReveals && !finishingTransition ? incomingBackground : displayedBackground
      console.warn("light-wallpaper: " + words.slice(2).join(" ") + ": " + path)
      unreadablePath = path
      panelsTakeReveal()
    }
  }

  // The panels start over with a transition that the painter did not finish.
  function panelsTakeReveal() {
    if (!painterReveals) return
    painterReveals = false
    revealStartedVersion = -1
  }

  function painterGone() {
    painterLingers = false
    drawnKey = ""
    painterTimeout.stop()
    painterDrawn.stop()
    if (!painterWanted) {
      // A video took over. Nobody sees the rest of the transition.
      if (painterReveals) finishReveal()
      return
    }
    painterFailed = true
    panelsTakeReveal()
    painterTries += 1
    if (painterTries < 4) painterRestart.restart()
    else console.warn("light-wallpaper ended " + painterTries + " times; the shell draws the wallpaper itself")
  }

  // Without the module, or with one that does not fit this version of Qt, the
  // panels draw everything.
  property var painter: null
  readonly property bool painterRunning: painter !== null && painter.running
  onPainterRunningChanged: painterRunning ? paint() : painterGone()

  function loadPainter() {
    var component = Qt.createComponent("LightPainter.qml")
    if (component.status === Component.Ready) painter = component.createObject(root)
    if (!painter) {
      var error = component.errorString().trim()
      if (error.indexOf("is not installed") === -1) console.warn("light-wallpaper: " + error)
      painterTries = 4
      painterFailed = true
    }
  }

  Connections {
    target: root.painter
    function onSaid(line) { root.painterSaid(line) }
  }

  // The compositor has the picture; a few frames later it is on the screen.
  Timer {
    id: painterDrawn
    interval: 50
    onTriggered: {
      if (root.painterReveals && !root.finishingTransition) {
        // A theme switch reveals a snapshot and ends on the picture itself,
        // which is then drawn over it.
        root.drawnKey = root.incomingBackground + "\n" + root.reloadVersion
        root.finishReveal()
        return
      }
      // The panels have taken over meanwhile.
      if (!root.painterCan) return
      root.drawnKey = root.painterRequestKey
      root.painterFailed = false
    }
  }

  Timer {
    id: painterTimeout
    interval: 5000
    onTriggered: {
      console.warn("light-wallpaper does not answer")
      root.painterFailed = true
      root.panelsTakeReveal()
    }
  }

  Timer {
    id: painterRestart
    interval: 2000
    onTriggered: root.updatePainter()
  }

  // Ends that lie far apart are no reason to give up.
  Timer {
    interval: 600000
    repeat: true
    running: root.painterTries > 0 && root.painterTries < 4
    onTriggered: root.painterTries = 0
  }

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

  // The lock screen blurs the wallpaper until no detail is left, so it needs only
  // a small copy. This one stays decoded, and the lock finds it in Qt's cache.
  Variants {
    id: lockStills
    model: Quickshell.screens

    Image {
      required property var modelData
      readonly property string path: root.painterWanted && !root.suspended && !root.needsQt ? root.displayedBackground : ""
      readonly property size size: root.lockStillSize(path, modelData)

      visible: false
      // The lock asks for the same address, which is what the cache goes by.
      source: size.width > 0 ? root.imageUrl(path) + (root.reloadVersion ? "?v=" + root.reloadVersion : "") : ""
      sourceSize: size
      fillMode: Image.PreserveAspectCrop
      asynchronous: true
      cache: true
    }
  }

  function lockStillSize(path, screen) {
    var full = nativeSizes[path]
    if (!path || !screen || full === undefined) return Qt.size(0, 0)
    var width = Math.ceil(screen.width / 4)
    var height = Math.ceil(screen.height / 4)
    if (full.width > 0 && (full.width < width || full.height < height)) return Qt.size(full.width, full.height)
    return Qt.size(width, height)
  }

  function lockStillFor(screen) {
    for (var still of lockStills.instances) {
      if (still.modelData === screen || still.modelData.name === screen.name) return still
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
    if (displayedBackground !== path) return null
    var meta = nativeSizes[path]
    if (!meta || !meta.signature || meta.signature !== signature) return null
    if (!needsQt) {
      var still = lockStillFor(screen)
      if (!still || still.status !== Image.Ready) return null
      return { version: reloadVersion, width: still.size.width, height: still.size.height, ready: true }
    }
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
    if (!needsQt) {
      if (displayedBackground === "") return readlinkProc.running
      var still = lockStillFor(screen)
      if (!still || still.status === Image.Ready || still.status === Image.Error) return false
      return still.status === Image.Loading || sizeProbe.running || sizeQueue.indexOf(path) !== -1
    }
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
    if (instant) reloadVersion += 1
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
    // Nor does anybody see one behind a video.
    if (instant || suspended && !needsQt || !displayedBackground || isVideo(path) || isVideo(displayedBackground)) {
      oldBackground = ""
      incomingBackground = ""
      preparedBackground = ""
      painterReveals = false
      displayedBackground = finalPath
      revealProgress = 1
      return
    }

    oldBackground = fromPath || displayedBackground
    // Before the incoming one, which would bring up the panels.
    painterReveals = !needsQt
    incomingBackground = path
    revealProgress = 0
    painterReveals = painterTakesReveal()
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
    // First this one, or the panels would go and come back.
    painterReveals = false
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
        if (prevSig !== undefined && prevSig !== probedSig) root.reloadVersion += 1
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
    onFinished: root.finishReveal()
  }

  function finishReveal() {
    if (incomingBackground) {
      // After a video was chosen during the reveal, the incoming still
      // stays until OWE takes the background.
      var shown = currentBackground && !isVideo(currentBackground) ? currentBackground : incomingBackground
      finishingTransition = true
      displayedBackground = shown
      // The next theme can have the same wallpaper, which changes nothing here,
      // but the painter still shows the snapshot.
      if (painterRequestKey !== wantedKey) paint()
    }
    revealProgress = 1
    // A base already holding the new background stays ready, so no
    // change of ready would end the transition.
    Qt.callLater(maybeFinishTransition)
  }

  Component.onCompleted: {
    loadPainter()
    refreshBackground()
  }

  Variants {
    id: backgrounds
    // Gone rather than hidden: a hidden Qt window keeps its buffers.
    model: root.panelsNeeded ? Quickshell.screens : []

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
        // The painter shows this one, below this panel.
        path: root.needsQt ? root.displayedBackground : ""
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
        layer.enabled: root.incomingBackground !== "" && panel.maskReady
        layer.smooth: true
        layer.effect: MultiEffect {
          maskEnabled: true
          maskSource: revealMask
          maskThresholdMin: 0.5
          maskSpreadAtMin: 0.02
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
