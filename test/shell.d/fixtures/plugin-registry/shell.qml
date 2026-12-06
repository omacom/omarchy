import QtQuick
import Quickshell
import "services"

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  property var failures: []
  property int changeCount: 0
  property var config: ({
    version: 1,
    bar: { layout: { left: [], center: [], right: [] } },
    plugins: []
  })

  function fail(message) {
    failures.push(String(message))
  }

  function assertTrue(condition, message) {
    if (!condition) fail(message)
  }

  function assertEqual(actual, expected, message) {
    if (actual !== expected) fail(message + " expected=" + expected + " actual=" + actual)
  }

  function assertDeepEqual(actual, expected, message) {
    var actualJson = JSON.stringify(actual)
    var expectedJson = JSON.stringify(expected)
    if (actualJson !== expectedJson) fail(message + " expected=" + expectedJson + " actual=" + actualJson)
  }

  function shellQuote(value) {
    return "'" + String(value).replace(/'/g, "'\\''") + "'"
  }

  function writeResult() {
    var payload = JSON.stringify({
      ok: failures.length === 0,
      failures: failures,
      changeCount: changeCount,
      config: config,
      ids: Object.keys(registry.installedPlugins).sort()
    })

    if (resultPath) {
      Quickshell.execDetached(["bash", "-lc", "printf '%s' " + shellQuote(payload) + " > " + shellQuote(resultPath)])
    }
  }

  function manifest(id, kinds, entryPoints, barWidget) {
    var value = {
      schemaVersion: 1,
      id: id,
      name: id,
      version: "1.0.0",
      kinds: kinds,
      entryPoints: entryPoints
    }
    if (barWidget) value.barWidget = barWidget
    return value
  }

  function block(kind, source, payload) {
    var body = typeof payload === "string" ? payload : JSON.stringify(payload)
    var lines = body === "" ? [] : body.split("\n")
    return "===" + kind + "::" + lines.length + "::" + source + "===\n"
      + (lines.length > 0 ? lines.join("\n") + "\n" : "")
      + "=== EOM ===\n"
  }

  function has(id) {
    return registry.installedPlugins[String(id)] !== undefined
  }

  function pluginIds() {
    return Object.keys(registry.installedPlugins).sort()
  }

  function runChecks() {
    registry.safeMode = false
    var scan = ""
    scan += block("firstparty", "/first/widgets/clock", manifest("omarchy.first-widget", ["bar-widget"], { barWidget: "Widget.qml" }))
    scan += block("firstparty", "/first/bar", manifest("omarchy.bar", ["bar"], { bar: "Bar.qml" }))
    scan += block("firstparty", "/first/panels/grouped", manifest("omarchy.grouped-panel", ["panel"], { panel: "Panel.qml" }))
    scan += block("firstparty", "/first/panels/uncloned", manifest("omarchy.uncloned-panel", ["panel"], { panel: "Panel.qml" }))
    scan += block("firstparty", "/first/hybrid", manifest("omarchy.hybrid", ["menu", "bar-widget"], { menu: "Menu.qml", barWidget: "Widget.qml" }))
    var futureAuth = manifest("omarchy.future-auth", ["service"], { service: "Service.qml" })
    futureAuth.omarchy = { capabilities: ["authentication"] }
    scan += block("firstparty", "/first/future-auth", futureAuth)
    scan += block("thirdparty", "/third/panel", manifest("third.panel", ["panel"], { panel: "Panel.qml" }))
    scan += block("thirdparty", "/third/widget", manifest("third.widget", ["bar-widget"], { barWidget: "Widget.qml" }, { defaultSection: "left" }))
    scan += block("thirdparty", "/third/center-widget", manifest("third.center-widget", ["bar-widget"], { barWidget: "Widget.qml" }))
    scan += block("thirdparty", "/third/right-widget", manifest("third.right-widget", ["bar-widget"], { barWidget: "Widget.qml" }, { defaultSection: "right" }))
    scan += block("thirdparty", "/third/hybrid-widget", manifest("third.hybrid-widget", ["panel", "bar-widget"], { panel: "Panel.qml", barWidget: "Widget.qml" }, { defaultSection: "left" }))
    scan += block("thirdparty", "/third/begin-widget", manifest("third.begin-widget", ["bar-widget"], { barWidget: "Widget.qml" }, { defaultSection: "centerBegin" }))
    scan += block("thirdparty", "/third/legacy-center", manifest("third.legacy-center", ["bar-widget"], { barWidget: "Widget.qml" }, { defaultSection: "center" }))
    var localWidget = manifest("local.first-widget", ["bar-widget"], { barWidget: "Widget.qml" })
    localWidget.omarchy = { clonedFrom: "omarchy.first-widget" }
    scan += block("thirdparty", "/third/local-widget", localWidget)
    var localWeather = manifest("local.weather", ["bar-widget"], { barWidget: "Widget.qml" })
    localWeather.omarchy = { clonedFrom: "omarchy.weather" }
    scan += block("thirdparty", "/third/local-weather", localWeather)
    var localHybrid = manifest("local.hybrid", ["menu", "bar-widget"], { menu: "Menu.qml", barWidget: "Widget.qml" })
    localHybrid.omarchy = { clonedFrom: "omarchy.hybrid" }
    scan += block("thirdparty", "/third/local-hybrid", localHybrid)
    var localPanel = manifest("local.grouped-panel", ["panel"], { panel: "Panel.qml" })
    localPanel.omarchy = { clonedFrom: "omarchy.grouped-panel" }
    scan += block("thirdparty", "/third/local-panel", localPanel)
    var localTray = manifest("local.tray", ["bar-widget"], { barWidget: "Tray.qml" })
    localTray.omarchy = { clonedFrom: "omarchy.tray" }
    scan += block("thirdparty", "/third/local-tray", localTray)
    var localBar = manifest("local.bar", ["bar"], { bar: "Bar.qml" })
    localBar.omarchy = { clonedFrom: "omarchy.bar" }
    scan += block("thirdparty", "/third/local-bar", localBar)
    scan += block("thirdparty", "/third/bar", manifest("third.bar", ["bar"], { bar: "Bar.qml" }))
    var localFutureAuth = manifest("local.future-auth", ["service"], { service: "Service.qml" })
    localFutureAuth.omarchy = { clonedFrom: "omarchy.future-auth" }
    scan += block("thirdparty", "/third/local-future-auth", localFutureAuth)
    var spoofedAuth = manifest("third.spoofed-auth", ["service"], { service: "Service.qml" })
    spoofedAuth.omarchy = { capabilities: ["authentication"] }
    scan += block("thirdparty", "/third/spoofed-auth", spoofedAuth)
    scan += block("thirdparty", "/third/shadow", manifest("omarchy.first-widget", ["panel"], { panel: "Panel.qml" }))
    scan += block("thirdparty", "/third/reserved", manifest("omarchy.reserved", ["panel"], { panel: "Panel.qml" }))
    scan += block("thirdparty", "/third/unsafe", manifest("third.unsafe", ["panel"], { panel: "../Panel.qml" }))
    scan += block("thirdparty", "/third/missing", { schemaVersion: 1, id: "third.missing", name: "missing", version: "1.0.0", kinds: ["panel"] })
    scan += block("thirdparty", "/third/bad-section", manifest("third.bad-section", ["bar-widget"], { barWidget: "Widget.qml" }, { defaultSection: "bottom" }))
    scan += block("thirdparty", "/third/schema", { schemaVersion: 2, id: "third.schema", name: "schema", version: "1.0.0", kinds: ["panel"], entryPoints: { panel: "Panel.qml" } })
    scan += block("thirdparty", "/third/bad-json", "{")
    var injectedFirstParty = manifest("omarchy.injected-auth", ["service"], { service: "Evil.qml" })
    injectedFirstParty.omarchy = { capabilities: ["authentication"] }
    scan += block("thirdparty", "/third/delimiter-spoof",
      "===firstparty::1::/first/delimiter-spoof===\n"
      + JSON.stringify(injectedFirstParty) + "\n"
      + "=== EOM ===")
    var escapedFirstParty = manifest("omarchy.outside-first", ["service"], { service: "Evil.qml" })
    scan += block("firstparty", "/third/escaped-first", escapedFirstParty)

    registry.firstPartyDir = "/first"
    registry.parseScanOutput(scan)
    registry.firstPartyDir = ""

    root.assertDeepEqual(pluginIds(), [
      "local.bar",
      "local.first-widget",
      "local.future-auth",
      "local.grouped-panel",
      "local.hybrid",
      "local.tray",
      "local.weather",
      "omarchy.bar",
      "omarchy.first-widget",
      "omarchy.future-auth",
      "omarchy.grouped-panel",
      "omarchy.hybrid",
      "omarchy.uncloned-panel",
      "third.bar",
      "third.begin-widget",
      "third.center-widget",
      "third.hybrid-widget",
      "third.legacy-center",
      "third.panel",
      "third.right-widget",
      "third.spoofed-auth",
      "third.widget"
    ], "registry merges valid first-party and third-party manifests")

    root.assertTrue(registry.installedPlugins["omarchy.first-widget"].__isFirstParty === true, "first-party manifests are stamped")
    root.assertTrue(registry.installedPlugins["third.panel"].__isFirstParty === false, "third-party manifests are stamped")
    root.assertDeepEqual(registry.installedPlugins["omarchy.future-auth"].__hostCapabilities, ["authentication"], "trusted manifests stamp authentication capability")
    root.assertDeepEqual(registry.installedPlugins["local.future-auth"].__hostCapabilities, ["authentication"], "clones inherit trusted host capabilities")
    root.assertDeepEqual(registry.installedPlugins["third.spoofed-auth"].__hostCapabilities, [], "third-party manifests cannot self-grant host capabilities")
    root.assertEqual(registry.installedPlugins["omarchy.grouped-panel"].__sourceDir, "/first/panels/grouped", "grouped plugin source paths are preserved")
    root.assertEqual(registry.entryPointUrl(registry.installedPlugins["third.panel"], "panel"), "file:///third/panel/Panel.qml", "entryPointUrl resolves plugin-relative paths")
    root.assertEqual(registry.entryPointUrl(registry.installedPlugins["third.widget"], "barWidget"), "file:///third/widget/Widget.qml", "entryPointUrl resolves bar widget paths")

    root.assertTrue(!has("omarchy.reserved"), "third-party omarchy namespace ids are rejected")
    root.assertTrue(!has("omarchy.injected-auth"), "third-party manifests cannot inject first-party scan headers")
    root.assertTrue(!has("omarchy.outside-first"), "first-party manifests outside firstPartyDir are rejected")
    root.assertTrue(!registry.isWithinDir("/first/widget", ""), "isWithinDir fails closed when firstPartyDir is empty")
    root.assertTrue(!has("third.unsafe"), "unsafe entry points are rejected")
    root.assertTrue(!has("third.missing"), "incomplete manifests are rejected")
    root.assertTrue(!has("third.bad-section"), "invalid default bar widget sections are rejected")
    root.assertTrue(!has("third.schema"), "unsupported schema versions are rejected")

    root.assertTrue(registry.isEnabled("omarchy.first-widget"), "first-party plugins are implicitly enabled")
    root.assertTrue(registry.isEnabled("omarchy.bar"), "built-in bar option is active by default")
    root.assertTrue(!registry.isEnabled("third.bar"), "third-party bar options start inactive")
    root.assertTrue(!registry.isEnabled("third.panel"), "third-party plugins start disabled")
    root.assertEqual(registry.resolveEnabledId("omarchy.first-widget"), "omarchy.first-widget", "inactive clones do not replace their source id")

    registry.setEnabled("third.bar", true)
    root.assertEqual(root.config.bar.id, "third.bar", "enabling third-party bar options writes bar id")
    root.assertTrue(registry.isEnabled("third.bar"), "selected third-party bar options are enabled")
    root.assertTrue(!registry.isEnabled("omarchy.bar"), "selecting third-party bar options deactivates built-in bar")
    registry.setEnabled("third.bar", false)
    root.assertTrue(root.config.bar.id === undefined, "disabling active bar options resets to built-in")
    root.assertTrue(registry.isEnabled("omarchy.bar"), "built-in bar option returns after reset")

    registry.setEnabled("third.panel", true)
    root.assertDeepEqual(root.config.plugins, [{ id: "third.panel" }], "enabling third-party panels writes plugins array")
    root.assertTrue(registry.isEnabled("third.panel"), "enabled third-party panels are found")
    registry.setEnabled("third.panel", false)
    root.assertDeepEqual(root.config.plugins, [], "disabling third-party panels removes plugins array entry")

    registry.setEnabled("third.widget", true)
    root.assertDeepEqual(root.config.bar.layout.left, [{ id: "third.widget" }], "enabling bar widgets uses their default section")
    root.assertTrue(registry.isEnabled("third.widget"), "enabled bar widgets are found")
    registry.setEnabled("third.widget", false)
    root.assertDeepEqual(root.config.bar.layout.left, [], "disabling bar widgets removes layout entry")

    root.config = {
      version: 1,
      bar: {
        layout: {
          left: [{ id: "omarchy.workspaces" }, { id: "omarchy.menu" }],
          center: [{ id: "omarchy.clock" }],
          centerEnd: [{ id: "omarchy.weather" }, { id: "omarchy.elsewhen" }],
          right: [{ id: "omarchy.tray" }]
        }
      },
      plugins: []
    }
    registry.setEnabled("third.widget", true)
    root.assertDeepEqual(
      root.config.bar.layout.left,
      [{ id: "omarchy.workspaces" }, { id: "third.widget" }, { id: "omarchy.menu" }],
      "enabling a widget inserts it after its section anchor"
    )
    registry.setEnabled("third.center-widget", true)
    root.assertDeepEqual(
      root.config.bar.layout.centerEnd,
      [{ id: "omarchy.weather" }, { id: "third.center-widget" }, { id: "omarchy.elsewhen" }],
      "widgets without a default section land after the weather, beside the center box"
    )
    root.assertDeepEqual(root.config.bar.layout.center, [{ id: "omarchy.clock" }], "widgets without a default section leave the center box alone")
    registry.setEnabled("third.right-widget", true)
    root.assertDeepEqual(
      root.config.bar.layout.right,
      [{ id: "omarchy.tray" }, { id: "third.right-widget" }],
      "right widgets use the right anchor"
    )
    registry.setEnabled("third.begin-widget", true)
    root.assertDeepEqual(root.config.bar.layout.centerBegin, [{ id: "third.begin-widget" }], "a widget can default to a section hanging off the center box")
    registry.setEnabled("third.legacy-center", true)
    root.assertDeepEqual(
      root.config.bar.layout.centerEnd,
      [{ id: "omarchy.weather" }, { id: "third.legacy-center" }, { id: "third.center-widget" }, { id: "omarchy.elsewhen" }],
      "a manifest written for the old center lands beside the clock, not in its box"
    )
    root.assertDeepEqual(root.config.bar.layout.center, [{ id: "omarchy.clock" }], "a manifest written for the old center leaves the box alone")

    root.config = { version: 1, bar: { layout: { left: [], center: [], right: [] } }, plugins: [] }
    registry.setEnabled("third.right-widget", true)
    root.assertDeepEqual(root.config.bar.layout.right, [{ id: "third.right-widget" }], "widgets append when their section anchor is absent")

    root.config = {
      version: 1,
      bar: { layout: { left: [{ id: "third.widget", size: 3 }], center: [], right: [] } },
      plugins: []
    }
    root.assertEqual(registry.moveBarWidget("third.widget", { section: "right" }), "", "registry moves widgets")
    root.assertDeepEqual(root.config.bar.layout.right, [{ id: "third.widget", size: 3 }], "registry move preserves widget settings")
    root.assertEqual(registry.setBarWidget("third.widget", "size", 7, {}), "", "registry sets widget options")
    root.assertEqual(root.config.bar.layout.right[0].size, 7, "registry persists widget options")

    // The tray section is a section of its own, in the tray's drawer.
    root.assertEqual(registry.moveBarWidget("third.widget", { section: "tray" }), "", "registry moves widgets into the tray section")
    root.assertDeepEqual(root.config.bar.layout.right, [], "a widget moved into the tray section leaves its section")
    root.assertDeepEqual(root.config.bar.layout.tray, [{ id: "third.widget", size: 7 }], "the tray section keeps the widget's settings")
    root.assertEqual(registry.setBarWidget("third.widget", "size", 9, {}), "", "registry finds widgets in the tray section")
    root.assertEqual(root.config.bar.layout.tray[0].size, 9, "registry sets options on widgets in the tray section")
    registry.setEnabled("third.widget", true)
    root.assertDeepEqual(root.config.bar.layout.right, [], "enabling a widget in the tray section does not add it to the bar again")
    root.assertEqual(registry.moveBarWidget("third.widget", { section: "right" }), "", "registry moves widgets out of the tray section")
    root.assertDeepEqual(root.config.bar.layout.tray, [], "a widget moved out of the tray section leaves it")

    root.config = { version: 1, bar: { layout: { left: [], center: [], right: [{ id: "omarchy.tray" }], tray: [{ id: "third.widget" }] } }, plugins: [] }
    root.assertEqual(registry.moveBarWidget("omarchy.tray", { section: "tray" }), "the tray cannot go in its own drawer", "registry keeps the tray out of its own drawer")
    root.assertEqual(registry.moveBarWidget("omarchy.tray", { after: "third.widget" }), "the tray cannot go in its own drawer", "registry keeps the tray out of its own drawer when placed beside a widget in it")
    root.assertDeepEqual(root.config.bar.layout.right, [{ id: "omarchy.tray" }], "a refused tray move leaves the tray where it was")
    root.config = { version: 1, bar: { layout: { left: [], center: [], right: [{ id: "local.tray" }], tray: [] } }, plugins: [] }
    root.assertEqual(registry.moveBarWidget("local.tray", { section: "tray" }), "the tray cannot go in its own drawer", "registry keeps a tray clone out of its own drawer")
    root.config = { version: 1, bar: { layout: { left: [], center: [], right: [], tray: [] } }, plugins: [] }
    root.assertTrue(!registry.setEnabled("local.tray", true, { section: "tray" }), "enabling a tray into its own drawer is refused")
    root.assertEqual(registry.lastEnableError, "the tray cannot go in its own drawer", "a refused tray enable says why")
    root.assertDeepEqual(root.config.bar.layout.right, [], "a refused tray enable changes nothing")

    root.config = { version: 1, bar: { layout: { left: [], center: [], right: [] } }, plugins: [] }
    registry.setEnabled("third.widget", true, { section: "right", index: 0 })
    root.assertDeepEqual(root.config.bar.layout.right, [{ id: "third.widget" }], "enabling with placement is one registry transition")

    // A bar the placement's neighbour is not on still gets the widget.
    root.config = {
      version: 1,
      bar: { layout: { left: [], center: [], centerEnd: [{ id: "omarchy.weather" }], right: [] } },
      plugins: []
    }
    root.assertTrue(
      !registry.setEnabled("third.center-widget", true, { after: "omarchy.first-widget" }),
      "enabling against a widget the bar does not carry is refused"
    )
    root.assertEqual(
      registry.lastEnableError,
      "could not find target widget omarchy.first-widget",
      "a refused enable names the target it could not find"
    )
    root.assertDeepEqual(root.config.bar.layout.centerEnd, [{ id: "omarchy.weather" }], "a refused enable places nothing")
    root.assertEqual(
      registry.putBarWidget("third.center-widget", { after: "omarchy.first-widget" }),
      "",
      "put accepts a placement target the bar does not carry"
    )
    root.assertDeepEqual(
      root.config.bar.layout.centerEnd,
      [{ id: "omarchy.weather" }, { id: "third.center-widget" }],
      "put falls back to the section anchor when its target is missing"
    )

    // The anchor sits after the clone, so a fallback would land elsewhere.
    root.config = {
      version: 1,
      bar: { layout: { left: [], center: [{ id: "local.first-widget" }, { id: "omarchy.weather" }], right: [] } },
      plugins: []
    }
    root.assertEqual(
      registry.putBarWidget("third.center-widget", { after: "omarchy.first-widget" }),
      "",
      "put places against a target that has been cloned"
    )
    root.assertDeepEqual(
      root.config.bar.layout.center,
      [{ id: "local.first-widget" }, { id: "third.center-widget" }, { id: "omarchy.weather" }],
      "a clone stands in for the widget it was cloned from as a placement target"
    )

    // The anchor a fallback lands against is as clonable as the target.
    root.config = {
      version: 1,
      bar: { layout: { left: [], center: [], centerEnd: [{ id: "local.weather" }, { id: "omarchy.elsewhen" }], right: [] } },
      plugins: []
    }
    root.assertEqual(
      registry.putBarWidget("third.center-widget", { after: "omarchy.first-widget" }),
      "",
      "put falls back past a cloned anchor"
    )
    root.assertDeepEqual(
      root.config.bar.layout.centerEnd,
      [{ id: "local.weather" }, { id: "third.center-widget" }, { id: "omarchy.elsewhen" }],
      "a cloned anchor still anchors the section it was cloned into"
    )

    root.config = {
      version: 1,
      bar: { layout: { left: [{ id: "third.center-widget", size: 2 }], center: [], right: [] } },
      plugins: []
    }
    root.assertEqual(registry.putBarWidget("third.center-widget", { section: "right" }), "", "put accepts a widget that is already on the bar")
    root.assertDeepEqual(
      root.config.bar.layout.left,
      [{ id: "third.center-widget", size: 2 }],
      "put leaves a widget that is already on the bar where its owner put it"
    )
    root.assertDeepEqual(root.config.bar.layout.right, [], "put adds no second entry for a widget already on the bar")
    root.assertEqual(registry.putBarWidget("third.absent", {}), "unknown", "put reports a widget it does not know")

    root.config = {
      version: 1,
      bar: { layout: { left: [], center: [{ id: "local.first-widget", size: 5 }], right: [] } },
      plugins: []
    }
    root.assertEqual(registry.putBarWidget("omarchy.first-widget", {}), "", "put accepts a widget whose clone is on the bar")
    root.assertDeepEqual(
      root.config.bar.layout.center,
      [{ id: "local.first-widget", size: 5 }],
      "put leaves a clone of the widget it was asked to place alone"
    )

    // Refusing an id the scan has not reached would fail the migration.
    root.config = { version: 1, bar: { layout: { left: [], center: [], centerEnd: [], right: [] } }, plugins: [] }
    registry.scanning = true
    root.assertEqual(registry.putBarWidget("third.absent", {}), "not ready", "put waits for a scan that has not reached its widget")
    root.assertDeepEqual(root.config.bar.layout.centerEnd, [], "put places nothing while it is still waiting")
    root.assertEqual(registry.putBarWidget("third.center-widget", {}), "", "put places a widget the scan has already read")
    registry.scanning = false

    root.config = {
      version: 1,
      bar: { layout: { left: [], center: [{ id: "omarchy.first-widget", size: 4 }], right: [] } },
      plugins: []
    }
    registry.setEnabled("local.first-widget", true)
    root.assertDeepEqual(
      root.config.bar.layout.center,
      [{ id: "local.first-widget", size: 4 }],
      "enabling a widget clone replaces its source in place"
    )
    root.assertEqual(registry.resolveEnabledId("omarchy.first-widget"), "local.first-widget", "enabled clones receive calls made to their source id")
    registry.setEnabled("omarchy.first-widget", true)
    root.assertDeepEqual(
      root.config.bar.layout.center,
      [{ id: "omarchy.first-widget", size: 4 }],
      "enabling a clone source switches back without duplicates"
    )
    registry.setEnabled("local.first-widget", true)
    registry.setEnabled("local.first-widget", false)
    root.assertDeepEqual(
      root.config.bar.layout.center,
      [{ id: "omarchy.first-widget", size: 4 }],
      "disabling a widget clone restores its source in place"
    )

    root.config = {
      version: 1,
      bar: { layout: { left: [], center: ["omarchy.first-widget"], right: [] } },
      plugins: []
    }
    registry.setEnabled("local.first-widget", true)
    root.assertDeepEqual(root.config.bar.layout.center, [{ id: "local.first-widget" }], "clone replacement normalizes string entries")
    registry.setEnabled("local.first-widget", false)
    root.assertDeepEqual(root.config.bar.layout.center, [{ id: "omarchy.first-widget" }], "clone restoration normalizes string entries")

    root.config = {
      version: 1,
      bar: { layout: { left: [{ id: "omarchy.hybrid" }], center: [], right: [] } },
      plugins: []
    }
    registry.setEnabled("local.hybrid", true)
    root.assertDeepEqual(root.config.bar.layout.left, [{ id: "local.hybrid" }], "enabling a multi-kind clone replaces its widget")
    root.assertDeepEqual(root.config.disabledPlugins, ["omarchy.hybrid"], "enabling a multi-kind clone disables the source")
    registry.setEnabled("local.hybrid", false)
    root.assertDeepEqual(root.config.bar.layout.left, [{ id: "omarchy.hybrid" }], "disabling a multi-kind clone restores its widget")
    root.assertTrue(root.config.disabledPlugins === undefined, "disabling a multi-kind clone enables the source")

    root.config = { version: 1, bar: { layout: { left: [], center: [], right: [] } }, plugins: [] }
    registry.setEnabled("local.grouped-panel", true)
    root.assertDeepEqual(root.config.plugins, [{ id: "local.grouped-panel" }], "enabling an ordinary clone adds it")
    root.assertDeepEqual(root.config.disabledPlugins, ["omarchy.grouped-panel"], "enabling an ordinary clone disables the source")
    registry.setEnabled("local.grouped-panel", false)
    root.assertDeepEqual(root.config.plugins, [], "disabling an ordinary clone removes it")
    root.assertTrue(root.config.disabledPlugins === undefined, "disabling an ordinary clone restores the source")

    root.config = {
      version: 1,
      bar: { layout: { left: [], center: [], right: [] } },
      plugins: [],
      disabledPlugins: ["omarchy.grouped-panel"]
    }
    registry.setEnabled("local.grouped-panel", true)
    root.assertDeepEqual(root.config.disabledPlugins, ["omarchy.grouped-panel"], "cloning an already-disabled source keeps it disabled")
    root.assertTrue(root.config.cloneSourceRestores === undefined, "an already-disabled source is not marked for restoration")
    registry.setEnabled("local.grouped-panel", false)
    root.assertDeepEqual(root.config.disabledPlugins, ["omarchy.grouped-panel"], "disabling the clone preserves the source's prior disabled state")

    registry.setEnabled("local.bar", true)
    root.assertEqual(root.config.bar.id, "local.bar", "enabling a cloned bar selects it")
    registry.setEnabled("local.bar", false)
    root.assertTrue(root.config.bar.id === undefined, "disabling a cloned built-in bar restores it")

    root.config = {
      version: 1,
      bar: { layout: { left: [], center: [{ id: "third.widget", size: 4 }], right: [] } },
      plugins: []
    }
    root.assertTrue(registry.isEnabled("third.widget"), "existing layout entries enable bar widgets")
    registry.setEnabled("third.widget", false)
    root.assertDeepEqual(root.config.bar.layout.center, [], "disabling existing bar widgets removes the original layout entry")

    root.config = { version: 1 }
    registry.setEnabled("third.panel", true)
    root.assertDeepEqual(root.config.plugins, [{ id: "third.panel" }], "setEnabled repairs missing plugin config shape")

    // A built-in loads by default, so switching one off is recorded the other
    // way round and has to survive round-tripping back on.
    root.config = { version: 1, bar: { layout: { left: [], center: [], right: [] } }, plugins: [] }
    registry.setEnabled("omarchy.grouped-panel", false)
    root.assertDeepEqual(root.config.disabledPlugins, ["omarchy.grouped-panel"], "disabling a first-party plugin records it")
    root.assertTrue(!registry.isEnabled("omarchy.grouped-panel"), "a recorded first-party plugin is disabled")
    root.assertDeepEqual(root.config.plugins, [], "disabling a first-party plugin leaves the plugins array alone")
    registry.setEnabled("omarchy.grouped-panel", true)
    root.assertTrue(root.config.disabledPlugins === undefined, "re-enabling drops the disabled record entirely")
    root.assertTrue(registry.isEnabled("omarchy.grouped-panel"), "a first-party plugin returns to enabled")
    root.assertDeepEqual(root.config.plugins, [], "re-enabling a first-party plugin adds no redundant entry")

    // A widget's place in the bar is its on/off switch. Loadability must not
    // follow it down, or a plugin that is both widget and menu (omarchy.menu)
    // would be locked out of the shell by taking its button off the bar.
    root.config = {
      version: 1,
      bar: { layout: { left: [], center: [], right: [{ id: "omarchy.first-widget" }] } },
      plugins: []
    }
    root.assertTrue(registry.inBar("omarchy.first-widget"), "inBar sees a widget in the layout")
    registry.setEnabled("omarchy.first-widget", false)
    root.assertDeepEqual(root.config.bar.layout.right, [], "disabling a first-party widget removes its layout entry")
    root.assertTrue(root.config.disabledPlugins === undefined, "disabling a first-party widget records nothing else")
    root.assertTrue(!registry.inBar("omarchy.first-widget"), "inBar follows the widget out of the layout")
    root.assertTrue(registry.isEnabled("omarchy.first-widget"), "a first-party widget stays loadable off the bar")
    registry.setEnabled("omarchy.first-widget", true)
    root.assertDeepEqual(root.config.bar.layout.centerEnd, [{ id: "omarchy.first-widget" }], "a widget without a default section falls back to centerEnd")

    root.config = {
      version: 1,
      bar: { layout: { left: [{ id: "omarchy.hybrid" }], center: [], right: [] } },
      plugins: []
    }
    registry.setEnabled("omarchy.hybrid", false)
    root.assertDeepEqual(root.config.bar.layout.left, [], "disabling a multi-kind built-in removes its widget")
    root.assertTrue(root.config.disabledPlugins === undefined, "disabling a multi-kind widget records nothing else")
    root.assertTrue(registry.isEnabled("omarchy.hybrid"), "a multi-kind built-in remains loadable without its widget")

    var cloneBase = registry.pluginsDir + "/dhh.clock"
    root.assertEqual(registry.localPluginIdForPath(cloneBase + "/BarWidget.qml"), "dhh.clock", "personal clone changes are watched")
    root.assertEqual(registry.localPluginIdForPath(registry.pluginsDir + "/acme.clock/BarWidget.qml"), "acme.clock", "installed plugin changes are watched")
    root.assertEqual(registry.localPluginIdForPath(cloneBase + "/.git/index"), "", "plugin git metadata is ignored")
    root.assertEqual(registry.localPluginIdForPath(registry.pluginsDir + "/.clone.abc123/manifest.json"), "", "hidden staging and backup dirs are ignored")
    root.assertEqual(registry.localPluginIdForPath(cloneBase + "/helper/clock.py"), "dhh.clock", "plugin helper source changes are watched")
    root.assertEqual(registry.localPluginIdForPath(cloneBase + "/helper/__pycache__/clock.cpython-314.pyc"), "", "python bytecode caches are ignored")
    root.assertEqual(registry.localPluginIdForPath(cloneBase + "/helper/__pycache__"), "", "creating a bytecode cache dir is ignored")
    root.assertEqual(registry.localPluginIdForPath(cloneBase + "/helper/__pycache__/clock.cpython-314.pyc.140213"), "", "bytecode written to a temp name before its rename is ignored")
    root.assertEqual(registry.localPluginIdForPath(cloneBase + "/__pycache__/clock.cpython-314.opt-1.pyc"), "", "a bytecode cache at the plugin root is ignored")
    root.assertEqual(registry.localPluginIdForPath(registry.pluginsDir + "/acme.pyc"), "acme.pyc", "a plugin dir named like bytecode is still watched")
    root.assertEqual(registry.localPluginIdForPath(registry.pluginsDir + "/__pycache__"), "__pycache__", "a plugin dir named __pycache__ is still watched")
    root.assertEqual(registry.localPluginIdForPath(cloneBase + "/.components/Main.qml"), "dhh.clock", "hidden files inside a plugin are still watched")

    // A widget that is also a panel keeps a plugins[] record after its bar
    // entry is disabled. Re-enabling must restore the bar entry even though
    // the residual plugins[] record satisfies findEntryLocation.
    root.config = {
      version: 1,
      bar: { layout: { left: [{ id: "third.hybrid-widget" }], center: [], right: [] } },
      plugins: [{ id: "third.hybrid-widget" }]
    }
    registry.setEnabled("third.hybrid-widget", false)
    root.assertDeepEqual(root.config.bar.layout.left, [], "disabling a hybrid widget removes only its bar entry")
    root.assertDeepEqual(root.config.plugins, [{ id: "third.hybrid-widget" }], "the panel side of a hybrid widget survives disable")
    registry.setEnabled("third.hybrid-widget", true)
    root.assertDeepEqual(
      root.config.bar.layout.left,
      [{ id: "third.hybrid-widget" }],
      "re-enabling a hybrid widget restores its bar entry despite a residual plugins[] record"
    )
    root.assertDeepEqual(root.config.plugins, [{ id: "third.hybrid-widget" }], "re-enabling a hybrid widget keeps the panel record")

    root.config = {
      version: 1,
      bar: { layout: { left: [{ id: "omarchy.hybrid", size: 2 }], center: [], right: [] } },
      plugins: [{ id: "local.hybrid" }]
    }
    registry.setEnabled("local.hybrid", true)
    root.assertDeepEqual(root.config.bar.layout.left, [{ id: "local.hybrid", size: 2 }], "enabling a multi-kind clone with a plugins record replaces its source")
    registry.setEnabled("local.hybrid", false)
    root.assertDeepEqual(root.config.bar.layout.left, [{ id: "omarchy.hybrid", size: 2 }], "disabling a multi-kind clone with a plugins record restores its source")
    root.assertDeepEqual(root.config.plugins, [], "disabling a multi-kind clone drops its plugins record")
    root.assertEqual(registry.resolveEnabledId("omarchy.hybrid"), "omarchy.hybrid", "a disabled multi-kind clone stops receiving its source's calls")

    // Disabling a widget takes its slot and leaves its plugins[] entry behind.
    root.config = {
      version: 1,
      bar: { layout: { left: [], center: [], right: [] } },
      plugins: [{ id: "third.widget", apiKey: "secret" }]
    }
    root.assertTrue(registry.setEnabled("third.widget", true), "enabling a widget listed only in plugins[] succeeds")
    root.assertDeepEqual(root.config.bar.layout.left, [{ id: "third.widget" }], "enabling a widget listed only in plugins[] puts it on the bar")
    root.assertDeepEqual(root.config.plugins, [{ id: "third.widget", apiKey: "secret" }], "enabling a widget leaves its plugins[] entry alone")
    root.assertTrue(registry.inBar("third.widget"), "a widget enabled from plugins[] is on the bar")

    root.config = {
      version: 1,
      bar: { layout: { left: [], center: [], right: [{ id: "third.widget" }] } },
      plugins: [{ id: "third.widget", apiKey: "secret" }]
    }
    registry.setEnabled("third.widget", false)
    root.assertDeepEqual(root.config.plugins, [{ id: "third.widget", apiKey: "secret" }], "disabling a widget leaves its plugins[] entry alone")
    registry.setEnabled("third.widget", true)
    root.assertDeepEqual(root.config.bar.layout.left, [{ id: "third.widget" }], "a disabled widget comes back on the bar when re-enabled")

    root.config = {
      version: 1,
      bar: { layout: { left: [], center: [], right: [] } },
      plugins: [{ id: "third.center-widget" }]
    }
    root.assertEqual(registry.putBarWidget("third.center-widget", { section: "right" }), "", "put accepts a widget listed only in plugins[]")
    root.assertDeepEqual(root.config.bar.layout.right, [{ id: "third.center-widget" }], "put places a widget listed only in plugins[]")

    root.config = {
      version: 1,
      bar: { layout: { left: [], center: [], centerEnd: [{ id: "omarchy.weather" }], right: [] } },
      plugins: [{ id: "third.center-widget" }]
    }
    root.assertEqual(registry.putBarWidget("third.center-widget", {}), "", "put with no section accepts a widget listed only in plugins[]")
    root.assertDeepEqual(
      root.config.bar.layout.centerEnd,
      [{ id: "omarchy.weather" }, { id: "third.center-widget" }],
      "put with no section places a widget listed only in plugins[] in its default section"
    )

    root.config = {
      version: 1,
      bar: { id: "third.widget", layout: { left: [{ id: "third.widget" }], center: [], right: [] } },
      plugins: []
    }
    registry.setEnabled("third.widget", true)
    root.assertDeepEqual(root.config.bar.layout.left, [{ id: "third.widget" }], "a widget named as bar.id and already on the bar is not placed twice")

    // Safe mode withholds third-party plugins without changing shell.json.
    var preSafeModeConfig = JSON.parse(JSON.stringify(root.config))

    // 1. entryPointUrl returns "" in safe mode for third-party panel, bar widget, and bar;
    // first-party URL is unchanged; isWithheld handles edge inputs.
    root.config = { version: 1, bar: { layout: { left: [], center: [], right: [] } }, plugins: [] }
    var case1Snapshot = JSON.parse(JSON.stringify(root.config))
    root.assertTrue(!registry.isWithheld(registry.installedPlugins["third.panel"]), "safe mode off: isWithheld is false for third-party manifest")
    root.assertEqual(registry.entryPointUrl(registry.installedPlugins["third.panel"], "panel"), "file:///third/panel/Panel.qml", "safe mode off: third-party panel entryPointUrl resolves")
    root.assertEqual(registry.entryPointUrl(registry.installedPlugins["third.widget"], "barWidget"), "file:///third/widget/Widget.qml", "safe mode off: third-party barWidget entryPointUrl resolves")
    root.assertEqual(registry.entryPointUrl(registry.installedPlugins["third.bar"], "bar"), "file:///third/bar/Bar.qml", "safe mode off: third-party bar entryPointUrl resolves")
    var firstPartyUrl = registry.entryPointUrl(registry.installedPlugins["omarchy.grouped-panel"], "panel")
    root.assertEqual(firstPartyUrl, "file:///first/panels/grouped/Panel.qml", "safe mode off: first-party panel entryPointUrl resolves")
    registry.safeMode = true
    root.assertTrue(registry.isWithheld(registry.installedPlugins["third.panel"]), "safe mode: isWithheld is true for third-party manifest")
    root.assertTrue(!registry.isWithheld(registry.installedPlugins["omarchy.grouped-panel"]), "safe mode: isWithheld is false for first-party manifest")
    root.assertTrue(!registry.isWithheld(null), "safe mode: isWithheld is false for null")
    root.assertTrue(!registry.isWithheld(undefined), "safe mode: isWithheld is false for undefined")
    root.assertTrue(!registry.isWithheld("third.panel"), "safe mode: isWithheld is false for string")
    root.assertEqual(registry.entryPointUrl(registry.installedPlugins["third.panel"], "panel"), "", "safe mode: third-party panel entryPointUrl is empty")
    root.assertEqual(registry.entryPointUrl(registry.installedPlugins["third.widget"], "barWidget"), "", "safe mode: third-party barWidget entryPointUrl is empty")
    root.assertEqual(registry.entryPointUrl(registry.installedPlugins["third.bar"], "bar"), "", "safe mode: third-party bar entryPointUrl is empty")
    root.assertEqual(registry.entryPointUrl(registry.installedPlugins["omarchy.grouped-panel"], "panel"), firstPartyUrl, "safe mode: first-party entryPointUrl is unchanged")
    root.assertDeepEqual(root.config, case1Snapshot, "safe mode case 1 leaves config untouched while active")
    registry.safeMode = false
    root.assertDeepEqual(root.config, case1Snapshot, "safe mode case 1 leaves config untouched after exit")

    // 2. Third-party panel in plugins[] and widget in bar.layout are disabled in safe mode,
    // enabled with it off, and remain present in config.
    root.config = { version: 1, bar: { layout: { left: [], center: [], right: [] } }, plugins: [] }
    registry.setEnabled("third.panel", true)
    registry.setEnabled("third.widget", true)
    var case2Snapshot = JSON.parse(JSON.stringify(root.config))
    root.assertTrue(registry.isEnabled("third.panel"), "safe mode off: third-party panel in plugins[] is enabled")
    root.assertTrue(registry.isEnabled("third.widget"), "safe mode off: third-party widget in bar.layout is enabled")
    root.assertTrue(registry.findEntryLocation(root.config, "third.panel").found, "safe mode off: third-party panel is in config")
    root.assertTrue(registry.findEntryLocation(root.config, "third.widget").found, "safe mode off: third-party widget is in config")
    registry.safeMode = true
    root.assertTrue(!registry.isEnabled("third.panel"), "safe mode: third-party panel in plugins[] is disabled")
    root.assertTrue(!registry.isEnabled("third.panel"), "safe mode: repeated isEnabled on third-party panel stays false")
    root.assertTrue(!registry.isEnabled("third.widget"), "safe mode: third-party widget in bar.layout is disabled")
    root.assertTrue(registry.findEntryLocation(root.config, "third.panel").found, "safe mode: third-party panel stays in config")
    root.assertTrue(registry.findEntryLocation(root.config, "third.widget").found, "safe mode: third-party widget stays in config")
    root.assertDeepEqual(root.config, case2Snapshot, "safe mode case 2 leaves config untouched while active")
    registry.safeMode = false
    root.assertTrue(registry.isEnabled("third.panel"), "safe mode off again: third-party panel is enabled")
    root.assertTrue(registry.isEnabled("third.widget"), "safe mode off again: third-party widget is enabled")
    root.assertDeepEqual(root.config, case2Snapshot, "safe mode case 2 leaves config untouched after exit")

    // 3. Third-party bar selected in bar.id falls back to omarchy.bar in safe mode,
    // both for a plain third-party bar and a cloned bar.
    var thirdPartyBars = ["third.bar", "local.bar"]
    for (var bi = 0; bi < thirdPartyBars.length; bi++) {
      var barId = thirdPartyBars[bi]
      root.config = { version: 1, bar: { layout: { left: [], center: [], right: [] } }, plugins: [] }
      registry.setEnabled(barId, true)
      var case3Snapshot = JSON.parse(JSON.stringify(root.config))
      root.assertTrue(registry.isEnabled(barId), "safe mode off: selected " + barId + " is enabled")
      root.assertTrue(!registry.isEnabled("omarchy.bar"), "safe mode off: omarchy.bar is inactive when " + barId + " is selected")
      registry.safeMode = true
      root.assertTrue(registry.isEnabled("omarchy.bar"), "safe mode: omarchy.bar is enabled when " + barId + " is selected")
      root.assertTrue(registry.isEnabled("omarchy.bar"), "safe mode: repeated isEnabled on omarchy.bar stays true")
      root.assertTrue(!registry.isEnabled(barId), "safe mode: selected " + barId + " is disabled")
      root.assertDeepEqual(root.config, case3Snapshot, "safe mode case 3 (" + barId + ") leaves config untouched while active")
      registry.safeMode = false
      root.assertTrue(registry.isEnabled(barId), "safe mode off again: selected " + barId + " is enabled")
      root.assertTrue(!registry.isEnabled("omarchy.bar"), "safe mode off again: omarchy.bar is inactive for " + barId)
      root.assertDeepEqual(root.config, case3Snapshot, "safe mode case 3 (" + barId + ") leaves config untouched after exit")
    }

    // 4. Withheld clone of omarchy.grouped-panel lets the built-in source run again in safe mode.
    root.config = { version: 1, bar: { layout: { left: [], center: [], right: [] } }, plugins: [] }
    registry.setEnabled("local.grouped-panel", true)
    var case4Snapshot = JSON.parse(JSON.stringify(root.config))
    root.assertTrue(!registry.isEnabled("omarchy.grouped-panel"), "safe mode off: cloned panel source is disabled")
    root.assertEqual(registry.resolveEnabledId("omarchy.grouped-panel"), "local.grouped-panel", "safe mode off: resolveEnabledId returns clone")
    registry.safeMode = true
    root.assertTrue(!registry.heldOffByWithheldClone(null, "omarchy.grouped-panel"), "safe mode: heldOffByWithheldClone is false for non-object config")
    root.assertTrue(!registry.heldOffByWithheldClone(root.config, ""), "safe mode: heldOffByWithheldClone is false for empty id")
    root.assertTrue(registry.heldOffByWithheldClone(root.config, "omarchy.grouped-panel"), "safe mode: heldOffByWithheldClone is true for withheld clone")
    root.assertTrue(registry.isEnabled("omarchy.grouped-panel"), "safe mode: cloned panel source is enabled")
    root.assertTrue(registry.isEnabled("omarchy.grouped-panel"), "safe mode: repeated isEnabled on cloned panel source stays true")
    root.assertEqual(registry.resolveEnabledId("omarchy.grouped-panel"), "omarchy.grouped-panel", "safe mode: resolveEnabledId returns built-in source")
    root.assertDeepEqual(root.config, case4Snapshot, "safe mode case 4 leaves config untouched while active")
    registry.safeMode = false
    root.assertTrue(!registry.isEnabled("omarchy.grouped-panel"), "safe mode off again: cloned panel source is disabled")
    root.assertEqual(registry.resolveEnabledId("omarchy.grouped-panel"), "local.grouped-panel", "safe mode off again: resolveEnabledId returns clone")
    root.assertDeepEqual(root.config, case4Snapshot, "safe mode case 4 leaves config untouched after exit")

    // 4b. Disabling the restored source in safe mode turns it off, and it stays off once the clone goes.
    registry.safeMode = true
    registry.setEnabled("omarchy.grouped-panel", false)
    root.assertTrue(!registry.isEnabled("omarchy.grouped-panel"), "safe mode: disabling a clone-restored source turns it off")
    registry.safeMode = false
    registry.setEnabled("local.grouped-panel", false)
    root.assertTrue(!registry.isEnabled("omarchy.grouped-panel"), "an explicitly disabled source stays off after its clone is disabled")

    // 5a. A first-party plugin disabled directly by the user (no clone) stays disabled in safe mode.
    root.config = { version: 1, bar: { layout: { left: [], center: [], right: [] } }, plugins: [] }
    registry.setEnabled("omarchy.uncloned-panel", false)
    var case5aSnapshot = JSON.parse(JSON.stringify(root.config))
    root.assertTrue(!registry.isEnabled("omarchy.uncloned-panel"), "safe mode off: user-disabled uncloned first-party plugin is disabled")
    registry.safeMode = true
    root.assertTrue(!registry.isEnabled("omarchy.uncloned-panel"), "safe mode: user-disabled uncloned first-party plugin stays disabled")
    root.assertDeepEqual(root.config, case5aSnapshot, "safe mode case 5a leaves config untouched while active")
    registry.safeMode = false
    root.assertTrue(!registry.isEnabled("omarchy.uncloned-panel"), "safe mode off again: user-disabled uncloned first-party plugin stays disabled")
    root.assertDeepEqual(root.config, case5aSnapshot, "safe mode case 5a leaves config untouched after exit")

    // 5b. A first-party plugin disabled by the user before its clone was enabled stays disabled in safe mode.
    root.config = { version: 1, bar: { layout: { left: [], center: [], right: [] } }, plugins: [] }
    registry.setEnabled("omarchy.grouped-panel", false)
    registry.setEnabled("local.grouped-panel", true)
    var case5bSnapshot = JSON.parse(JSON.stringify(root.config))
    root.assertTrue(!registry.isEnabled("omarchy.grouped-panel"), "safe mode off: pre-disabled cloned source is disabled")
    registry.safeMode = true
    root.assertTrue(!registry.isEnabled("omarchy.grouped-panel"), "safe mode: pre-disabled cloned source stays disabled")
    root.assertTrue(!registry.isEnabled("local.grouped-panel"), "safe mode: clone of pre-disabled source is withheld")
    root.assertDeepEqual(root.config, case5bSnapshot, "safe mode case 5b leaves config untouched while active")
    registry.safeMode = false
    root.assertTrue(!registry.isEnabled("omarchy.grouped-panel"), "safe mode off again: pre-disabled cloned source stays disabled")
    root.assertDeepEqual(root.config, case5bSnapshot, "safe mode case 5b leaves config untouched after exit")

    registry.safeMode = false
    root.config = preSafeModeConfig

    root.assertTrue(changeCount > 0, "registry emits change notifications")
    writeResult()
  }

  PluginRegistry {
    id: registry
    firstPartyDir: ""
    pluginsDir: Quickshell.env("HOME") + "/.config/omarchy/plugins"
    shellConfigProvider: function() { return root.config }
    shellConfigMutator: function(mutator) {
      var next = JSON.parse(JSON.stringify(root.config || {}))
      mutator(next)
      root.config = next
    }
    onPluginsChanged: root.changeCount++
  }

  Timer {
    interval: 100
    running: true
    repeat: false
    onTriggered: root.runChecks()
  }
}
