import QtQuick
import QtQuick.Effects
import QtQuick.Shapes
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Keep startup and theme covers alive across background service handoffs.
Item {
  id: root

  property var host: null
  property bool cover: true
  readonly property bool sessionConsumed: String(sessionMarker.text() || "").trim() === (Quickshell.env("OMARCHY_SESSION_ID") || Quickshell.env("HYPRLAND_INSTANCE_SIGNATURE"))
  readonly property bool startupNoIntro: Quickshell.env("OMARCHY_STARTUP_NO_INTRO") === "1"
  property bool startupSettled: sessionConsumed || startupNoIntro
  property bool startupPending: !sessionConsumed
  property bool startupMediaReady: false
  readonly property bool desktopReady: !host || (!host.pluginReloading && (!host.pluginRegistry || !host.pluginRegistry.scanning) && (!("bar" in host) || !!host.bar))
  property bool checked: false
  property string themeToken: ""
  property string transitionToken: ""
  readonly property string startupBackgroundPath: Quickshell.env("OMARCHY_STARTUP_BACKGROUND")
  readonly property string startupSetupPicture: Quickshell.env("OMARCHY_STARTUP_COVER_IMAGE") || ""
  property string themeBackground: sessionConsumed && !Util.isVideoPath(startupBackgroundPath) ? startupBackgroundPath : ""
  property var themeNativeSize: null
  property var themeFrames: ({})
  onThemeBackgroundChanged: if (!themeBackground) themeFrames = ({})
  property string themeColors: ""
  property string themeShell: ""
  property real themeOpacity: 1
  // A finished switch whose wallpaper is still hidden or decoding keeps its
  // cover until the wallpaper is on screen, so the fade never reveals a gap.
  property bool themeFinishing: false
  // A finished switch onto a video while OWE already holds the desktop. The
  // shell's background stays hidden under the new video too, so it never
  // turns ready; the cover waits for OWE to show this video instead.
  property string themeVideo: ""
  // A switch to a still without an intro of its own opens the cover with the
  // same slanted cut as an ordinary background transition, not the intro fade.
  property bool themeCut: false
  property real themeCutProgress: 0
  // A new palette restyles the whole shell in the frame it lands, and an
  // animation started in that frame begins already advanced by its length,
  // about 40% of the fade. The reveal starts two frames later instead.
  property int revealDelayFrames: 0
  readonly property bool revealing: revealDelayFrames > 0 || themeFade.running || themeCutReveal.running || startupRevealing
  // The outgoing frame reached, or failed to reach, the screen.
  signal coverPresented()
  readonly property var backgroundService: host && host.services ? host.firstPartyServiceFor("omarchy.background") : null
  readonly property bool backgroundActive: !!backgroundService && !backgroundService.suspended
  readonly property bool backgroundReady: backgroundActive && backgroundService.ready !== false
  readonly property bool startupBackgroundReady: backgroundReady || (backgroundActive && backgroundService.startupReady === true)

  function finishStartup() {
    if (!cover || !startupSettled) return
    var registry = host ? host.pluginRegistry : null
    var backgroundId = registry ? registry.resolveEnabledId("omarchy.background") : ""
    var disabled = registry && registry.installedPlugins[backgroundId] && !registry.isEnabled(backgroundId)
    if (!startupBackgroundReady && !disabled) return
    cover = false
    if (!themeToken) themeBackground = ""
    startupMediaReady = true
    revealStartup()
  }

  function revealStartup() {
    if (!startupPending || startupRevealing || !startupMediaReady || !desktopReady || startupReadyFrames < 2) return
    if (startupCoverLoader.active && (!startupCoverLoader.item || !startupCoverLoader.item.readyToReveal)) return
    startupRevealing = true
    console.log("omarchy-shell startup-reveal-start")
    if (startupCoverLoader.item) {
      startupCoverLoader.item.startReveal()
    } else {
      endStartup()
    }
  }

  function endStartup() {
    if (!startupPending && !startupRevealing) return
    startupRevealing = false
    startupPending = false
    if (startupNoIntro) {
      var sid = Quickshell.env("OMARCHY_SESSION_ID") || Quickshell.env("HYPRLAND_INSTANCE_SIGNATURE") || ""
      if (sid && !sessionConsumed) sessionMarker.setText(sid + "\n")
    }
    releaseStartupIntro()
    console.log("omarchy-shell startup-reveal-done")
  }

  property bool startupIntroReleased: false
  property bool startupVideoShown: false

  function releaseStartupIntro() {
    if (startupIntroReleased || !startupVideoShown) return
    startupIntroReleased = true
    oweIntroPlaySocket.connected = true
  }

  // Release a held login intro (owe intro --hold) the instant the startup
  // cover finishes clearing so the video starts cleanly without overlapping
  // the fading OMARCHY wordmark.
  Socket {
    id: oweIntroPlaySocket
    path: (Quickshell.env("XDG_RUNTIME_DIR") || "") + "/owe/owed.sock"
    onConnectedChanged: {
      if (connected) {
        write("{\"cmd\":\"intro-play\"}\n")
        flush()
        connected = false
      }
    }
  }

  onDesktopReadyChanged: {
    if (desktopReady && startupPending) console.log("omarchy-shell startup-desktop-ready")
    revealStartup()
  }
  onStartupMediaReadyChanged: {
    if (startupMediaReady && startupPending) console.log("omarchy-shell startup-media-ready")
  }

  // The in-process startup cover draws the boot splash's look (theme splash
  // background and accent logo, or first-boot setup picture) on
  // WlrLayer.Overlay ("omarchy-background") while startupPending is true,
  // taking over seamlessly from Hyprland's misc:startup_hold_layer without
  // spawning a second Quickshell process. Mounting it immediately releases
  // startup_hold_layer so Hyprland delivers full-rate frame callbacks to the
  // desktop layers rendering underneath. Once revealed, the Loader deactivates
  // and frees the cover completely.
  property bool startupRevealing: false
  // Frames drawn since the desktop became ready, so the reveal shows it whole.
  property int startupReadyFrames: 0

  FrameAnimation {
    running: root.startupPending && root.desktopReady && root.startupReadyFrames < 2
    onTriggered: {
      root.startupReadyFrames += 1
      if (root.startupReadyFrames === 2) root.revealStartup()
    }
  }

  Loader {
    id: startupCoverLoader
    active: root.startupPending
    sourceComponent: Item {
      id: startupCoverRoot

      property real logoOpacity: 1
      property real coverOpacity: 1
      property bool coverGraceElapsed: false

      readonly property bool readyToReveal: {
        if (coverGraceElapsed || startupCovers.instances.length === 0) return true
        for (var panel of startupCovers.instances) {
          if (!panel.presented) return false
        }
        return true
      }

      onReadyToRevealChanged: {
        if (readyToReveal) {
          console.log("omarchy-shell startup-cover-ready grace=" + coverGraceElapsed)
          root.revealStartup()
        }
      }

      function startReveal() {
        if (Style.reduceMotion) {
          root.endStartup()
          return
        }
        startupCoverReveal.start()
      }

      readonly property var firmwareSplash: {
        const parts = String(splashScaleFile.text() || "").trim().split(/\s+/)
        if (parts.length !== 3) return null
        const width = Number(parts[0])
        const height = Number(parts[1])
        const scale = Number(parts[2])
        if (!(width > 0) || !(height > 0) || (scale !== 1 && scale !== 2)) return null
        return { width, height, scale }
      }

      function splashScale(monitor) {
        const info = monitor.lastIpcObject
        if (firmwareSplash && info.width === firmwareSplash.width && info.height === firmwareSplash.height) {
          return firmwareSplash.scale
        }
        const mmWidth = info.physicalWidth
        const mmHeight = info.physicalHeight
        const ratios = [[1600, 900], [1600, 1000], [160, 90], [160, 100], [16, 9], [16, 10]]
        if (info.height < 1200 || !mmWidth || !mmHeight || ratios.some(([w, h]) => w === mmWidth && h === mmHeight)) return 1
        return info.width / (mmWidth / 25.4) > 192 && info.height / (mmHeight / 25.4) > 192 ? 2 : 1
      }

      function splashUnitFor(monitor) {
        if (!monitor || !(monitor.lastIpcObject.width > 0) || !(monitor.scale > 0)) return 0
        return splashScale(monitor) / monitor.scale
      }

      FileView {
        id: splashScaleFile
        path: "/run/omarchy-splash-scale"
        blockLoading: true
        watchChanges: false
        printErrors: false
      }

      // If Hyprland monitor metadata is unavailable (e.g. offscreen tests),
      // do not hold up reveal past a brief grace window.
      Timer {
        interval: 250
        running: !startupCoverRoot.readyToReveal
        onTriggered: startupCoverRoot.coverGraceElapsed = true
      }

      // Two-stage dissolve through the splash background: the OMARCHY
      // wordmark clears completely first so it never ghosts over the incoming
      // desktop/intro, then the background veil lifts as the held intro starts.
      SequentialAnimation {
        id: startupCoverReveal

        NumberAnimation {
          target: startupCoverRoot
          property: "logoOpacity"
          to: 0
          duration: root.startupSetupPicture ? 0 : Style.duration(160)
          easing.type: Easing.OutCubic
        }

        PauseAnimation {
          duration: root.startupSetupPicture ? 0 : Style.duration(40)
        }

        ScriptAction {
          script: root.releaseStartupIntro()
        }

        NumberAnimation {
          target: startupCoverRoot
          property: "coverOpacity"
          to: 0
          duration: Style.duration(280)
          easing.type: Easing.OutCubic
        }

        ScriptAction {
          script: root.endStartup()
        }
      }

      Variants {
        id: startupCovers
        model: Quickshell.screens

        PanelWindow {
          id: startupCoverPanel

          required property var modelData
          readonly property real splashUnit: startupCoverRoot.splashUnitFor(Hyprland.monitorFor(modelData))
          property int presentedFrames: 0
          readonly property bool presented: visible && presentedFrames >= 1

          screen: modelData
          visible: splashUnit > 0
          color: "transparent"
          anchors { top: true; bottom: true; left: true; right: true }
          exclusionMode: ExclusionMode.Ignore
          WlrLayershell.layer: WlrLayer.Overlay
          WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
          WlrLayershell.namespace: "omarchy-background"

          onPresentedChanged: if (presented) root.revealStartup()

          FrameAnimation {
            running: startupCoverPanel.visible && startupCoverPanel.presentedFrames < 1
            onTriggered: startupCoverPanel.presentedFrames += 1
          }

          MouseArea {
            anchors.fill: parent
            acceptedButtons: Qt.NoButton
            cursorShape: Qt.BlankCursor
          }

          Component.onCompleted: {
            Commons.Color.colorsFile.waitForJob()
            if ("cursorShape" in WlrLayershell) WlrLayershell.cursorShape = Qt.BlankCursor
          }

          Rectangle {
            anchors.fill: parent
            color: Commons.Color.splashBackground
            opacity: startupCoverRoot.coverOpacity

            Image {
              anchors.fill: parent
              visible: !!root.startupSetupPicture
              source: root.startupSetupPicture ? Util.fileUrl(root.startupSetupPicture) : ""
              fillMode: Image.PreserveAspectFit
              smooth: false
              cache: false
            }

            Loader {
              id: startupCoverLogo
              active: !root.startupSetupPicture
              anchors.centerIn: parent
              opacity: startupCoverRoot.logoOpacity
              layer.enabled: true
              width: Math.min(810, Math.max(0, parent.width / startupCoverPanel.splashUnit - 80)) * startupCoverPanel.splashUnit
              height: width * 19 / 81
              source: Util.fileUrl(Quickshell.env("OMARCHY_PATH") + "/default/splash/ui/Logo.qml")
              onLoaded: {
                item.color = Qt.binding(() => Commons.Color.splashAccent)
              }
            }
          }
        }
      }
    }
  }

  onStartupBackgroundReadyChanged: finishStartup()
  onBackgroundReadyChanged: {
    if (themeFinishing && backgroundReady) revealTheme()
  }
  Connections {
    target: root.host && root.host.pluginRegistry ? root.host.pluginRegistry : null
    function onPluginsChanged() { root.finishStartup() }
  }

  function prepareTheme(fromPath, token, colors, shell, frames) {
    framePoll.stop()
    frameStatus.consecutiveFailures = 0
    themeFade.stop()
    themeCutReveal.stop()
    revealDelayFrames = 0
    themeCut = false
    themeCutProgress = 0
    themeToken = token
    transitionToken = token
    if (themeBackground !== fromPath) {
      themeNativeSize = backgroundService && backgroundService.nativeSizes ? backgroundService.nativeSizes[backgroundService.displayedBackground] : null
    }
    themeBackground = fromPath
    themeFrames = frames || (fromPath && backgroundService && !backgroundService.suspended && backgroundService.introFrames ? backgroundService.introFrames() : ({}))
    themeColors = colors
    themeShell = shell
    themeOpacity = 1
    themeFinishing = false
    themeVideo = ""
    themeFallback.restart()
  }

  function revealTheme() {
    if (!themeToken && !cover) return
    themeFinishing = false
    themeVideo = ""
    framePoll.stop()
    frameStatus.consecutiveFailures = 0
    themeFallback.stop()
    // A background change keeps the theme, so it hands over no palette.
    if (themeToken && (themeColors || themeShell)) {
      Commons.Color.loadColors(Util.decodeBase64(themeColors))
      Commons.Color.loadShell(Util.decodeBase64(themeShell))
      Style.scheduleRefresh()
    }
    cover = false
    themeToken = ""
    themeColors = ""
    themeShell = ""
    if (startupPending) {
      // The login reveal starts on moving video, without showing its final still.
      themeBackground = ""
      startupMediaReady = true
      revealStartup()
    } else {
      revealDelayFrames = 2
    }
  }

  // OWE hands the desktop back to the shell when an intro ends or is cut
  // short, and the new still may still be decoding then.
  function finishTheme(token, cut, background) {
    if (token !== themeToken) return
    themeCut = !!cut
    if (backgroundReady || !backgroundService) {
      revealTheme()
    } else {
      themeFinishing = true
      if (!backgroundActive && Util.isVideoPath(background)) {
        themeVideo = background
        framePoll.start()
        if (!frameStatus.running) frameStatus.running = true
      }
    }
  }

  function themeStatus(token) {
    return token === transitionToken && (themeToken || revealing) ? "pending" : "ready"
  }

  function themeCoverStatus(token) {
    if (token !== themeToken) return "superseded"
    if (!themeBackground) return "ready"
    for (var panel of covers.instances) {
      if (panel.coverFailed) return "error"
      if (!panel.coverReady) return "loading"
    }
    return covers.instances.length > 0 ? "ready" : "loading"
  }

  function cancelTheme() {
    themeFinishing = false
    themeVideo = ""
    framePoll.stop()
    frameStatus.consecutiveFailures = 0
    themeFallback.stop()
    themeFade.stop()
    themeCutReveal.stop()
    revealDelayFrames = 0
    themeCut = false
    themeCutProgress = 0
    themeToken = ""
    transitionToken = ""
    themeBackground = ""
    themeColors = ""
    themeShell = ""
  }

  // A missing wallpaper or failed plugin must not leave applications hidden.
  Timer {
    interval: 10000
    running: root.startupPending
    onTriggered: {
      root.cover = false
      if (!root.themeToken) root.themeBackground = ""
      root.startupMediaReady = true
      root.endStartup()
    }
  }

  NumberAnimation {
    id: themeFade
    target: root
    property: "themeOpacity"
    to: 0
    duration: Style.duration(420)
    easing.type: Easing.OutCubic
    onFinished: root.themeBackground = ""
  }

  // Matches the background service's own transition.
  NumberAnimation {
    id: themeCutReveal
    target: root
    property: "themeCutProgress"
    from: 0
    to: 1
    duration: Style.duration(840)
    easing.type: Easing.OutCubic
    onFinished: {
      root.themeBackground = ""
      root.themeCut = false
      root.themeCutProgress = 0
    }
  }

  FrameAnimation {
    running: root.revealDelayFrames > 0
    onTriggered: {
      root.revealDelayFrames -= 1
      if (root.revealDelayFrames > 0) return
      if (root.themeCut) themeCutReveal.restart()
      else themeFade.restart()
    }
  }

  Timer {
    id: themeFallback
    interval: 10000
    onTriggered: root.revealTheme()
  }

  // A renderer left over from another intro can first fade from its still.
  // Keep that preparation hidden until the actual video is fully revealed.
  // Stop once nothing is covered: a still wallpaper never reports video.
  Timer {
    id: framePoll
    interval: 50
    repeat: true
    onTriggered: {
      if (!root.cover && !root.themeToken) stop()
      else if (!frameStatus.running) frameStatus.running = true
    }
  }

  Process {
    id: frameStatus
    command: ["owe", "render-status"]
    property string token: ""
    property int consecutiveFailures: 0
    onStarted: token = root.themeToken
    stdout: StdioCollector { id: frameStatusOut }
    onExited: function(exitCode) {
      if (token !== root.themeToken || (!token && !root.cover)) return
      if (exitCode !== 0) {
        if (root.startupPending && !root.themeToken) {
          // While omarchy-theme-bg-boot-intro is still starting or probing OWE,
          // keep waiting for the first video frame; introProc.onExited restores
          // the still wallpaper if no intro plays.
          if (introProc.running) return
          framePoll.stop()
          root.finishStartup()
          return
        }
        consecutiveFailures += 1
        if (consecutiveFailures >= 5) {
          framePoll.stop()
          root.revealTheme()
        }
        return
      }
      consecutiveFailures = 0
      try {
        var status = JSON.parse(frameStatusOut.text)
        if (status.kind !== "video" || !status.ready || status.has_transition) return
        var startup = root.startupPending && !root.themeToken
        // The outgoing video can still be playing, while the selected video can be paused at frame zero.
        if (root.themeVideo ? status.path !== root.themeVideo : !startup && !(status.time_pos > 0)) return
        if (startup) root.startupVideoShown = true
        root.revealTheme()
      } catch (e) {}
    }
  }

  // A shell restart shares this compositor session; a new login does not.
  FileView {
    id: sessionMarker
    path: Quickshell.env("HOME") + "/.local/state/omarchy/background-intro.session-id"
    blockLoading: true
    watchChanges: false
    printErrors: false
  }

  Process {
    id: startupBackground
    command: ["readlink", "-f", Quickshell.env("HOME") + "/.local/state/omarchy/current/background"]
    stdout: StdioCollector { id: startupBackgroundOut }
    onExited: function(exitCode) {
      var path = String(startupBackgroundOut.text || "").trim()
      if (exitCode === 0 && root.cover && !root.startupPending && !root.themeToken && !Util.isVideoPath(path))
        root.themeBackground = path
    }
  }

  Component.onCompleted: {
    checked = true
    if (!startupBackgroundPath && !startupPending) startupBackground.running = true
    if (!startupNoIntro) introProc.running = true
  }

  onBackgroundActiveChanged: {
    if (!backgroundActive && checked) {
      if (cover || themeToken) {
        frameStatus.consecutiveFailures = 0
        framePoll.start()
        if (!frameStatus.running) frameStatus.running = true
      }
    }
  }

  Variants {
    id: covers
    model: Quickshell.screens

    PanelWindow {
      id: panel
      required property var modelData
      readonly property var frame: root.themeFrames[modelData.name]
      readonly property bool resolveCover: !frame && root.themeBackground !== "" &&
        ((root.cover && !root.themeToken) || /\.svg$/i.test(root.themeBackground))
      readonly property var wallpaper: frame || coverResolver
      readonly property int coverImageStatus: {
        if (frame) return resolvedFrame.status
        if (!resolveCover) return plainFrame.status
        if (!coverResolver.ready) return Image.Loading
        return coverResolver.resolvedPath ? resolvedFrame.status : Image.Error
      }
      property int coverFrames: 0
      onFrameChanged: coverFrames = 0
      onCoverImageStatusChanged: coverFrames = 0
      readonly property bool coverReady: panel.coverImageStatus === Image.Ready && coverFrames >= 2
      readonly property bool coverFailed: panel.coverImageStatus === Image.Error
      onCoverReadyChanged: root.coverPresented()
      onCoverFailedChanged: root.coverPresented()
      screen: modelData
      visible: (!root.startupPending && root.cover) || root.themeBackground !== ""
      // Keep the window transparent throughout the fade. Paint the startup
      // color inside it so changing the window format cannot flash black.
      color: "transparent"
      mask: Region {}
      anchors { top: true; bottom: true; left: true; right: true }
      exclusionMode: ExclusionMode.Ignore
      WlrLayershell.layer: WlrLayer.Bottom
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      WlrLayershell.namespace: "omarchy-background"

      // A restart can need a cover before the desktop has a resolved frame.
      BackgroundResolver {
        id: coverResolver
        canonicalPath: panel.resolveCover ? root.themeBackground : ""
        screenWidth: panel.modelData.width
        screenHeight: panel.modelData.height
        devicePixelRatio: panel.modelData.devicePixelRatio
      }

      Rectangle {
        anchors.fill: parent
        visible: root.cover
        color: Commons.Color.background
      }

      // The outgoing wallpaper as it stood: with the bar's mist over it where
      // the bar had one. This window sits above the bar's own mist, so a mist
      // left to that one would drop out for as long as the cover is up.
      Item {
        id: outgoing
        anchors.fill: parent
        opacity: root.themeOpacity
        // Fading, the still and its mist go as one picture: faded each on
        // its own, the mist over them would thin halfway through and thicken
        // again.
        layer.enabled: (root.themeCut && root.themeCutProgress > 0) || (coverMist.visible && root.themeOpacity < 1)
        layer.smooth: true
        layer.effect: root.themeCut ? cutEffect : null

        Component {
          id: cutEffect
          MultiEffect {
            maskEnabled: true
            maskInverted: true
            maskSource: cutMask
            maskThresholdMin: 0.5
            maskSpreadAtMin: 0.02
          }
        }

        Image {
          id: plainFrame
          anchors.fill: parent
          source: !panel.frame && !panel.resolveCover && root.themeBackground ? Util.fileUrl(root.themeBackground) : ""
          sourceSize: {
            var w = Math.ceil((parent.width || modelData.width) * modelData.devicePixelRatio)
            var h = Math.ceil((parent.height || modelData.height) * modelData.devicePixelRatio)
            var native = root.themeNativeSize
            return native && (native.width < w || native.height < h) ? Qt.size(native.width, native.height) : Qt.size(w, h)
          }
          fillMode: Image.PreserveAspectCrop
          asynchronous: true
          cache: false
        }

        WallpaperImage {
          id: resolvedFrame
          anchors.fill: parent
          visible: !!panel.frame || (panel.resolveCover && coverResolver.ready)
          path: panel.frame ? panel.frame.path : (panel.resolveCover && coverResolver.ready ? coverResolver.resolvedPath : "")
          sourceVersion: panel.frame ? panel.frame.version : coverResolver.resolveVersion
          fill: panel.wallpaper.fill
          backdrop: panel.wallpaper.backdrop
          fillColor: panel.wallpaper.fillColor
          focalX: panel.wallpaper.focalX
          focalY: panel.wallpaper.focalY
          responsiveRaster: panel.wallpaper.responsiveRaster
          decodeSize: panel.frame ? panel.frame.decodeSize : Qt.size(0, 0)
          useSourceSizeCap: true
          constrainDecode: !!panel.frame
        }

        EdgeMist {
          id: coverMist
          readonly property var bar: root.host && root.host.bar && typeof root.host.bar.mistDepthFor === "function" ? root.host.bar : null
          readonly property int depth: bar ? bar.mistDepthFor(panel.screen) : 0
          // Not over the startup cover, which the bar's own mist maps above.
          visible: !!bar && !root.cover && bar.requestedTransparent && !bar.barHidden && opacity > 0 && panel.coverImageStatus === Image.Ready
          opacity: bar ? bar.mistLevelFor(panel.screen) : 0
          tint: bar ? bar.background : "black"
          edge: bar ? bar.position : "top"
          x: edge === "right" ? parent.width - width : 0
          y: edge === "bottom" ? parent.height - height : 0
          width: vertical ? depth : parent.width
          height: vertical ? parent.height : depth
        }
      }

      // The background service's reveal band, opening a hole in the cover.
      Item {
        id: cutMask
        anchors.fill: parent
        visible: false
        layer.enabled: root.themeCut

        readonly property real slant: -0.18
        readonly property real centerTop: width / 2 - slant * height / 2
        readonly property real centerBottom: width / 2 + slant * height / 2
        readonly property real reach: width / 2 + Math.abs(slant) * height / 2 + 4
        readonly property real spread: reach * root.themeCutProgress

        Shape {
          anchors.fill: parent
          antialiasing: true
          preferredRendererType: Shape.CurveRenderer
          ShapePath {
            fillColor: "white"
            strokeColor: "transparent"
            startX: cutMask.centerTop - cutMask.spread; startY: 0
            PathLine { x: cutMask.centerTop + cutMask.spread; y: 0 }
            PathLine { x: cutMask.centerBottom + cutMask.spread; y: cutMask.height }
            PathLine { x: cutMask.centerBottom - cutMask.spread; y: cutMask.height }
            PathLine { x: cutMask.centerTop - cutMask.spread; y: 0 }
          }
        }
      }

      // Give the ready image a frame to reach the compositor before OWE
      // releases the shell's wallpaper underneath this cover.
      FrameAnimation {
        running: panel.coverImageStatus === Image.Ready && panel.coverFrames < 2
        onTriggered: panel.coverFrames += 1
      }
    }
  }

  Process {
    id: introProc
    command: ["omarchy-theme-bg-boot-intro"]
    stdout: SplitParser {
      onRead: function(line) {
        if (String(line || "").trim() === "shown" && root.startupPending && !root.themeToken && !root.startupVideoShown) {
          root.startupVideoShown = true
          root.revealTheme()
        }
      }
    }
    onExited: function(exitCode) {
      root.startupSettled = true
      root.finishStartup()
    }
  }
}
