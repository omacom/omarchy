import Quickshell
import Quickshell.Io
import QtQuick
import qs.Commons
import qs.Commons as Commons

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
  // A theme switch names its next background before it has staged the rest of
  // the theme, so the incoming picture can decode while that work runs. The
  // reveal would otherwise wait that out after the transition arrives.
  property string preparedBackground: ""
  // The prepare and transition calls travel as separate IPC clients, so a
  // prepare can land after its transition. The path it names then must not be
  // decoded again.
  property string lastTransitionPath: ""
  // Native pixel size and file signature per wallpaper path, for the lock
  // screen's copy and to notice another picture at the same path.
  property var nativeSizes: ({})
  property var seenPathSignatures: ({})
  property var sizeQueue: []
  property int backgroundVersion: 0
  property int reloadVersion: 0
  property bool reloadVersionPending: false
  property int pendingThemeVersion: -1
  property string pendingColorsRaw: ""
  property string pendingShellRaw: ""

  // OWE draws a video, and the painter a still.
  readonly property bool ready: suspended || painterMissing || isVideo(displayedBackground) || drawnKey === wantedKey
  // An unreadable wallpaper must not hold the boot cover after recovery fails.
  readonly property bool startupReady: ready || unreadableBackgroundVersion === backgroundVersion

  // --- The painter ---
  //
  // It draws what lies on the desktop: the picture, its transitions and a
  // theme's [bar] frame. It also hears the clicks there. It is a thread of the
  // shell with surfaces of its own, because a Qt window as large as the screen
  // holds several buffers of that size, even for a picture that never changes.
  // The painter hands the picture to the compositor once and keeps nothing.

  // What the desktop should show. The version changes when the file behind the
  // same path may have.
  readonly property string wantedKey: displayedBackground + "\n" + reloadVersion
  // What is on every screen, and what will be once the painter has answered.
  property string drawnKey: ""
  property string askedKey: ""
  property int painterRequest: 0
  property int painterEnds: 0

  readonly property string frameLine: {
    var color = String(Commons.Color.bar.background).slice(1)
    return "frame " + Style.bar.frame + " " + (color.length === 6 ? "ff" + color : color)
  }

  property var painter: null
  property bool painterMissing: false
  readonly property bool painterRunning: painter !== null && painter.running
  onPainterRunningChanged: painterRunning ? painterStarted() : painterGone()

  Connections {
    target: root.painter
    function onSaid(line) { root.painterSaid(line) }
  }

  onFrameLineChanged: tell(frameLine)
  // Its two parts, and the transition that this may end, change one after the
  // other. Only what they come to counts.
  onWantedKeyChanged: Qt.callLater(paint)
  onPreparedBackgroundChanged: {
    tell(preparedBackground ? "prepare " + preparedBackground : "forget")
    if (suspended && !preparedBackground) paint()
  }
  onSuspendedChanged: {
    if (suspended) {
      // No answer to what was asked before counts now.
      painterRequest += 1
      painterTimeout.stop()
      painterDrawn.stop()
      drawnKey = ""
      // The picture would lie over OWE's video. What stays is clear, for the
      // frame and the clicks.
      tell("hide")
      // Nobody sees the rest of the transition.
      if (incomingBackground) finishReveal()
    }
    paint()
  }

  // The painter is a QML module from a package of its own, omarchy-light-wallpaper.
  // A checkout can run ahead of it. It is not imported above, so that the
  // desktop then only has no picture, and theme switches still work.
  function loadPainter() {
    try {
      painter = Qt.createQmlObject("import LightWallpaper; Painter {}", root)
      startPainter()
    } catch (error) {
      painterMissing = true
      console.warn("no wallpaper, omarchy-light-wallpaper does not load")
    }
  }

  function startPainter() {
    painter.running = true
    if (!painter.running) painterGone()
  }

  function tell(line) {
    if (painter) painter.write(line + "\n")
  }

  function painterStarted() {
    tell(frameLine)
    paint()
  }

  // The desktop must never stay without a wallpaper, so the painter comes back,
  // at once the first time.
  function painterGone() {
    painterTimeout.stop()
    painterDrawn.stop()
    drawnKey = ""
    if (incomingBackground) finishReveal()
    painterRestart.interval = Math.min(60000, painterEnds * 2000)
    painterRestart.restart()
    painterEnds += 1
    console.warn("the wallpaper's painter ended, starting it again")
  }

  function paint() {
    if (!painterRunning || !displayedBackground || isVideo(displayedBackground) || drawnKey === wantedKey) return
    // A transition that still moves ends with this.
    if (incomingBackground) return
    // Ready for the moment the video ends.
    if (suspended) tell("forget\nprepare " + displayedBackground)
    else if (askedKey !== wantedKey || !painterTimeout.running) ask("show", displayedBackground)
  }

  function ask(how, path) {
    painterRequest += 1
    askedKey = path + "\n" + reloadVersion
    var time = how === "reveal" ? Style.duration(840) + " " : ""
    tell(how + " " + painterRequest + " " + time + path)
    painterDrawn.stop()
    painterTimeout.restart()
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
      applyPendingTheme()
    } else if (words[0] === "ready") {
      painterTimeout.stop()
      // With animations off there is no start to wait for.
      applyPendingTheme()
      painterDrawn.restart()
    } else if (words[0] === "failed") {
      // The wallpaper before this one stays up.
      painterTimeout.stop()
      console.warn("wallpaper " + (incomingBackground || displayedBackground) + ": " + words.slice(2).join(" "))
      // The picture that a transition ends on may be fine.
      if (incomingBackground) finishReveal()
      else recoverBackground(displayedBackground)
    }
  }

  // The compositor has the picture; a few frames later it is on the screen.
  Timer {
    id: painterDrawn
    interval: 50
    onTriggered: {
      root.drawnKey = root.askedKey
      if (root.incomingBackground) root.finishReveal()
    }
  }

  // Even a slow computer reads a very large picture in less.
  Timer {
    id: painterTimeout
    interval: 20000
    onTriggered: {
      console.warn("the wallpaper's painter does not answer")
      root.painter.running = false
    }
  }

  Timer {
    id: painterRestart
    onTriggered: root.startPainter()
  }

  // Ends that lie far apart are no reason to wait longer.
  Timer {
    interval: 600000
    repeat: true
    running: root.painterEnds > 0
    onTriggered: root.painterEnds = 0
  }

  function isVideo(path) {
    return Util.isVideoPath(path)
  }

  function imageUrl(path) {
    return Util.fileUrl(path)
  }

  // The lock screen blurs the wallpaper until no detail is left, so it needs only
  // a small copy, or one for the whole screen when its blur is off. This one
  // stays decoded, and the lock finds it in Qt's cache.
  Variants {
    id: lockStills
    model: Quickshell.screens

    Image {
      required property var modelData
      readonly property string path: !root.suspended && !root.isVideo(root.displayedBackground) ? root.displayedBackground : ""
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

  // A clone of this plugin cannot read the lock's settings, so it does not count
  // on the blur.
  readonly property bool lockBlurs: {
    var config = shell && shell.shellConfig
    return !!config && !(config.lock && config.lock.blur === false)
  }

  function lockStillSize(path, screen) {
    var full = nativeSizes[path]
    if (!path || !screen || full === undefined) return Qt.size(0, 0)
    var scale = lockBlurs ? 1 / 4 : screen.devicePixelRatio
    var width = Math.ceil(screen.width * scale)
    var height = Math.ceil(screen.height * scale)
    if (full.width > 0 && (full.width < width || full.height < height)) return Qt.size(full.width, full.height)
    return Qt.size(width, height)
  }

  function lockStillFor(screen) {
    for (var still of lockStills.instances) {
      if (still.modelData === screen || still.modelData.name === screen.name) return still
    }
    return null
  }

  // Returns the pixmap cache descriptor of the copy that is kept for the lock
  // screen once it is decoded, or null when another renderer (video), an
  // in-flight transition or decode, a missing copy, or a newer on-disk file
  // signature means the cache cannot satisfy the request yet.
  function stillCacheEntry(screen, path, signature) {
    if (!screen || !path || !signature || suspended || isVideo(path)) return null
    if (displayedBackground !== path || incomingBackground) return null
    var meta = nativeSizes[path]
    if (!meta || !meta.signature || meta.signature !== signature) return null
    var still = lockStillFor(screen)
    if (!still || still.status !== Image.Ready) return null
    return { version: reloadVersion, width: still.size.width, height: still.size.height, ready: true }
  }

  // True while this screen's copy of path is being resolved, probed, or decoded.
  // Lets the unlocked lock-service preload wait for it instead of firing a
  // duplicate startup decode.
  function stillPending(screen, path, signature) {
    if (!screen || !path || suspended || isVideo(path)) return false
    if (displayedBackground === "") return readlinkProc.running
    if (displayedBackground !== path) return false
    var meta = nativeSizes[path]
    if (meta === undefined) return sizeProbe.running || sizeQueue.indexOf(path) !== -1
    if (signature && meta.signature !== signature) return false
    var still = lockStillFor(screen)
    return !!still && still.status === Image.Loading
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
    if (!path || (!force && finalPath === currentBackground)) return
    if (path !== preparedBackground) preparedBackground = ""
    preparedBackgroundTimer.stop()
    lastTransitionPath = path
    // The next theme, or its other mode, can have another picture at this path.
    requestNativeSize(finalPath, true)
    currentBackground = finalPath
    backgroundVersion += 1
    failedBackground = ""

    // OWE draws a video background and fades the last still into it. That
    // still stays on screen until OWE has the first frame and suspends this
    // layer, so the desktop does not show an empty background meanwhile. A
    // running reveal finishes on its incoming still, which OWE fades from.
    if (!instant && !root.suspended && displayedBackground && isVideo(path) && !isVideo(displayedBackground)) return

    // Only a still is revealed, and only over a still. Nobody sees one behind a
    // video.
    if (instant || suspended || !painterRunning || !displayedBackground || isVideo(path) || isVideo(displayedBackground)) {
      incomingBackground = ""
      preparedBackground = ""
      displayedBackground = finalPath
      if (instant || reloadVersionPending) {
        reloadVersion += 1
        reloadVersionPending = false
      }
      return
    }

    incomingBackground = path
    ask("reveal", path)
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
    if (!incomingBackground) applyPendingTheme()
  }

  function finishReveal() {
    // After a video was chosen during the reveal, the incoming still stays
    // until OWE takes the background.
    var shown = currentBackground && !isVideo(currentBackground) ? currentBackground : incomingBackground
    incomingBackground = ""
    preparedBackground = ""
    displayedBackground = shown
    if (reloadVersionPending) {
      reloadVersion += 1
      reloadVersionPending = false
    }
    applyPendingTheme()
    // The next theme can have the same wallpaper, which changes nothing here,
    // but the painter still shows the snapshot.
    paint()
    pruneNativeSizes()
  }

  function prepareBackground(path) {
    path = String(path || "").trim()
    // Only a still that is not already on screen is worth decoding ahead.
    if (!path || isVideo(path) || path === lastTransitionPath || path === displayedBackground) return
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

  // Keep only the size of the wallpaper on screen, and of the one that comes.
  function pruneNativeSizes() {
    var kept = {}
    var paths = [displayedBackground, currentBackground]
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
          // before displayedBackground switches: it would ask for the outgoing
          // still again. Apply the bump with the switch.
          if (root.incomingBackground || path !== root.displayedBackground) {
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
    id: pendingThemeFallbackTimer
    interval: 300
    repeat: false
    onTriggered: root.applyPendingTheme()
  }

  Component.onCompleted: {
    loadPainter()
    refreshBackground()
  }
}
