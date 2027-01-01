import QtQuick
import QtTest
import Quickshell
import Quickshell.Io
import qs.Commons

// Drags widgets along the real bar through its own pointer handlers, and
// checks where they land and that each arrives as the very instance that was
// dragged: two entries alike in every way stay apart, and nothing is built
// again.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []
  property var made: ({})
  property var gone: ({})
  property var bar: null
  // The bar surface the drags happen on, the first there is.
  property var surface: null
  property var firstTwin: null
  property var secondTwin: null
  property var shown: null
  // The slot the pointer is holding.
  property var held: null
  property string counts: ""
  property int thinner: 0
  // Every settle state the bar's surface passes through, in order.
  property var settles: []
  // Where a drop's room showed the widget, and its neighbour, before letting go.
  property real roomAt: -1
  property real neighbourAt: -1
  // How long the left section was with the whole room at one place.
  property real pillsLength: -1
  property var steps: []
  property int step: 0

  function check(condition, message) {
    if (!condition) failures = failures.concat([String(message)])
  }

  function bump(map, name) {
    var next = Object.assign({}, root[map])
    next[name] = (next[name] || 0) + 1
    root[map] = next
  }

  function countsNow() {
    return JSON.stringify(made) + JSON.stringify(gone)
  }

  function ids(region) {
    return (host.config.bar.layout[region] || []).map(function(entry) { return entry.id })
  }

  // A widget's slots on the surface, along the bar.
  function slotsOf(name) {
    var found = bar.moduleSlots.filter(function(slot) {
      return slot && slot.moduleName === name && root.bar.slotWindow(slot) === root.surface
    })
    found.sort(function(a, b) { return root.along(a) - root.along(b) })
    return found
  }

  function slotOf(name, region) {
    return slotsOf(name).filter(function(slot) { return slot.region === region })[0] || null
  }

  function along(item) {
    return item.mapToItem(null, 0, 0).x
  }

  // The length of the left section's widgets and the room a drag opens there.
  function leftLength() {
    return slotOf("test.a", "left").width + slotOf("test.b", "left").width
      + bar.dragSpacers.reduce(function(sum, spacer) { return sum + spacer.width }, 0)
  }

  // Presses a widget and pulls it past the drag threshold.
  function lift(slot) {
    held = slot
    tc.mousePress(slot, slot.width / 2, slot.height / 2)
    tc.mouseMove(slot, slot.width / 2 + 24, slot.height / 2, -1, Qt.LeftButton)
  }

  // Moves the held pointer to `fraction` of the way along `over`.
  function pointAt(over, fraction) {
    var point = held.mapFromItem(over, over.width * fraction, over.height / 2)
    tc.mouseMove(held, point.x, point.y, -1, Qt.LeftButton)
  }

  function letGo(over, fraction) {
    var point = held.mapFromItem(over, over.width * fraction, over.height / 2)
    tc.mouseRelease(held, point.x, point.y)
  }

  // Counts every instance built and torn down. The two test.twin entries are
  // alike in every setting, so only the instances can tell them apart.
  Component {
    id: testWidget

    Rectangle {
      property var bar: null
      property string moduleName: ""
      property var settings: ({})
      property string fixedEdge: "center"

      implicitWidth: 30
      implicitHeight: 20
      color: "steelblue"
      onModuleNameChanged: if (moduleName) root.bump("made", moduleName)
      Component.onDestruction: root.bump("gone", moduleName)
    }
  }

  // A tray as far as the bar sees one: it hosts the tray section, and says
  // which edge the section's widgets grow from.
  Component {
    id: testTray

    Item {
      property var bar: null
      property string moduleName: ""
      property var settings: ({})
      property string fixedEdge: "center"
      property Item sectionHost: section
      readonly property string sectionEdge: fixedEdge === "start" ? "start" : "end"

      implicitWidth: 30 + section.implicitWidth
      implicitHeight: 20

      Item {
        id: section
        x: 30
        implicitWidth: childrenRect.width
        implicitHeight: childrenRect.height
      }
    }
  }

  QtObject {
    id: registry

    property int revision: 0
    property var widgets: ({
      "test.a": { component: testWidget },
      "test.b": { component: testWidget },
      "test.c": { component: testWidget },
      "test.clock": { component: testWidget },
      "test.twin": { component: testWidget },
      "test.inner": { component: testWidget },
      "test.tray": { component: testTray }
    })

    function metadataFor(id) {
      return widgets[id] ? { firstParty: true } : null
    }
  }

  QtObject {
    id: host

    property var config: ({
      bar: {
        position: "top",
        background: "opaque",
        layout: {
          left: [{ id: "test.a" }],
          center: [{ id: "test.clock" }],
          right: [{ id: "test.twin" }, { id: "test.b" }, { id: "test.twin" }, { id: "test.c" }]
        }
      }
    })

    function mutateShellConfig(mutator) {
      var copy = JSON.parse(JSON.stringify(config))
      mutator(copy)
      config = copy
    }
  }

  TestCase {
    id: tc
    name: "bar-drag"
    when: false
  }

  FileView {
    id: result
    path: root.resultPath
  }

  Component.onCompleted: {
    steps = [
      [function() {
        var component = Qt.createComponent("file://" + root.rootPath + "/shell/plugins/bar/Bar.qml")
        if (component.status !== Component.Ready) {
          root.check(false, "Bar.qml loads: " + component.errorString())
          return
        }
        root.bar = component.createObject(root, { barWidgetRegistry: registry, shell: host, barConfig: host.config.bar })
        root.bar.barConfig = Qt.binding(function() { return host.config.bar })
      }, 1200],

      // Two twins in the right section, each marked from inside.
      [function() {
        var a = root.bar.moduleSlots.filter(function(slot) { return slot && slot.moduleName === "test.a" })[0]
        root.surface = a ? root.bar.slotWindow(a) : null
        root.check(root.surface && root.surface.implicitHeight === root.surface.thickness, "the bar's surface is only as tall as its strip: " + (root.surface ? root.surface.implicitHeight + " against " + root.surface.thickness : "no surface"))
        var twins = root.slotsOf("test.twin")
        root.check(twins.length === 2, "the bar shows both twins")
        if (twins.length !== 2) return
        root.firstTwin = twins[0].activeItem
        root.secondTwin = twins[1].activeItem
        root.firstTwin.objectName = "first"
        root.secondTwin.objectName = "second"
        root.counts = root.countsNow()
        root.lift(twins[0])
      }, 180],
      [function() { root.pointAt(root.slotOf("test.a", "left"), 0.8) }, 180],
      [function() {
        root.check(root.surface.implicitHeight === root.surface.thickness, "a drag leaves the surface the size of its strip: " + root.surface.implicitHeight)
        root.letGo(root.slotOf("test.a", "left"), 0.8)
      }, 400],
      [function() {
        root.check(JSON.stringify(root.ids("left")) === JSON.stringify(["test.a", "test.twin"]), "the first twin lands after test.a: " + JSON.stringify(root.ids("left")))
        root.check(JSON.stringify(root.ids("right")) === JSON.stringify(["test.b", "test.twin", "test.c"]), "the right section keeps the other twin: " + JSON.stringify(root.ids("right")))
        var moved = root.slotOf("test.twin", "left")
        var stayed = root.slotOf("test.twin", "right")
        root.check(moved && moved.activeItem === root.firstTwin && moved.activeItem.objectName === "first", "the dragged twin arrives as the very instance dragged")
        root.check(stayed && stayed.activeItem === root.secondTwin && stayed.activeItem.objectName === "second", "the other twin keeps its own instance where it was")
        root.check(root.countsNow() === root.counts, "no widget is built again or torn down: " + root.countsNow())

        // Back into the right section, just before its twin.
        root.lift(moved)
      }, 180],
      [function() { root.pointAt(root.slotOf("test.twin", "right"), 0.2) }, 180],
      [function() { root.letGo(root.slotOf("test.twin", "right"), 0.2) }, 400],
      [function() {
        root.check(JSON.stringify(root.ids("right")) === JSON.stringify(["test.b", "test.twin", "test.twin", "test.c"]), "the twin lands just before its twin: " + JSON.stringify(root.ids("right")))
        var twins = root.slotsOf("test.twin")
        root.check(twins.length === 2 && twins[0].activeItem === root.firstTwin && twins[1].activeItem === root.secondTwin, "side by side, each twin is still its own instance, in the order they were put")
        root.check(root.countsNow() === root.counts, "still nothing is built again or torn down: " + root.countsNow())

        // A widget that shows itself mid-drag can be dropped beside.
        root.shown = root.slotOf("test.c", "right").activeItem
        root.shown.visible = false
      }, 180],
      [function() { root.lift(root.slotOf("test.b", "right")) }, 150],
      [function() { root.shown.visible = true }, 180],
      [function() { root.pointAt(root.slotOf("test.c", "right"), 0.8) }, 180],
      [function() { root.letGo(root.slotOf("test.c", "right"), 0.8) }, 400],
      [function() {
        root.check(JSON.stringify(root.ids("right")) === JSON.stringify(["test.twin", "test.twin", "test.c", "test.b"]), "a widget dropped beside one that showed itself mid-drag lands there: " + JSON.stringify(root.ids("right")))
        root.check(root.countsNow() === root.counts, "the drag builds nothing again: " + root.countsNow())

        // The tray section's widgets grow from the edge the tray anchors the
        // section by, wherever the tray goes.
        host.mutateShellConfig(function(config) {
          config.bar.layout.right.push({ id: "test.tray" })
          config.bar.layout.tray = [{ id: "test.inner" }]
        })
      }, 250],
      [function() {
        var inner = root.slotsOf("test.inner")[0]
        root.check(inner && inner.activeItem.fixedEdge === "end", "a tray in the right section has the widgets in its section grow from its end: " + (inner ? inner.activeItem.fixedEdge : "none shown"))
        host.mutateShellConfig(function(config) {
          config.bar.layout.right = config.bar.layout.right.filter(function(entry) { return entry.id !== "test.tray" })
          config.bar.layout.left.push({ id: "test.tray" })
        })
      }, 250],
      [function() {
        var inner = root.slotsOf("test.inner")[0]
        root.check(inner && inner.activeItem.fixedEdge === "start", "moved to the left section, the tray has them grow from its start: " + (inner ? inner.activeItem.fixedEdge : "none shown"))

        // Moving to a side edge resizes the surface, so the strip turns clear
        // until the surface has its new size.
        host.mutateShellConfig(function(config) { config.bar.position = "left" })
        root.check(root.surface.resizeDue && root.surface.surfaceEdge === "top", "a strip moving to a side edge clears before its surface moves: " + root.surface.resizeDue + " " + root.surface.surfaceEdge)
      }, 1200],
      [function() {
        root.check(root.surface.settle === "" && root.surface.surfaceEdge === "left", "the surface settles on the left edge: " + root.surface.settle + " " + root.surface.surfaceEdge)
        root.check(root.settles.join(",") === "clearing,revealing,", "moving to a side edge clears, then reveals: " + root.settles.join(","))
        root.settles = []
        root.check(root.surface.implicitWidth === root.surface.thickness && root.surface.width === root.surface.thickness, "a side bar's surface is only as wide as its strip: " + root.surface.width + " against " + root.surface.thickness)

        // A thicker bar on the same edge resizes the surface too, so it
        // settles the same way, holding its old thickness while it clears.
        root.thinner = root.surface.surfaceThickness
        Style.barOverrides = { "size-vertical": 44 }
        root.check(root.surface.thickness > root.thinner, "the theme thickens the side bar: " + root.surface.thickness)
        root.check(root.surface.resizeDue && root.surface.surfaceThickness === root.thinner && root.surface.surfaceEdge === "left", "a thicker strip clears before its surface grows, on the same edge: " + root.surface.resizeDue + " " + root.surface.surfaceThickness + " " + root.surface.surfaceEdge)
      }, 1200],
      [function() {
        root.check(root.surface.settle === "" && root.surface.surfaceEdge === "left" && root.surface.surfaceThickness === root.surface.thickness && root.surface.width === root.surface.thickness, "the surface settles at the new thickness: " + root.surface.settle + " " + root.surface.width + " against " + root.surface.thickness)
        root.check(root.settles.join(",") === "clearing,revealing,", "a thicker strip clears, then reveals: " + root.settles.join(","))

        // Hiding mid-settle finishes it at once, at the current edge.
        host.mutateShellConfig(function(config) { config.bar.position = "top" })
        root.surface.follow()
        root.check(root.surface.settle === "clearing", "a strip moving back to the top settles: " + root.surface.settle)
        root.bar.barHidden = true
        root.check(root.surface.settle === "" && root.surface.surfaceEdge === "top" && root.surface.surfaceThickness === root.surface.thickness, "hiding mid-settle finishes it at the current edge: " + root.surface.settle + " " + root.surface.surfaceEdge + " " + root.surface.surfaceThickness + " against " + root.surface.thickness)
        root.bar.barHidden = false
      }, 400],
      [function() {
        // With its frames stopped, as on an output gone to sleep, a settle
        // still finishes, on its watchdog.
        root.settles = []
        Style.barOverrides = { "size-horizontal": 40 }
        root.surface.follow()
        root.check(root.surface.settle === "clearing", "a thicker top strip settles: " + root.surface.settle)
        root.surface.visible = false
      }, 900],
      [function() {
        root.check(root.surface.settle === "" && root.surface.surfaceEdge === "top" && root.surface.surfaceThickness === root.surface.thickness, "a settle whose frames stop finishes at the current thickness: " + root.surface.settle + " " + root.surface.surfaceThickness + " against " + root.surface.thickness)
        root.check(root.settles.join(",") === "clearing,", "with no frames it never reveals, the watchdog finishes it: " + root.settles.join(","))
        root.surface.visible = true
      }, 300],
      [function() {
        // A floating bar hangs off its edge, so the surface reaches from the
        // screen edge to the strip's inner face.
        Style.barOverrides = {}
        host.mutateShellConfig(function(config) { config.bar.floating = true })
      }, 700],
      [function() {
        var reach = root.surface.thickness + root.bar.barMargins.top
        root.check(root.bar.barMargins.top > 0, "a floating top bar sits off the screen edge: " + root.bar.barMargins.top)
        root.check(root.surface.settle === "" && root.surface.implicitHeight === reach && root.surface.height === reach, "a floating bar's surface reaches its strip: " + root.surface.height + " against " + reach)
        root.check(root.surface.exclusiveZone === root.surface.thickness, "a bar floating in the gap reserves what a flush bar reserves: " + root.surface.exclusiveZone + " against " + root.surface.thickness)
        root.check(root.surface.mask !== null, "only a floating bar's strip takes input, not its clear margin")
        Style.barOverrides = { "margin": 14 }
      }, 700],
      [function() {
        var reach = root.surface.thickness + root.bar.barMargins.top
        root.check(root.bar.barMargins.top >= 14 && root.surface.height === reach, "a theme margin deepens the surface: " + root.surface.height + " against " + reach)
        root.check(root.surface.exclusiveZone === reach, "a theme margin is reserved with the bar: " + root.surface.exclusiveZone + " against " + reach)

        // A widget dropped at a pill's end lands where its room showed it,
        // pill padding included, and its neighbour stays put.
        Style.barOverrides = {}
        host.mutateShellConfig(function(config) {
          config.bar.floating = false
          config.bar.pills = "widget"
          config.bar.layout.left = [{ id: "test.a" }, { id: "test.b" }]
          config.bar.layout.right = config.bar.layout.right.filter(function(entry) { return entry.id !== "test.b" })
          delete config.bar.layout.tray
        })
      }, 400],
      [function() {
        root.check(root.bar.pillsOn, "the bar draws widget pills")
        root.lift(root.slotOf("test.a", "left"))
      }, 180],
      [function() { root.pointAt(root.slotOf("test.b", "left"), 0.8) }, 300],
      [function() {
        var spacer = root.bar.dragSpacers[0]
        root.check(spacer, "the drag opens a room after test.b")
        root.roomAt = spacer ? root.along(spacer.widgetRoom || spacer) : -1
        root.neighbourAt = root.along(root.slotOf("test.b", "left"))

        // Halfway there, the pill is split between the two places.
        var halves = {}
        halves[root.bar.barDragHome] = 0.5
        halves[root.bar.dragShareKey(root.bar.barDragRoom)] = 0.5
        root.pillsLength = root.leftLength()
        root.bar.barDragShares = halves
      }, 100],
      [function() {
        root.check(root.slotOf("test.a", "left").width > 0 && root.leftLength() === root.pillsLength, "a pill moving between places keeps the section's length: " + root.leftLength() + " against " + root.pillsLength)
        root.bar.fadeDragRoom(1)
      }, 100],
      [function() {
        root.letGo(root.slotOf("test.b", "left"), 0.8)
      }, 400],
      [function() {
        root.check(JSON.stringify(root.ids("left")) === JSON.stringify(["test.b", "test.a"]), "test.a lands after test.b: " + JSON.stringify(root.ids("left")))
        var landed = root.slotOf("test.a", "left")
        var at = landed ? root.along(landed.widgetRoom) : -1
        root.check(at === root.roomAt, "the dropped widget lands where its room showed it: " + at + " against " + root.roomAt)
        root.check(root.along(root.slotOf("test.b", "left")) === root.neighbourAt, "its neighbour stays put: " + root.along(root.slotOf("test.b", "left")) + " against " + root.neighbourAt)

        // With section pills, the room at a pill's end joins that pill.
        host.mutateShellConfig(function(config) { config.bar.pills = "section" })
      }, 300],
      [function() { root.lift(root.slotOf("test.b", "left")) }, 180],
      [function() { root.pointAt(root.slotOf("test.a", "left"), 0.8) }, 300],
      [function() {
        var spacer = root.bar.dragSpacers[0]
        var first = root.slotOf("test.a", "left")
        var reach = spacer ? root.along(spacer) + spacer.width - root.along(first) : -1
        root.check(spacer && first.pillSpan === reach, "the pill reaches over the room at its end: " + first.pillSpan + " against " + reach)
        root.roomAt = spacer ? root.along(spacer.widgetRoom || spacer) : -1
        root.letGo(first, 0.8)
      }, 400],
      [function() {
        root.check(JSON.stringify(root.ids("left")) === JSON.stringify(["test.a", "test.b"]), "test.b lands after test.a: " + JSON.stringify(root.ids("left")))
        var landed = root.slotOf("test.b", "left")
        var at = landed ? root.along(landed.widgetRoom) : -1
        root.check(at === root.roomAt, "in a section pill too, the dropped widget lands where its room showed it: " + at + " against " + root.roomAt)
      }, 100]
    ]
    stepper.start()
  }

  Timer {
    id: stepper
    interval: 10
    onTriggered: {
      if (root.step >= root.steps.length) {
        result.setText(JSON.stringify({ ok: root.failures.length === 0, failures: root.failures }))
        quitter.start()
        return
      }
      var current = root.steps[root.step++]
      try {
        current[0]()
      } catch (e) {
        root.check(false, "step " + root.step + " threw: " + e)
      }
      interval = current[1]
      restart()
    }
  }

  Connections {
    target: root.surface
    function onSettleChanged() { root.settles.push(root.surface.settle) }
  }

  Timer {
    id: quitter
    interval: 50
    onTriggered: Qt.quit()
  }
}
