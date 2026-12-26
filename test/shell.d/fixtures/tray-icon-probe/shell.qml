import QtQuick
import QtQuick.Window
import Quickshell
import "plugins/bar/widgets"

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string iconDir: Quickshell.env("OMARCHY_TRAY_TEST_ICON_DIR")
  property var failures: []
  property int ticks: 0
  property bool finished: false

  function assertTrue(condition, message) {
    if (!condition) failures.push(String(message))
  }

  function assertEqual(actual, expected, message) {
    if (actual !== expected) failures.push(message + " expected=" + expected + " actual=" + actual)
  }

  function shellQuote(value) {
    return "'" + String(value).replace(/'/g, "'\\''") + "'"
  }

  function writeResult() {
    if (finished) return
    finished = true
    var payload = JSON.stringify({
      ok: failures.length === 0,
      failures: failures,
      mono: {
        status: monoIcon.imageStatus,
        checked: monoIcon.monochromeChecked,
        detected: monoIcon.monochromeDetected,
        tinted: monoIcon.tinted,
        probeActive: monoIcon.probeActive
      },
      color: {
        status: colorIcon.imageStatus,
        checked: colorIcon.monochromeChecked,
        detected: colorIcon.monochromeDetected,
        tinted: colorIcon.tinted,
        probeActive: colorIcon.probeActive
      },
      badge: {
        status: badgeIcon.imageStatus,
        checked: badgeIcon.monochromeChecked,
        detected: badgeIcon.monochromeDetected,
        tinted: badgeIcon.tinted,
        probeActive: badgeIcon.probeActive
      },
      symbolic: {
        status: symbolicIcon.imageStatus,
        symbolicByName: symbolicIcon.symbolicByName,
        tinted: symbolicIcon.tinted,
        probeActive: symbolicIcon.probeActive
      }
    })
    if (resultPath) {
      Quickshell.execDetached(["bash", "-lc", "printf '%s' " + shellQuote(payload) + " > " + shellQuote(resultPath)])
    }
  }

  Window {
    id: hostWindow
    visible: true
    color: "transparent"
    width: 120
    height: 40

    Row {
      spacing: 8

      TrayIcon {
        id: monoIcon
        width: 16
        height: 16
        icon: "image://icon/test-mono?path=" + root.iconDir
        tintColor: "#111111"
      }

      TrayIcon {
        id: colorIcon
        width: 16
        height: 16
        icon: "image://icon/test-color?path=" + root.iconDir
        tintColor: "#111111"
      }

      TrayIcon {
        id: badgeIcon
        width: 16
        height: 16
        icon: "image://icon/test-badge?path=" + root.iconDir
        tintColor: "#111111"
      }

      TrayIcon {
        id: symbolicIcon
        width: 16
        height: 16
        icon: "image://icon/test-mono-symbolic?path=" + root.iconDir
        tintColor: "#111111"
      }
    }
  }

  Timer {
    interval: 50
    running: true
    repeat: true
    onTriggered: {
      root.ticks++
      var ready = monoIcon.monochromeChecked && !monoIcon.probeActive
        && colorIcon.monochromeChecked && !colorIcon.probeActive
        && badgeIcon.monochromeChecked && !badgeIcon.probeActive
        && symbolicIcon.imageStatus === Image.Ready

      if (!ready && root.ticks < 100) return
      stop()

      root.assertEqual(monoIcon.imageStatus, Image.Ready, "image:// monochrome icon loads")
      root.assertEqual(monoIcon.monochromeChecked, true, "image:// monochrome icon is probed")
      root.assertEqual(monoIcon.monochromeDetected, true, "image:// monochrome icon is detected as monochrome")
      root.assertEqual(monoIcon.tinted, true, "image:// monochrome icon is tinted")
      root.assertEqual(monoIcon.tintColor, Qt.color("#111111"), "image:// monochrome icon uses tintColor")
      root.assertEqual(monoIcon.probeActive, false, "image:// monochrome probe Canvas unloads after classification")

      root.assertEqual(colorIcon.imageStatus, Image.Ready, "image:// color icon loads")
      root.assertEqual(colorIcon.monochromeChecked, true, "image:// color icon is probed")
      root.assertEqual(colorIcon.monochromeDetected, false, "image:// color icon stays untinted")
      root.assertEqual(colorIcon.tinted, false, "image:// color icon does not activate tint")
      root.assertEqual(colorIcon.probeActive, false, "image:// color probe Canvas unloads after classification")

      root.assertEqual(badgeIcon.imageStatus, Image.Ready, "image:// badged icon loads")
      root.assertEqual(badgeIcon.monochromeChecked, true, "image:// badged icon is probed")
      root.assertEqual(badgeIcon.monochromeDetected, false, "image:// badged monochrome icon stays untinted")
      root.assertEqual(badgeIcon.tinted, false, "image:// badged icon does not activate tint")
      root.assertEqual(badgeIcon.probeActive, false, "image:// badged probe Canvas unloads after classification")

      root.assertEqual(symbolicIcon.symbolicByName, true, "image:// -symbolic icon is recognized by name")
      root.assertEqual(symbolicIcon.tinted, true, "image:// -symbolic icon is tinted")
      root.assertEqual(symbolicIcon.probeActive, false, "image:// -symbolic icon never loads Canvas probe")

      root.writeResult()
    }
  }
}
