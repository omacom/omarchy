import QtQuick
import Quickshell
import qs.Commons
import qs.Ui

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []

  function fail(message) {
    failures.push(String(message))
  }

  function assertTrue(condition, message) {
    if (!condition) fail(message)
  }

  function assertEqual(actual, expected, message) {
    if (actual !== expected) fail(message + " (expected=" + expected + ", actual=" + actual + ")")
  }

  function findByObjectName(item, name) {
    if (!item) return null
    if (item.objectName === name) return item
    var list = item.children || []
    for (var i = 0; i < list.length; i++) {
      var found = findByObjectName(list[i], name)
      if (found) return found
    }
    return null
  }

  function findButton(item) {
    if (!item) return null
    var list = item.children || []
    for (var i = 0; i < list.length; i++) {
      var child = list[i]
      if ("paintedContentWidth" in child && "paintedContentHeight" in child && "showModifier" in child)
        return child
    }
    return null
  }

  function shellQuote(value) {
    return "'" + String(value).replace(/'/g, "'\\''") + "'"
  }

  function writeResult() {
    var payload = JSON.stringify({
      ok: failures.length === 0,
      failures: failures
    })

    if (resultPath) {
      Quickshell.execDetached(["bash", "-lc", "printf '%s' " + shellQuote(payload) + " > " + shellQuote(resultPath)])
    }
    Qt.callLater(function() { Qt.quit() })
  }

  QtObject {
    id: mockShell
    property var bar: mockBar
    property var barConfig: ({ position: "top" })
    property var shellConfig: ({ version: 1, idle: {}, plugins: [], bar: { layout: { left: [], center: [], right: [] } } })
    function firstPartyServiceFor(id) { return null }
    function serviceFor(id) { return null }
    function summon(id, payloadJson) { return true }
    function hide(id) { return true }
    function toggle(id, payloadJson) { return true }
    function updateEntryInline(moduleName, settings) { return true }
  }

  QtObject {
    id: mockBar
    property string position: "top"
    property bool vertical: false
    property bool barHidden: false
    property bool sessionLocked: false
    property int barSize: 26
    property string omarchyPath: root.rootPath
    property string fontFamily: "monospace"
    property color foreground: "white"
    property color barForeground: "white"
    property bool foregroundAnimationEnabled: false
    property color background: "black"
    property color urgent: "red"
    property var shell: mockShell
    function run(command) {}
    function showTooltip(target, text) {}
    function hideTooltip(target) {}
    function requestPopout(owner) {}
    function releasePopout(owner) {}
    function registerClickTarget(target) {}
    function unregisterClickTarget(target) {}
  }

  Item {
    id: host
    width: 300
    height: 300
  }

  function startTest() {
    var component = Qt.createComponent("file://" + root.rootPath + "/shell/plugins/panels/power/Panel.qml", Component.PreferSynchronous)
    if (component.status === Component.Loading) {
      component.statusChanged.connect(function() {
        if (component.status !== Component.Loading) finishWithComponent(component)
      })
      return
    }
    finishWithComponent(component)
  }

  function finishWithComponent(component) {
    if (component.status !== Component.Ready) {
      root.fail("Panel.qml failed to load: " + component.errorString())
      root.writeResult()
      return
    }

    var panel = component.createObject(host, {
      bar: mockBar,
      settings: ({})
    })
    if (!panel) {
      root.fail("Panel.qml failed to instantiate: " + component.errorString())
      root.writeResult()
      return
    }

    var states = panel.upowerStates()
    root.assertTrue(states.PendingDischarge !== undefined, "upowerStates exposes PendingDischarge")
    root.assertTrue(states.PendingDischarge !== states.PendingCharge, "PendingDischarge is distinct from PendingCharge")

    var button = root.findButton(panel)
    var baseGlyph = root.findByObjectName(panel, "batteryBaseGlyph")
    var modifierGlyph = root.findByObjectName(panel, "batteryModifierGlyph")
    root.assertTrue(button !== null, "power panel instantiates its bar button")
    root.assertTrue(baseGlyph !== null, "power panel renders a dedicated base battery OpticalGlyph")
    root.assertTrue(modifierGlyph !== null, "power panel renders a dedicated modifier OpticalGlyph")
    if (!button || !baseGlyph || !modifierGlyph) {
      root.writeResult()
      return
    }

    // 1. Balanced discharging baseline
    panel.onBatterySource = true
    panel.activeProfile = "balanced"
    panel.activeChargeLimit = "on"
    panel.batteryInfo = { threshold: "75-80%" }
    panel.chargeRateFresh = true
    panel.batteryDevice = { isPresent: true, percentage: 0.8, state: states.Discharging }
    panel.width = panel.implicitWidth
    panel.height = panel.implicitHeight

    var balancedParts = panel.batteryIconParts()
    root.assertEqual(balancedParts.modifier, "", "balanced profile has no modifier glyph")
    root.assertEqual(modifierGlyph.visible, false, "modifier glyph is hidden in balanced profile")
    var balancedBaseHeight = baseGlyph.paintedHeight
    root.assertTrue(balancedBaseHeight > 0, "base battery glyph paints with positive height")

    // 2. Power-saver discharging keeps full battery height and widens indicator
    panel.activeProfile = "power-saver"
    panel.width = panel.implicitWidth
    panel.height = panel.implicitHeight
    root.assertEqual(modifierGlyph.visible, true, "power-saver shows modifier glyph")
    root.assertEqual(modifierGlyph.text, "󰌪", "power-saver displays leaf modifier")
    root.assertTrue(Math.abs(baseGlyph.paintedHeight - balancedBaseHeight) < 0.5,
      "battery glyph keeps full height in power-saver (balanced=" + balancedBaseHeight + ", actual=" + baseGlyph.paintedHeight + ")")
    root.assertEqual(panel.openPanelIndicatorWidth, button.paintedContentWidth,
      "horizontal openPanelIndicatorWidth tracks painted width when modifier is shown")
    root.assertTrue(button.implicitWidth >= button.paintedContentWidth,
      "horizontal button fits both battery and power-saver modifier")

    // 3. Performance discharging keeps full battery height
    panel.activeProfile = "performance"
    root.assertEqual(modifierGlyph.visible, true, "performance shows modifier glyph")
    root.assertEqual(modifierGlyph.text, "󰓅", "performance displays speedometer modifier")
    root.assertTrue(Math.abs(baseGlyph.paintedHeight - balancedBaseHeight) < 0.5,
      "battery glyph keeps full height in performance")
    var standardModifierHeight = modifierGlyph.paintedHeight

    // 4. Charging on AC splits bolt modifier and keeps full battery height
    panel.onBatterySource = false
    panel.activeChargeLimit = "off"
    panel.batteryDevice = { isPresent: true, percentage: 0.8, state: states.Charging, changeRate: 1.0 }
    panel.chargeRateFresh = true
    root.assertEqual(modifierGlyph.visible, true, "charging shows bolt modifier glyph")
    root.assertEqual(modifierGlyph.text, "󱐋", "charging displays lightning-bolt modifier")
    root.assertTrue(Math.abs(baseGlyph.paintedHeight - balancedBaseHeight) < 0.5,
      "battery glyph keeps full height while charging")
    root.assertTrue(modifierGlyph.paintedHeight > standardModifierHeight,
      "narrow charging bolt renders taller than square/wide modifiers (bolt=" + modifierGlyph.paintedHeight + ", standard=" + standardModifierHeight + ")")

    // 5. PendingDischarge on AC triggers chargeThresholdActive and plus modifier
    panel.activeChargeLimit = "on"
    panel.batteryInfo = { threshold: "75-80%" }
    panel.batteryDevice = { isPresent: true, percentage: 0.8, state: states.PendingDischarge }
    panel.chargeRateFresh = true
    root.assertEqual(panel.chargeThresholdActive, true, "PendingDischarge within threshold band activates chargeThresholdActive")
    root.assertEqual(modifierGlyph.visible, true, "threshold hold shows plus modifier glyph")
    root.assertEqual(modifierGlyph.text, "󱇬", "threshold hold displays md-plus-thick modifier")
    root.assertTrue(Math.abs(baseGlyph.paintedHeight - balancedBaseHeight) < 0.5,
      "battery glyph keeps full height during charge-limit hold")

    // 6. Narrow vertical bar stacks glyphs vertically so nothing overflows bar width
    mockBar.vertical = true
    mockBar.barSize = 16
    panel.width = panel.implicitWidth
    panel.height = panel.implicitHeight

    root.assertEqual(button.implicitWidth, 16, "narrow vertical bar keeps button width equal to barSize")
    root.assertTrue(button.paintedContentWidth <= mockBar.barSize,
      "vertical battery + modifier fit within narrow 16px bar width (painted=" + button.paintedContentWidth + ")")
    root.assertTrue(button.implicitHeight >= button.paintedContentHeight,
      "vertical button expands height to fit stacked battery and modifier")

    var baseOrigin = baseGlyph.mapToItem(button, 0, 0)
    var modOrigin = modifierGlyph.mapToItem(button, 0, 0)
    var baseInkLeft = baseOrigin.x + (baseGlyph.width - baseGlyph.paintedWidth) / 2
    var baseInkRight = baseInkLeft + baseGlyph.paintedWidth
    var baseInkTop = baseOrigin.y + (baseGlyph.height - baseGlyph.paintedHeight) / 2
    var baseInkBottom = baseInkTop + baseGlyph.paintedHeight
    var modInkLeft = modOrigin.x + (modifierGlyph.width - modifierGlyph.paintedWidth) / 2
    var modInkRight = modInkLeft + modifierGlyph.paintedWidth
    var modInkTop = modOrigin.y + (modifierGlyph.height - modifierGlyph.paintedHeight) / 2
    var modInkBottom = modInkTop + modifierGlyph.paintedHeight

    root.assertTrue(baseInkLeft >= -0.5 && baseInkRight <= button.width + 0.5,
      "vertical base battery stays within narrow bar bounds (" + baseInkLeft + ".." + baseInkRight + " in 0.." + button.width + ")")
    root.assertTrue(modInkLeft >= -0.5 && modInkRight <= button.width + 0.5,
      "vertical modifier stays within narrow bar bounds (" + modInkLeft + ".." + modInkRight + " in 0.." + button.width + ")")
    root.assertTrue(modInkTop >= baseInkBottom - 0.5,
      "vertical modifier stacks below base battery without overlapping (baseBottom=" + baseInkBottom + ", modTop=" + modInkTop + ")")
    root.assertTrue(baseInkTop >= -0.5 && modInkBottom <= button.height + 0.5,
      "vertical stacked glyphs stay within button height (" + baseInkTop + ".." + modInkBottom + " in 0.." + button.height + ")")
    root.assertEqual(panel.openPanelIndicatorWidth, 0, "vertical bar uses height indicator, not width")
    root.assertEqual(panel.openPanelIndicatorHeight, button.paintedContentHeight,
      "vertical openPanelIndicatorHeight tracks stacked glyph height")

    root.writeResult()
  }

  Component.onCompleted: Qt.callLater(startTest)
}
