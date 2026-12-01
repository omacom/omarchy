import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons

// Fullscreen shutdown/reboot cover: fades straight from the desktop into the
// exact Omarchy logo screen Plymouth renders (/var/lib/omarchy/login/shutdown.png,
// falling back to default/plymouth/shutdown.png), matching Plymouth's
// device-scale and integer-scale geometry so the handoff from Hyprland to
// Plymouth has no black gap or icon jump.
Item {
  id: root

  readonly property size referenceCanvasSize: Qt.size(3840, 2160)
  readonly property string themedImageUrl: Util.fileUrl("/var/lib/omarchy/login/shutdown.png")
  readonly property string fallbackImageUrl: {
    var path = Quickshell.env("OMARCHY_PATH")
    return path ? Util.fileUrl(path + "/default/plymouth/shutdown.png") : ""
  }

  property bool active: false
  property bool fadeStarted: false
  property bool useFallback: false
  property real coverOpacity: 0

  readonly property string logoUrl: {
    var path = Quickshell.env("OMARCHY_PATH")
    return path ? Util.fileUrl(path + "/default/splash/ui/Logo.qml") : ""
  }

  FileView {
    id: plymouthThemeFile
    path: "/usr/share/plymouth/themes/omarchy/omarchy.plymouth"
    blockLoading: true
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
  }

  // Only show the settled TTFX wordmark when Plymouth itself runs ModuleName=ttfx,
  // so stock Plymouth (shutdown.png on black) never jumps between pictures.
  readonly property bool plymouthUsesTtfx: /^\s*ModuleName\s*=\s*ttfx\s*$/m.test(String(plymouthThemeFile.text() || ""))

  // Mirror plymouth 26.134's ply_guess_device_scale / get_device_scale (libply
  // ply-utils.c) so the icon renders at the physical pixel size Plymouth picks.
  function plymouthDeviceScale(width, height, mmWidth, mmHeight) {
    if (!(width > 0) || !(height > 0) || !(mmWidth > 0) || !(mmHeight > 0)) return 1
    if ((mmWidth === 160 && (mmHeight === 90 || mmHeight === 100)) ||
        (mmWidth === 16 && (mmHeight === 9 || mmHeight === 10))) {
      return 1
    }

    var dpiX = Math.floor((254 * width) / (10 * mmWidth + 10))
    var dpiY = Math.floor((254 * height) / (10 * mmHeight + 10))
    if (dpiX <= 96 || dpiY <= 96) {
      var big = Math.max(width, height)
      var small = Math.min(width, height)
      if (big / small === 1.5) return (big > 1799 && small > 1199) ? 2 : 1
      return (big > 2879 && small > 1619) ? 2 : 1
    }

    var diagInches = Math.sqrt(mmWidth * mmWidth + mmHeight * mmHeight) / 25.4
    var dpi = Math.sqrt(width * width + height * height) / diagInches
    return (dpi / (diagInches < 20.0 ? 135.0 : 110.0)) > 1.625 ? 2 : 1
  }

  // Mirror default/plymouth/omarchy.script: native size unless the window is
  // larger than the 4K reference canvas, in which case scale up by the smallest
  // whole factor.
  function imageUnitFor(monitor, screen) {
    var info = monitor ? monitor.lastIpcObject : null
    var dpr = screen && screen.devicePixelRatio > 0 ? screen.devicePixelRatio : 1
    var physW = info && info.width > 0 ? info.width : Math.round((screen ? screen.width : 0) * dpr)
    var physH = info && info.height > 0 ? info.height : Math.round((screen ? screen.height : 0) * dpr)
    var hyprScale = monitor && monitor.scale > 0 ? monitor.scale : dpr
    var plyScale = plymouthDeviceScale(physW, physH, info ? (info.physicalWidth || 0) : 0, info ? (info.physicalHeight || 0) : 0)
    var scale = Math.max((physW / plyScale) / referenceCanvasSize.width, (physH / plyScale) / referenceCanvasSize.height)
    var imgScale = scale <= 1 ? 1 : Math.ceil(scale)
    return (imgScale * plyScale) / hyprScale
  }

  function show() {
    plymouthThemeFile.reload()
    plymouthThemeFile.waitForJob()
    Hyprland.refreshMonitors()
    if (!active) {
      fadeIn.stop()
      coverOpacity = 0
      fadeStarted = false
      useFallback = false
      active = true
      safetyTimer.restart()
      Qt.callLater(startFadeIfReady)
    }
    return String(fadeIn.duration)
  }

  // Snap straight back to the desktop when an exit is rejected so the failure
  // notification is immediately visible.
  function hide() {
    safetyTimer.stop()
    fadeIn.stop()
    active = false
    fadeStarted = false
    useFallback = false
    coverOpacity = 0
  }

  function startFadeIfReady() {
    if (!active || fadeStarted) return
    if (Quickshell.screens.length > 0 && covers.instances.length < Quickshell.screens.length) return
    for (var i = 0; i < covers.instances.length; i++) {
      if (!covers.instances[i].imageReady) return
    }
    fadeStarted = true
    if (fadeIn.duration > 0) fadeIn.restart()
    else coverOpacity = 1
  }

  // Full-screen transition kept under 300 ms per the shell motion guide.
  NumberAnimation {
    id: fadeIn
    target: root
    property: "coverOpacity"
    from: 0
    to: 1
    duration: Style.duration(250)
    easing.type: Easing.OutCubic
  }

  // Never leave the desktop permanently covered if the exit request is aborted.
  Timer {
    id: safetyTimer
    interval: 15000
    onTriggered: root.hide()
  }

  Variants {
    id: covers
    model: root.active ? Quickshell.screens : []

    PanelWindow {
      id: panel
      required property var modelData
      readonly property real imageUnit: root.imageUnitFor(Hyprland.monitorFor(modelData), modelData)
      readonly property bool ttfxEnabled: root.plymouthUsesTtfx && !!root.logoUrl
      readonly property bool ttfxReady: ttfxEnabled && ttfxLoader.status === Loader.Ready && !!ttfxLoader.item && ttfxLoader.item.ttfxReady
      readonly property bool ttfxPending: ttfxEnabled &&
        (ttfxLoader.status === Loader.Null || ttfxLoader.status === Loader.Loading)
      readonly property bool imageReady: !ttfxPending && (ttfxReady || shutdownImage.status === Image.Ready ||
        (shutdownImage.status === Image.Error && (root.useFallback || !root.fallbackImageUrl)))

      screen: modelData
      // Keep the window surface transparent and animate opacity on the inner
      // rectangle so mapping the window cannot flash black before the fade.
      color: "transparent"
      anchors { top: true; bottom: true; left: true; right: true }
      exclusionMode: ExclusionMode.Ignore
      WlrLayershell.layer: WlrLayer.Overlay
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
      WlrLayershell.namespace: "omarchy-shutdown"

      MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.NoButton
        cursorShape: Qt.BlankCursor
      }

      Component.onCompleted: {
        if ("cursorShape" in WlrLayershell) WlrLayershell.cursorShape = Qt.BlankCursor
        root.startFadeIfReady()
      }

      onImageReadyChanged: root.startFadeIfReady()

      Rectangle {
        anchors.fill: parent
        color: panel.ttfxReady ? Commons.Color.splashBackground : "#000000"
        opacity: root.coverOpacity
        clip: true

        Loader {
          id: ttfxLoader
          visible: panel.ttfxReady
          // Match Plymouth's ttfx-plymouth.so geometry (162*10*0.51 = 826.2 ->
          // 827px container so TtfxLogo's floor(width*dpr*100/(162*51)) hits the
          // exact same integer cellHeight as Plymouth at 1x and 2x, at
          // y = floor((H - h) * 9 / 20)).
          width: Math.min(827 * panel.imageUnit, Math.max(0, parent.width - 80))
          height: Math.min(Math.round(200 * panel.imageUnit), Math.round(width * 20 / (162 * 0.51)))
          x: Math.round((parent.width - width) / 2)
          y: Math.floor((parent.height - height) * 9 / 20)
          Component.onCompleted: {
            if (panel.ttfxEnabled) {
              setSource(root.logoUrl, {
                color: Commons.Color.splashAccent,
                background: Commons.Color.splashBackground,
                phase: "settled"
              })
            }
          }
          onLoaded: {
            item.color = Qt.binding(() => Commons.Color.splashAccent)
            item.background = Qt.binding(() => Commons.Color.splashBackground)
            item.phase = "settled"
            root.startFadeIfReady()
          }
          onStatusChanged: root.startFadeIfReady()
        }

        Image {
          id: shutdownImage
          visible: !panel.ttfxPending && !panel.ttfxReady
          anchors.centerIn: parent
          width: implicitWidth * panel.imageUnit
          height: implicitHeight * panel.imageUnit
          source: root.useFallback ? root.fallbackImageUrl : root.themedImageUrl
          cache: false
          smooth: false
          asynchronous: true
          onStatusChanged: {
            if (status === Image.Error && !root.useFallback && root.fallbackImageUrl) {
              root.useFallback = true
            }
          }
        }
      }
    }
  }
}
