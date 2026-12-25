import QtQuick
import QtTest
import "../../../../shell/plugins/bar/widgets"

// Exercises TrayIcon's real Canvas pixel probe end-to-end: loading an icon,
// classifying flat monochrome vs colored/badged icons, applying tintColor, and
// unloading the Loader's Canvas immediately once classified.
Item {
  id: root
  width: 120
  height: 120

  // 24x24 solid white glyph on transparent canvas
  readonly property string monoPng: "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABgAAAAYCAYAAADgdz34AAAAIklEQVR4nGNgGAWDDvynEIxaMGrBqAWjFoxaMDwsGAV0BwDo2vwunzR5eAAAAABJRU5ErkJggg=="
  // 24x24 four-quadrant color logo
  readonly property string colorPng: "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABgAAAAYCAYAAADgdz34AAAANklEQVR4nGN45Wz6nxRssiKYJMwwasGoBaMWjFpAhAW/97D+JwU7tX4hCY9aMGrBqAWjFhCBAaE+ooyDRkfZAAAAAElFTkSuQmCC"
  // 24x24 white glyph with a small red notification dot
  readonly property string badgePng: "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABgAAAAYCAYAAADgdz34AAAAL0lEQVR4nGNgGAVA8NrA4D86HjgL/pMBRi0gCRCMsFELRi0YtWDUgsFgwSigOwAAVcQRm+3NeUAAAAAASUVORK5CYII="

  TrayIcon {
    id: monoIcon
    width: 16
    height: 16
    icon: root.monoPng
    tintColor: "#111111"
  }

  TrayIcon {
    id: colorIcon
    x: 24
    width: 16
    height: 16
    icon: root.colorPng
    tintColor: "#111111"
  }

  TrayIcon {
    id: badgeIcon
    x: 48
    width: 16
    height: 16
    icon: root.badgePng
    tintColor: "#111111"
  }

  TrayIcon {
    id: deferredIcon
    x: 72
    width: 16
    height: 16
    icon: root.monoPng
    tintColor: "#222222"
    probeEnabled: false
  }

  TrayIcon {
    id: swapIcon
    y: 24
    width: 16
    height: 16
    icon: root.monoPng
    tintColor: "#111111"
  }

  TestCase {
    name: "TrayIconProbe"
    when: windowShown

    function test_monochrome_icon_is_probed_tinted_and_unloaded() {
      tryCompare(monoIcon, "monochromeChecked", true, 3000)
      compare(monoIcon.monochromeDetected, true, "flat white glyph is classified as monochrome")
      compare(monoIcon.tinted, true, "monochrome icon activates tint overlay")
      compare(monoIcon.tintColor, Qt.color("#111111"), "tint follows configured tintColor")
      tryCompare(monoIcon, "probeActive", false, 1000)
    }

    function test_color_icon_stays_untinted_and_unloads_probe() {
      tryCompare(colorIcon, "monochromeChecked", true, 3000)
      compare(colorIcon.monochromeDetected, false, "full-color logo is not classified as monochrome")
      compare(colorIcon.tinted, false, "full-color logo stays untinted")
      tryCompare(colorIcon, "probeActive", false, 1000)
    }

    function test_badged_monochrome_icon_stays_untinted_and_unloads_probe() {
      tryCompare(badgeIcon, "monochromeChecked", true, 3000)
      compare(badgeIcon.monochromeDetected, false, "monochrome glyph with red badge is kept untinted")
      compare(badgeIcon.tinted, false)
      tryCompare(badgeIcon, "probeActive", false, 1000)
    }

    function test_deferred_probe_waits_for_probeEnabled() {
      tryCompare(deferredIcon, "imageStatus", Image.Ready, 3000)
      wait(100)
      compare(deferredIcon.monochromeChecked, false, "disabled probe does not run while hidden")
      compare(deferredIcon.probeActive, false, "disabled probe holds no Canvas")

      deferredIcon.probeEnabled = true
      tryCompare(deferredIcon, "monochromeChecked", true, 3000)
      compare(deferredIcon.tinted, true, "enabling probe classifies and tints monochrome icon")
      tryCompare(deferredIcon, "probeActive", false, 1000)
    }

    function test_icon_change_reprobes_and_unloads() {
      tryCompare(swapIcon, "monochromeChecked", true, 3000)
      compare(swapIcon.tinted, true)
      tryCompare(swapIcon, "probeActive", false, 1000)

      swapIcon.icon = root.colorPng
      tryCompare(swapIcon, "monochromeChecked", true, 3000)
      compare(swapIcon.tinted, false, "switching to a colored icon clears monochrome tint")
      tryCompare(swapIcon, "probeActive", false, 1000)
    }
  }
}
