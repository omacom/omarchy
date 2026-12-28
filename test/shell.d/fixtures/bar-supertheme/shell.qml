import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Exercises supertheme [bar] chrome on the real Bar.qml and BarChip.qml:
// default edge-to-edge compatibility, floating pill bar with outer shadows and
// non-inflated exclusiveZone, barHidden parking, vertical edge reanchoring,
// widget group capsules (recessed + transparent island), and BarChip tokens.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []
  property var bar: null
  property var surface: null
  property var steps: []
  property int step: 0

  readonly property var baseLayout: ({
    left: [{ id: "test.left" }],
    centerBegin: [{ id: "test.empty" }],
    center: [{ id: "test.clock" }],
    centerEnd: [],
    right: [{ id: "test.right" }]
  })

  function check(condition, message) {
    if (!condition) failures = failures.concat([String(message)])
  }

  function finish() {
    Commons.Color.loadShell("")
    Style.reduceMotionOverride = null
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
    quitter.start()
  }

  function findBarStrip(win) {
    if (!win || !win.contentItem) return null
    var children = win.contentItem.children
    for (var i = 0; i < children.length; i++) {
      if (children[i] && children[i].effectiveBarRadius !== undefined) return children[i]
    }
    return null
  }

  Component {
    id: testWidget

    Rectangle {
      property var bar: null
      property string moduleName: ""
      property var settings: ({})
      property string fixedEdge: "center"
      implicitWidth: bar && bar.vertical ? bar.barSize : 44
      implicitHeight: bar && bar.vertical ? 44 : (bar ? bar.barSize : 26)
      color: "steelblue"
    }
  }

  Component {
    id: emptyWidget

    Item {
      property var bar: null
      property string moduleName: ""
      property var settings: ({})
      property string fixedEdge: "center"
      visible: false
      implicitWidth: 0
      implicitHeight: 0
    }
  }

  QtObject {
    id: registry
    property int revision: 0
    property var widgets: ({
      "test.left": { component: testWidget },
      "test.clock": { component: testWidget },
      "test.right": { component: testWidget },
      "test.empty": { component: emptyWidget }
    })
    function metadataFor(id) { return widgets[id] ? { firstParty: true } : null }
  }

  QtObject {
    id: host
    property var config: ({ bar: { position: "top", background: "opaque", layout: root.baseLayout } })
    function mutateShellConfig(mutator) {
      var copy = JSON.parse(JSON.stringify(config))
      mutator(copy)
      config = copy
    }
  }

  // Exercise BarChip directly alongside Bar.qml.
  Item {
    id: chipStage
    width: 120
    height: 40

    BarChip {
      id: idleChip
      width: 60
      height: 24
      lit: false
      hovered: false
    }

    BarChip {
      id: activeChip
      width: 60
      height: 24
      lit: true
      hovered: false
    }
  }

  FileView {
    id: result
    path: root.resultPath
    atomicWrites: true
  }

  Component.onCompleted: {
    Style.reduceMotionOverride = true
    Commons.Color.loadShell("")

    steps = [
      [function() {
        var component = Qt.createComponent("file://" + root.rootPath + "/shell/plugins/bar/Bar.qml")
        if (component.status !== Component.Ready) {
          root.check(false, "Bar.qml loads: " + component.errorString())
          return
        }
        root.bar = component.createObject(root, { barWidgetRegistry: registry, shell: host, barConfig: host.config.bar })
        root.bar.barConfig = Qt.binding(function() { return host.config.bar })
      }, 600],
      [function() {
        var leftSlot = root.bar ? root.bar.moduleSlots.filter(function(s) { return s && s.moduleName === "test.left" })[0] : null
        root.surface = leftSlot ? root.bar.slotWindow(leftSlot) : null
        root.check(root.surface !== null && root.surface.visible, "bar surface maps")
        if (!root.surface) return

        // 1. Default edge-to-edge compatibility.
        var strip = root.findBarStrip(root.surface)
        root.check(strip !== null, "barStrip exists inside barWindow")
        root.check(root.surface.thickness === root.bar.barSize, "default thickness equals barSize: " + root.surface.thickness + " vs " + root.bar.barSize)
        root.check(root.surface.exclusiveThickness === root.bar.barSize, "default exclusiveThickness equals barSize")
        root.check(root.surface.surfaceExclusiveZone === root.bar.barSize, "default exclusiveZone equals barSize")
        root.check(root.surface.hasChromePadding === false, "default bar has no chrome padding")
        root.check(root.surface.mask === null, "default bar keeps null input mask")
        root.check(root.bar.barRadius === 0, "default barRadius is 0")
        root.check(root.bar.hasBarGroupChrome === false, "default bar has no group chrome")
        if (strip) {
          root.check(strip.x === 0 && strip.y === 0, "default barStrip sits at origin")
          root.check(strip.width === root.surface.width, "default barStrip spans full width")
          root.check(strip.effectiveBarRadius === 0, "default barStrip effective radius is 0")
        }

        // Default BarChip state.
        root.check(idleChip.color.a === 0, "default idle BarChip is transparent")
        root.check(Math.abs(activeChip.color.a - 0.14) < 0.02, "default active BarChip has 0.14 alpha: " + activeChip.color.a)
        root.check(!idleChip.shadowSpec || !idleChip.shadowSpec.enabled, "default idle BarChip has no shadow")
        root.check(!activeChip.shadowSpec || !activeChip.shadowSpec.enabled, "default active BarChip has no shadow")

        // 2. Floating pill bar with dual outer shadows (Recessed style).
        Commons.Color.loadShell([
          "[bar]",
          'background = "#e0e5ec"',
          'margin = "10 14 0 14"',
          'radius = 999',
          'padding-x = 14',
          'padding-y = 4',
          'shadows = "-6 -6 18 0 #ffffffe6, 7 9 22 0 #aeb9c98c"',
          'item-background = "#d4dce6"',
          'item-background-alpha = 0.5',
          'active-item-background = "#edf1f7"',
          'active-item-background-alpha = 1.0',
          'item-radius = 999',
          'item-shadows = "inset 2 2 4 0 #aeb9c980"',
          'active-item-shadows = "-2 -2 5 0 #ffffffcc, 2 2 5 0 #aeb9c980"'
        ].join("\n"))
      }, 300],
      [function() {
        if (!root.surface) return
        var strip = root.findBarStrip(root.surface)
        var expectedStrip = root.bar.barSize + 8
        root.check(root.surface.stripThickness === expectedStrip, "padding-y adds to stripThickness: " + root.surface.stripThickness + " vs " + expectedStrip)
        root.check(root.surface.exclusiveThickness === 10 + expectedStrip, "floating bar exclusiveZone = marginTop + strip: " + root.surface.exclusiveThickness)
        root.check(root.surface.thickness > root.surface.exclusiveThickness, "floating bar windowThickness reserves bottom outer shadow: " + root.surface.thickness + " > " + root.surface.exclusiveThickness)
        root.check(root.surface.surfaceThickness === root.surface.thickness, "surfaceThickness settles to floating windowThickness")
        root.check(root.surface.surfaceExclusiveZone === root.surface.exclusiveThickness, "surfaceExclusiveZone matches exclusiveThickness")
        root.check(root.surface.hasChromePadding === true, "floating bar reports chrome padding")
        root.check(root.surface.mask !== null, "floating bar masks input to barStrip so shadow region passes clicks through")
        root.check(root.bar.barSizeFor(root.surface.screen.name) === root.surface.exclusiveThickness, "barSizeFor publishes exclusive clearance for popups/notifications")
        if (strip) {
          root.check(strip.x === 14 && strip.y === 10, "barStrip inset by margin left/top: " + strip.x + "," + strip.y)
          root.check(strip.width === root.surface.width - 28, "barStrip width inset by left+right margins: " + strip.width + " vs " + (root.surface.width - 28))
          root.check(strip.height === expectedStrip, "barStrip height matches stripThickness")
          root.check(strip.effectiveBarRadius === expectedStrip / 2, "radius 999 clamps to exact pill radius: " + strip.effectiveBarRadius)
        }

        // Verify BarChip tokens.
        root.check(Math.abs(idleChip.color.a - 0.5) < 0.02, "idle BarChip applies item-background-alpha: " + idleChip.color.a)
        root.check(Math.abs(activeChip.color.a - 1.0) < 0.02, "active BarChip applies active-item-background-alpha: " + activeChip.color.a)
        root.check(idleChip.radius === 12 && activeChip.radius === 12, "item-radius 999 clamps to half chip height: " + idleChip.radius + "," + activeChip.radius)
        root.check(idleChip.shadowSpec && idleChip.shadowSpec.enabled && idleChip.shadowSpec.insetLayers.length === 1, "idle BarChip resolves inset item-shadows")
        root.check(activeChip.shadowSpec && activeChip.shadowSpec.enabled && activeChip.shadowSpec.outerLayers.length === 2, "active BarChip resolves dual outer active-item-shadows")

        // Verify barHidden parks entire window including margins and outer shadow.
        root.bar.barHidden = true
      }, 150],
      [function() {
        if (!root.surface) return
        root.check(root.surface.margins.top === -root.surface.surfaceThickness, "barHidden parks full windowThickness off top edge: " + root.surface.margins.top + " vs " + (-root.surface.surfaceThickness))
        root.bar.barHidden = false

        // 3. Vertical floating bar on left edge.
        host.config = { bar: { position: "left", background: "opaque", layout: root.baseLayout } }
      }, 400],
      [function() {
        if (!root.surface) return
        var expectedVertStrip = root.bar.barSize + 28
        root.check(root.surface.surfaceVertical === true, "left floating bar reanchors vertically")
        root.check(root.surface.stripThickness === expectedVertStrip, "vertical floating bar applies padding-x to strip width: " + root.surface.stripThickness + " vs " + expectedVertStrip)
        root.check(root.surface.exclusiveThickness === 14 + expectedVertStrip + 14, "vertical floating bar exclusiveZone includes left+right margins: " + root.surface.exclusiveThickness)
        root.check(root.surface.thickness > root.surface.exclusiveThickness, "vertical floating bar reserves right outer shadow: " + root.surface.thickness + " > " + root.surface.exclusiveThickness)
        root.bar.barHidden = true
      }, 150],
      [function() {
        if (!root.surface) return
        root.check(root.surface.margins.left === -root.surface.surfaceThickness, "vertical barHidden parks full width off left edge")
        root.bar.barHidden = false

        // 4. Widget groups: recessed wells on top bar, then transparent floating islands.
        host.config = { bar: { position: "top", background: "opaque", layout: root.baseLayout } }
        Commons.Color.loadShell([
          "[bar]",
          'background = "#e0e5ec"',
          'margin = "10 14 0 14"',
          'radius = 999',
          'padding-x = 12',
          'padding-y = 4',
          'group-background = "#d4dce6"',
          'group-background-alpha = 0.9',
          'group-border = "#ffffff"',
          'group-border-width = 1',
          'group-border-alpha = 0.7',
          'group-radius = 999',
          'group-shadows = "inset 3 3 8 0 #aeb9c999, inset -3 -3 8 0 #ffffffd9"',
          'group-padding-x = 8',
          'group-padding-y = 2'
        ].join("\n"))
      }, 400],
      [function() {
        if (!root.surface) return
        root.check(root.bar.hasBarGroupChrome === true, "group tokens activate bar group chrome")
        root.check(root.bar.barGroupPaddingX === 8 && root.bar.barGroupPaddingY === 2, "group padding parses cleanly")
        root.check(root.bar.barGroupShadowSpec && root.bar.barGroupShadowSpec.enabled && root.bar.barGroupShadowSpec.insetLayers.length === 2, "recessed group-shadows parse as dual inset layers")
        var expectedGroupedStrip = root.bar.barSize + (4 + 2) * 2
        root.check(root.surface.stripThickness === expectedGroupedStrip, "grouped stripThickness accommodates padding-y + group-padding-y: " + root.surface.stripThickness + " vs " + expectedGroupedStrip)

        // 5. Transparent floating module islands with outer drop shadows.
        host.config = { bar: { position: "top", background: "none", layout: root.baseLayout } }
        Commons.Color.loadShell([
          "[bar]",
          'margin = "10 14 0 14"',
          'group-background = "#181c24"',
          'group-background-alpha = 0.85',
          'group-radius = 999',
          'group-shadows = "0 6 18 0 #00000040"',
          'group-padding-x = 10',
          'group-padding-y = 3'
        ].join("\n"))
        root.bar.barMist = true
      }, 400],
      [function() {
        if (!root.surface) return
        root.check(root.bar.transparent === true, "island bar runs with transparent barStrip")
        root.check(root.bar.hasOpaqueBarGroup === true, "opaque island group-background suppresses mist and wallpaper recoloring")
        root.check(root.bar.mistLevel === 0, "island bar suppresses edge mist")
        root.check(root.surface.stripThickness === root.bar.barSize + 6, "island bar strip height wraps group-padding-y cleanly")
        root.check(root.surface.thickness > root.surface.exclusiveThickness, "transparent island bar reserves group outer shadow extent: " + root.surface.thickness + " > " + root.surface.exclusiveThickness)

        // Reset to stock theme and verify BarChip returns to default.
        Commons.Color.loadShell("")
      }, 200],
      [function() {
        root.check(root.bar.hasBarGroupChrome === false, "clearing shell.toml turns off bar group chrome")
        root.check(idleChip.color.a === 0, "clearing shell.toml restores transparent idle BarChip")
        root.finish()
      }, 100]
    ]

    driver.interval = steps[0][1]
    driver.start()
  }

  Timer {
    id: driver
    repeat: false
    onTriggered: {
      if (root.step >= root.steps.length) return
      var fn = root.steps[root.step][0]
      root.step++
      fn()
      if (root.step < root.steps.length) {
        driver.interval = root.steps[root.step][1]
        driver.start()
      }
    }
  }

  Timer {
    id: quitter
    interval: 50
    onTriggered: Qt.quit()
  }
}
