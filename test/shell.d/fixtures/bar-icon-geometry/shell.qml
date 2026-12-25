import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Ui

ShellRoot {
  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  }

  function fail(message) {
    result.setText(JSON.stringify({ ok: false, message: message }))
  }

  function findItem(item, matches) {
    if (matches(item)) return item
    for (var i = 0; i < item.children.length; i++) {
      var found = findItem(item.children[i], matches)
      if (found) return found
    }
    return null
  }

  function checkPaintedBounds(icon, name) {
    if (Math.abs(icon.opticalCenterErrorX) > 0.05 || Math.abs(icon.opticalCenterErrorY) > 0.05) {
      fail(name + " painted bounds are off center: " + icon.opticalCenterErrorX + ", " + icon.opticalCenterErrorY)
      return false
    }
    if (Math.abs(Math.max(icon.glyphPaintedWidth, icon.glyphPaintedHeight) - Style.bar.iconSize) > 0.05) {
      fail(name + " painted size is " + icon.glyphPaintedWidth + " × " + icon.glyphPaintedHeight)
      return false
    }
    return true
  }

  function checkIcon(icon, name) {
    var sideBearing = (icon.implicitWidth - icon.glyphPaintedWidth) / 2
    var expectedBearing = (Style.bar.iconSlot - Style.bar.iconSize) / 2
    if (Math.abs(sideBearing - expectedBearing) > 0.05) {
      fail(name + " slot width or horizontal side bearing is incorrect: " + sideBearing + " instead of " + expectedBearing)
      return false
    }
    if (icon.opticalSize !== Style.bar.iconCanvas) {
      fail(name + " optical canvas is " + icon.opticalSize)
      return false
    }
    if (icon.glyphFontSize !== Style.bar.iconFont) {
      fail(name + " font size is " + icon.glyphFontSize)
      return false
    }
    return checkPaintedBounds(icon, name)
  }

  function runChecks() {
    if (!checkIcon(audio, "audio")) return
    if (!checkIcon(monitor, "monitor")) return
    if (!checkIcon(power, "battery")) return
    if (compactStatus.implicitWidth !== Style.bar.statusSlot) {
      fail("compact status icon does not use the shared status slot: " + compactStatus.implicitWidth)
      return
    }
    // The shipping battery percentage uses the default slot, not a doubled
    // one: the label widens it by what it adds and the glyph stays put.
    if (powerLabelled.implicitWidth !== Style.bar.iconSlot + powerLabelled.labelExtent) {
      fail("battery percentage at the default slot loses its label width: " + powerLabelled.implicitWidth)
      return
    }
    if (!checkPaintedBounds(powerLabelled, "battery percentage")) return
    if (Math.abs(powerLabelled.glyphPaintedWidth - power.glyphPaintedWidth) > 0.05
        || Math.abs(powerLabelled.glyphPaintedHeight - power.glyphPaintedHeight) > 0.05) {
      fail("the battery percentage changes the icon's size")
      return
    }
    var percentLabel = findItem(powerLabelled, function(item) { return item.text === "100%" })
    var batteryGlyph = findItem(powerLabelled, function(item) { return item.paintedSize !== undefined && item.text === power.text })
    if (!percentLabel || !batteryGlyph) {
      fail("the battery percentage fixture has a label and a glyph")
      return
    }
    var labelRight = percentLabel.mapToItem(powerLabelled, percentLabel.implicitWidth, 0).x
    var glyphLeft = batteryGlyph.mapToItem(powerLabelled, batteryGlyph.paintedCenterX - batteryGlyph.paintedWidth / 2, 0).x
    if (labelRight > glyphLeft) {
      fail("the battery percentage ends at " + labelRight + ", past the icon's left edge at " + glyphLeft)
      return
    }
    // With icon-slot and status-slot set to the same value, an explicit
    // status slot must keep its allocated width instead of growing to the
    // optical canvas minimum.
    Style.applyShellValues({ "bar.icon-slot": "14", "bar.status-slot": "14" })
    Qt.callLater(function() {
      if (compactStatus.implicitWidth !== 14) {
        fail("explicit status slot grows when icon-slot matches status-slot: " + compactStatus.implicitWidth)
        return
      }
      if (power.implicitWidth !== 14) {
        fail("default slot grows when icon-slot matches status-slot: " + power.implicitWidth)
        return
      }
      result.setText(JSON.stringify({ ok: true }))
    })
  }

  Component.onCompleted: Qt.callLater(runChecks)

  BarIconButton { id: audio; text: "\uDB81\uDD81" }
  BarIconButton { id: monitor; text: "\uDB80\uDF79" }
  BarIconButton { id: power; text: "\uDB80\uDC79" }
  BarIconButton { id: powerLabelled; text: "\uDB80\uDC79"; labelText: "100%" }
  BarIconButton { id: compactStatus; text: "\uf021"; slotSize: Style.bar.statusSlot }
}
