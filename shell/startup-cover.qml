import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons

// The startup cover: the boot splash's look (theme background, accent logo,
// progress bar) at the splash's size, from Hyprland's first frame until the
// desktop is ready. omarchy-launch-shell starts this small instance ahead of
// a session's first shell, whose plugins and services take a second or more to
// load. The shell (BackgroundIntro.qml) says over the socket below when to
// reveal the desktop; this fills its bar and fades out then, and quits, which
// tells the shell the reveal is over. It fades out after 10 seconds whatever
// the shell does. After first-boot setup it shows setup's last picture instead.
ShellRoot {
  id: root

  // Where the boot splash's bar was as it was stopped (default/splash/stop), or
  // "none" where it showed no bar, and then this shows none. Without either, as
  // after the login screen, the bar starts empty, as the splash's does after
  // Enter.
  readonly property string splashBar: String(splashProgress.text() || "").trim()
  readonly property bool plymouthHandoff: String(plymouthStateFile.text() || "").trim().length > 0
  readonly property bool barShown: !setupPicture && splashBar !== "none"

  // The first login after first-boot setup comes from setup's last frame, not
  // from the splash: the picture setup painted as it finished, which this shows
  // in place of the logo and bar (omarchy-provision-owner, omarchy-launch-shell).
  readonly property string setupPicture: Quickshell.env("OMARCHY_STARTUP_COVER_IMAGE") || ""
  readonly property real startProgress: Math.min(Math.max(Number(splashBar) || 0, 0), 0.95)
  readonly property real fakeTarget: Math.max(startProgress, 0.90)
  // Fake progress, as nothing reports how far startup has got: from rest at
  // startProgress it picks up within half a second, then slows as it nears
  // 90% (or holds startProgress if already above it), which only the reveal
  // passes.
  readonly property real fakeProgress: {
    const t = clock.elapsedTime / 0.4
    return startProgress + (fakeTarget - startProgress) * (1 - (1 + t) * Math.exp(-t))
  }
  // How far the reveal has filled the rest of the bar (non-TTFX fallback) and
  // the explicit reveal progress for the two-stage TTFX finish (glide to 90%,
  // crisp 90% -> 100% right into the reverse dissolve).
  property real finish: 0
  property real revealProgress: 0
  property bool ttfxBarFinishing: false
  readonly property real progress: ttfxBarFinishing ? revealProgress : (fakeProgress + (1 - fakeProgress) * finish)
  property real coverOpacity: 1
  property real logoOpacity: 1
  property real barOpacity: 1
  property string logoPhase: "settled"
  property bool ttfxActive: false
  property bool revealing: false
  property bool reverseDone: false
  property bool fadeDone: false

  function beginTtfxReverse() {
    barOpacity = 0
    logoPhase = "reverse"
    ttfxBackdropFade.start()
    reverseFallback.start()
    quitFallback.start()
  }

  function startReveal() {
    if (revealing) return
    revealing = true
    if (ttfxActive && !setupPicture && !Style.reduceMotion) {
      if (barShown) {
        revealProgress = Math.min(Math.max(fakeProgress, startProgress), 0.99)
        ttfxBarFinishing = true
        barTo90.to = Math.max(revealProgress, 0.90)
        barTo90.duration = revealProgress < 0.90
          ? Style.duration(Math.min(280, Math.max(150, Math.round((0.90 - revealProgress) * 700))))
          : 0
        barFinish.start()
      } else {
        beginTtfxReverse()
      }
    } else {
      reveal.start()
    }
  }

  function onLogoReversed() {
    if (!revealing || reverseDone) return
    reverseDone = true
    reverseFallback.stop()
    maybeQuitReveal()
  }

  function onFadeFinished() {
    if (!revealing || fadeDone) return
    fadeDone = true
    maybeQuitReveal()
  }

  function maybeQuitReveal() {
    if (reverseDone && fadeDone) Qt.quit()
  }

  // The mode and scale ("W H SCALE") the boot splash used while drawing on a
  // firmware framebuffer (default/splash/session), or null on native KMS.
  readonly property var firmwareSplash: {
    const parts = String(splashScaleFile.text() || "").trim().split(/\s+/)
    if (parts.length !== 3) return null
    const width = Number(parts[0])
    const height = Number(parts[1])
    const scale = Number(parts[2])
    if (!(width > 0) || !(height > 0) || (scale !== 1 && scale !== 2)) return null
    return { width, height, scale }
  }

  // The scale the boot splash's sway gave a monitor. On firmware (simpledrm),
  // use the scale session wrote for a monitor at the firmware framebuffer's
  // mode; every other monitor (and native KMS) mirrors sway's default
  // (compute_default_scale, sway/config/output.c): 2 for a mode at least
  // 1200 px tall at over 192 DPI both ways, else 1.
  function splashScale(monitor) {
    const info = monitor.lastIpcObject
    if (firmwareSplash && info.width === firmwareSplash.width && info.height === firmwareSplash.height) {
      return firmwareSplash.scale
    }
    const mmWidth = info.physicalWidth
    const mmHeight = info.physicalHeight
    // Sizes some panels report as their aspect ratio instead.
    const ratios = [[1600, 900], [1600, 1000], [160, 90], [160, 100], [16, 9], [16, 10]]
    if (info.height < 1200 || !mmWidth || !mmHeight || ratios.some(([w, h]) => w === mmWidth && h === mmHeight)) return 1
    return info.width / (mmWidth / 25.4) > 192 && info.height / (mmHeight / 25.4) > 192 ? 2 : 1
  }

  // One of the splash's pixels in a window's, so the logo and bar are where
  // the splash drew them whatever scale Hyprland uses: 0 until Hyprland has
  // reported the monitor.
  function splashUnitFor(monitor) {
    if (!monitor || !(monitor.lastIpcObject.width > 0) || !(monitor.scale > 0)) return 0
    return splashScale(monitor) / monitor.scale
  }

  FileView {
    id: splashProgress
    path: "/run/omarchy-splash-progress"
    blockLoading: true
    watchChanges: false
    printErrors: false
  }

  FileView {
    id: splashScaleFile
    path: "/run/omarchy-splash-scale"
    blockLoading: true
    watchChanges: false
    printErrors: false
  }

  FileView {
    id: plymouthStateFile
    path: "/run/omarchy-plymouth-handoff.state"
    blockLoading: true
    watchChanges: false
    printErrors: false
  }

  FrameAnimation {
    id: clock
    running: !Style.reduceMotion
  }

  SequentialAnimation {
    id: barFinish

    NumberAnimation {
      id: barTo90
      target: root
      property: "revealProgress"
      to: 0.90
      duration: Style.duration(260)
      easing.type: Easing.Bezier
      easing.bezierCurve: Style.easeOut
    }

    NumberAnimation {
      target: root
      property: "revealProgress"
      to: 1.0
      duration: Style.duration(160)
      easing.type: Easing.Bezier
      easing.bezierCurve: Style.easeOut
    }

    onFinished: root.beginTtfxReverse()
  }

  SequentialAnimation {
    id: ttfxBackdropFade

    PauseAnimation {
      duration: Style.duration(60)
    }

    NumberAnimation {
      target: root
      property: "coverOpacity"
      to: 0
      duration: Style.duration(220)
      easing.type: Easing.OutCubic
    }

    onFinished: root.onFadeFinished()
  }

  Timer {
    id: reverseFallback
    interval: 500
    onTriggered: root.onLogoReversed()
  }

  // Hard ceiling so the invisible overlay can never linger and hide the cursor.
  Timer {
    id: quitFallback
    interval: 900
    onTriggered: Qt.quit()
  }

  SequentialAnimation {
    id: reveal

    NumberAnimation {
      target: root
      property: "finish"
      to: 1
      duration: root.barShown ? Style.duration(200) : 0
      easing.type: Easing.OutQuad
    }

    ParallelAnimation {
      NumberAnimation {
        target: root
        property: "coverOpacity"
        to: 0
        duration: Style.duration(250)
        easing.type: Easing.OutCubic
      }

      NumberAnimation {
        target: root
        property: "logoOpacity"
        to: 0
        duration: Style.duration(250)
        easing.type: Easing.OutCubic
      }
    }

    ScriptAction {
      script: Qt.quit()
    }
  }

  Variants {
    model: Quickshell.screens

    PanelWindow {
      id: cover

      // The screen, as Variants gives it. The scale is worked out from this
      // rather than from `screen`, which changes when the window is made, and
      // so while `visible` turns true.
      required property var modelData
      readonly property real splashUnit: root.splashUnitFor(Hyprland.monitorFor(modelData))

      screen: modelData
      // It maps once its first frame can be the splash's size; Hyprland's
      // startup hold keeps the splash's last frame on screen until then.
      visible: splashUnit > 0
      color: "transparent"
      anchors { top: true; bottom: true; left: true; right: true }
      exclusionMode: ExclusionMode.Ignore
      WlrLayershell.layer: WlrLayer.Overlay
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      WlrLayershell.namespace: "omarchy-background"

      // No pointer over the startup cover, as over the splash: the cover takes
      // the pointer, which also keeps clicks off the desktop it hides.
      MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.NoButton
        cursorShape: Qt.BlankCursor
      }

      Component.onCompleted: {
        // The first frame must use the theme, not the palette defaults.
        Commons.Color.colorsFile.waitForJob()

        // The MouseArea's cursor applies only once Qt Quick sees the pointer, which
        // at startup comes after Qt has answered the pointer's enter with an arrow.
        // A window cursor set before the window shows is the answer itself; the
        // window is made only after this, once the cover is visible. Set where
        // Quickshell has it, so the cover still loads where it doesn't.
        if ("cursorShape" in WlrLayershell) WlrLayershell.cursorShape = Qt.BlankCursor
      }

      Rectangle {
        anchors.fill: parent
        color: Commons.Color.splashBackground
        opacity: root.coverOpacity

        // The console's size, which is this monitor's mode wherever setup
        // painted it, so its pixels land on the screen's own.
        Image {
          anchors.fill: parent
          visible: !!root.setupPicture
          source: root.setupPicture ? Util.fileUrl(root.setupPicture) : ""
          fillMode: Image.PreserveAspectFit
          smooth: false
          cache: false
        }
      }

      // Sibling above the backdrop so a transparent TTFX logo can dissolve in
      // reverse directly over the emerging desktop video with no opaque box.
      Item {
        anchors.fill: parent
        opacity: root.logoOpacity

        Loader {
          id: logo
          active: !root.setupPicture
          // When handing off from Plymouth (ttfx-plymouth.so), match Plymouth's
          // exact 162x20 geometry (827px container -> integer cellHeight 10*dpr
          // at y = floor((H - h) * 9 / 20)) so there is zero shift before the
          // reverse dissolve. On omarchy-splash boots, keep Splash.qml's 810px
          // centered geometry.
          width: root.plymouthHandoff
            ? Math.min(827 * cover.splashUnit, Math.max(0, parent.width - 80))
            : Math.min(810, Math.max(0, parent.width / cover.splashUnit - 80)) * cover.splashUnit
          height: root.plymouthHandoff
            ? Math.min(Math.round(200 * cover.splashUnit), Math.round(width * 20 / (162 * 0.51)))
            : width * 19 / 81
          x: Math.round((parent.width - width) / 2)
          y: root.plymouthHandoff
            ? Math.floor((parent.height - height) * 9 / 20)
            : Math.round((parent.height - height) / 2)
          source: Util.fileUrl(Quickshell.env("OMARCHY_PATH") + "/default/splash/ui/Logo.qml")
          onLoaded: {
            item.color = Qt.binding(() => Commons.Color.splashAccent)
            item.background = Qt.binding(() => Commons.Color.splashBackground)
            item.phase = Qt.binding(() => root.logoPhase)
            item.reverseDuration = Qt.binding(() => Style.duration(280))
            if (item.ttfxReady) root.ttfxActive = true
            item.ttfxReadyChanged.connect(() => {
              if (item && item.ttfxReady) root.ttfxActive = true
            })
            item.reverseFinished.connect(() => root.onLogoReversed())
          }
        }

        Item {
          visible: root.barShown && root.barOpacity > 0
          opacity: root.barOpacity
          width: 300 * cover.splashUnit
          height: 10 * cover.splashUnit
          x: Math.round((parent.width - width) / 2)
          y: logo.y + logo.height + ((root.plymouthHandoff ? 24 : 40) + (48 - 10) / 2) * cover.splashUnit

          Image {
            id: plymouthBox
            anchors.fill: parent
            visible: root.plymouthHandoff && status === Image.Ready && plymouthBar.status === Image.Ready
            source: root.plymouthHandoff ? Util.fileUrl("/usr/share/plymouth/themes/omarchy/progress_box.png") : ""
            smooth: false
            cache: false
          }

          Item {
            visible: plymouthBox.visible
            width: Math.max(1, Math.round(300 * root.progress)) * cover.splashUnit
            height: parent.height
            clip: true

            Image {
              id: plymouthBar
              width: parent.parent.width
              height: parent.parent.height
              source: root.plymouthHandoff ? Util.fileUrl("/usr/share/plymouth/themes/omarchy/progress_bar.png") : ""
              smooth: false
              cache: false
            }
          }

          Rectangle {
            anchors.fill: parent
            visible: !plymouthBox.visible
            color: Qt.tint(Commons.Color.splashBackground, Qt.alpha(Commons.Color.splashForeground, 0.1))

            Rectangle {
              width: Math.max(1, Math.round(300 * root.progress)) * cover.splashUnit
              height: parent.height
              color: Commons.Color.splashForeground
            }
          }
        }
      }
    }
  }

  SocketServer {
    active: true
    path: Quickshell.env("XDG_RUNTIME_DIR") + "/hypr/" + Quickshell.env("HYPRLAND_INSTANCE_SIGNATURE") + "/startup-cover.sock"
    handler: Socket {
      parser: SplitParser {
        onRead: data => {
          if (data === "reveal") root.startReveal()
        }
      }
    }
  }

  Timer {
    running: true
    interval: 10000
    onTriggered: root.startReveal()
  }
}
