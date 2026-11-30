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
// the shell does. After first-boot setup it draws setup's finished icon instead.
ShellRoot {
  id: root

  // Where the boot splash's bar was as it was stopped (default/splash/stop), or
  // "none" where it showed no bar, and then this shows none. Without either, as
  // after the login screen, the bar starts empty, as the splash's does after
  // Enter.
  readonly property string splashBar: String(splashProgress.text() || "").trim()
  readonly property bool barShown: !setupIcon && splashBar !== "none"

  // The first login after first-boot setup comes from setup's last frame, its
  // finished icon, not from the splash: omarchy-provision-owner says where it
  // drew it, as "<width> <height> <x> <y> <column> <row> <background> <color>"
  // in the console's pixels (progress_icon_pixels), and this draws it there,
  // without the logo and bar, so the desktop rises out of that frame.
  readonly property var setupIcon: {
    const fields = String(Quickshell.env("OMARCHY_STARTUP_COVER_ICON") || "").trim().split(/\s+/)
    if (fields.length !== 8) return null
    const numbers = fields.slice(0, 6).map(Number)
    if (numbers.some(n => !isFinite(n) || n < 0) || !(numbers[0] > 0 && numbers[1] > 0 && numbers[4] > 0 && numbers[5] > 0)) return null
    if (!fields.slice(6).every(c => /^#[0-9a-fA-F]{6}$/.test(c))) return null
    return { width: numbers[0], height: numbers[1], x: numbers[2], y: numbers[3], column: numbers[4], row: numbers[5], background: fields[6], color: fields[7] }
  }
  // Omarchy's icon on its 15 x 15 grid, as install/provisioning/progress-icon.sh
  // draws it, as runs of filled squares: [row, first column, columns].
  readonly property var setupIconRuns: {
    const mask = [
      "111111111111111", "100000010000001", "101111110001101", "101000000000101",
      "101000000000101", "101000000000101", "101000000000101", "111000000000101",
      "101000000000101", "101000000000101", "101000000000101", "101000000000101",
      "101111111111101", "100000010000001", "111111110111111"
    ]
    const runs = []
    mask.forEach((line, row) => {
      for (let column = 0; column < line.length;) {
        let end = column
        while (line[end] === "1") end++
        if (end > column) runs.push([row, column, end - column])
        column = end + 1
      }
    })
    return runs
  }
  readonly property real startProgress: Math.min(Math.max(Number(splashBar) || 0, 0), 0.95)
  // Fake progress, as nothing reports how far startup has got: from rest at
  // startProgress it picks up within half a second, then slows as it nears
  // 95%, which only the reveal passes. The shell is often ready a second or
  // so after this shows, by when the bar is near 90%.
  readonly property real fakeProgress: {
    const t = clock.elapsedTime / 0.5
    return startProgress + (0.95 - startProgress) * (1 - (1 + t) * Math.exp(-t))
  }
  // How far the reveal has filled the rest of the bar.
  property real finish: 0
  readonly property real progress: fakeProgress + (1 - fakeProgress) * finish
  property real coverOpacity: 1

  // The scale the boot splash's sway gave a monitor. Its config sets none, so
  // it is sway's default (compute_default_scale, sway/config/output.c): 2 for
  // a mode at least 1200 px tall at over 192 DPI both ways, else 1. Hyprland
  // reports the mode and the connector's size in mm that sway went by.
  function splashScale(monitor) {
    const info = monitor.lastIpcObject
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

  FrameAnimation {
    id: clock
    running: !Style.reduceMotion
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

    NumberAnimation {
      target: root
      property: "coverOpacity"
      to: 0
      duration: Style.duration(420)
      easing.type: Easing.OutCubic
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
        color: root.setupIcon ? root.setupIcon.background : Commons.Color.splashBackground
        opacity: root.coverOpacity

        // Setup's icon, from the console's pixels to this monitor's: the same
        // place where the mode is the console's, else scaled to fit, centered.
        Item {
          id: iconDrawing

          readonly property var monitor: Hyprland.monitorFor(cover.modelData)
          readonly property real physicalWidth: monitor ? monitor.lastIpcObject.width || 0 : 0
          readonly property real physicalHeight: monitor ? monitor.lastIpcObject.height || 0 : 0
          readonly property real fit: root.setupIcon ? Math.min(physicalWidth / root.setupIcon.width, physicalHeight / root.setupIcon.height) : 0
          readonly property real offsetX: root.setupIcon ? (physicalWidth - root.setupIcon.width * fit) / 2 : 0
          readonly property real offsetY: root.setupIcon ? (physicalHeight - root.setupIcon.height * fit) / 2 : 0
          readonly property real monitorScale: monitor && monitor.scale > 0 ? monitor.scale : 1

          // A grid line in whole pixels, so neighbouring runs share their edge.
          function edgeX(column) { return Math.round(offsetX + (root.setupIcon.x + column * root.setupIcon.column) * fit) / monitorScale }
          function edgeY(row) { return Math.round(offsetY + (root.setupIcon.y + row * root.setupIcon.row) * fit) / monitorScale }

          anchors.fill: parent
          visible: !!root.setupIcon && fit > 0

          Repeater {
            model: iconDrawing.visible ? root.setupIconRuns : []

            Rectangle {
              required property var modelData
              x: iconDrawing.edgeX(modelData[1])
              y: iconDrawing.edgeY(modelData[0])
              width: iconDrawing.edgeX(modelData[1] + modelData[2]) - x
              height: iconDrawing.edgeY(modelData[0] + 1) - y
              color: root.setupIcon.color
            }
          }
        }

        Loader {
          id: logo
          active: !root.setupIcon
          anchors.centerIn: parent
          width: Math.min(810, Math.max(0, parent.width / cover.splashUnit - 80)) * cover.splashUnit
          height: width * 19 / 81
          source: Util.fileUrl(Quickshell.env("OMARCHY_PATH") + "/default/splash/ui/Logo.qml")
          onLoaded: item.color = Qt.binding(() => Commons.Color.splashAccent)
        }

        Rectangle {
          visible: root.barShown
          width: 300 * cover.splashUnit
          height: 10 * cover.splashUnit
          x: (parent.width - width) / 2
          y: logo.y + logo.height + (40 + (48 - 10) / 2) * cover.splashUnit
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

  SocketServer {
    active: true
    path: Quickshell.env("XDG_RUNTIME_DIR") + "/hypr/" + Quickshell.env("HYPRLAND_INSTANCE_SIGNATURE") + "/startup-cover.sock"
    handler: Socket {
      parser: SplitParser {
        onRead: data => {
          if (data === "reveal") reveal.start()
        }
      }
    }
  }

  Timer {
    running: true
    interval: 10000
    onTriggered: reveal.start()
  }
}
