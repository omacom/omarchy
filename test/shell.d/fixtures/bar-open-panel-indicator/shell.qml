import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons

// Exercises Bar.qml's ModuleSlot open-panel indicator directly:
// - an empty slot (activeItem === null) never counts as open when activePopout is null
// - a mark-anchored widget tracks its mark live and holds that position across the 120ms fade-out
// - clearing openPanelIndicatorItem before releasePopout (Tray's order) never flashes at slot center
// - re-opening on another mark or slot-centered mid-fade immediately snaps to the new geometry
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []
  property var bar: null
  property var surface: null
  property var traySlot: null
  property var hintedSlot: null
  property var emptySlot: null
  property var steps: []
  property int step: 0

  function check(condition, message) {
    if (!condition) failures = failures.concat([String(message)])
  }

  function slotOf(name) {
    var found = bar.moduleSlots.filter(function(slot) {
      return slot && slot.moduleName === name && root.bar.slotWindow(slot) === root.surface
    })
    return found[0] || null
  }

  function near(actual, expected, tolerance) {
    return Math.abs(actual - expected) <= (tolerance === undefined ? 1 : tolerance)
  }

  Component {
    id: markWidget

    Item {
      id: widget
      property var bar: null
      property string moduleName: ""
      property var settings: ({})
      property string fixedEdge: "center"
      property real revealProgress: 1
      property bool menuOpen: false
      property bool manageOpen: false
      property var activeAnchor: null
      // Declared before onMenuOpenChanged just like Tray.qml so
      // openPanelIndicatorItem clears before releasePopout runs.
      readonly property Item openPanelIndicatorItem: menuOpen ? activeAnchor : null
      readonly property Item leftMark: leftIcon
      readonly property Item rightMark: rightIcon
      property real baseWidth: 120

      implicitWidth: baseWidth
      implicitHeight: 26

      onMenuOpenChanged: {
        if (!bar) return
        if (menuOpen) bar.requestPopout(widget)
        else if (!manageOpen) bar.releasePopout(widget)
      }
      onManageOpenChanged: {
        if (!bar) return
        if (manageOpen) bar.requestPopout(widget)
        else if (!menuOpen) bar.releasePopout(widget)
      }

      Item {
        id: leftIcon
        x: 10
        y: 1
        width: 24
        height: 24
      }

      Item {
        id: rightIcon
        x: 64 + Math.round(widget.revealProgress * 20)
        y: 1
        width: 24
        height: 24
      }
    }
  }

  Component {
    id: hintedWidget

    Item {
      property var bar: null
      property string moduleName: ""
      property var settings: ({})
      property string fixedEdge: "center"
      readonly property real openPanelIndicatorWidth: 44

      implicitWidth: 80
      implicitHeight: 26
    }
  }

  QtObject {
    id: registry

    property int revision: 0
    property var widgets: ({
      "test.mark": { component: markWidget },
      "test.hinted": { component: hintedWidget }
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
          left: [{ id: "test.hinted" }],
          right: [{ id: "test.mark" }, { id: "test.unregistered" }]
        }
      }
    })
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
      }, 600],

      [function() {
        var any = root.bar.moduleSlots[0]
        root.surface = any ? root.bar.slotWindow(any) : null
        root.traySlot = root.slotOf("test.mark")
        root.hintedSlot = root.slotOf("test.hinted")
        root.emptySlot = root.slotOf("test.unregistered")
        root.check(!!root.traySlot && !!root.hintedSlot && !!root.emptySlot, "all test slots are present")
        if (!root.traySlot || !root.hintedSlot || !root.emptySlot) return

        // Bug 1: null activeItem with null activePopout must never count as open.
        root.emptySlot.host = null
        root.check(root.bar.activePopout === null && root.emptySlot.activeItem === null, "empty slot has null activeItem while activePopout is null")
        root.check(root.emptySlot.panelOpen === false, "empty slot panelOpen stays false when activePopout is null")

        // Open mark-anchored panel on rightIcon (x=84, width=24 -> center=96, extent=13).
        var tray = root.traySlot.activeItem
        tray.activeAnchor = tray.rightMark
        tray.menuOpen = true
        root.check(root.traySlot.panelOpen === true, "mark widget panelOpen is true when opened")
        root.check(root.near(root.traySlot.panelIndicatorCenter, 96), "indicator opens at rightMark center 96, got " + root.traySlot.panelIndicatorCenter)
        root.check(root.traySlot.panelIndicatorExtent === 13, "indicator opens at rightMark extent 13, got " + root.traySlot.panelIndicatorExtent)

        // Moving revealProgress while open updates center live (x=64, width=24 -> center=76).
        tray.revealProgress = 0
        root.check(root.near(root.traySlot.panelIndicatorCenter, 76), "indicator tracks revealProgress live to 76, got " + root.traySlot.panelIndicatorCenter)
      }, 150],

      [function() {
        // Bug 2: Closing clears openPanelIndicatorItem before releasePopout
        // and shrinks the drawer. Indicator must hold 76/13 across fade-out.
        var tray = root.traySlot.activeItem
        tray.menuOpen = false
        tray.baseWidth = 40
        root.check(root.traySlot.panelOpen === false, "mark widget panelOpen flips false on close")
        root.check(root.near(root.traySlot.panelIndicatorCenter, 76), "indicator holds mark center 76 immediately on close, got " + root.traySlot.panelIndicatorCenter)
        root.check(root.traySlot.panelIndicatorExtent === 13, "indicator holds mark extent 13 immediately on close, got " + root.traySlot.panelIndicatorExtent)
      }, 40],

      [function() {
        // Still mid-fade (~40ms into 120ms fade-out): must stay frozen at 76/13.
        root.check(root.near(root.traySlot.panelIndicatorCenter, 76), "indicator stays at 76 mid-fade, got " + root.traySlot.panelIndicatorCenter)
        root.check(root.traySlot.panelIndicatorExtent === 13, "indicator stays at extent 13 mid-fade, got " + root.traySlot.panelIndicatorExtent)

        // Re-opening mid-fade on leftMark (x=10, width=24 -> center=22) snaps immediately.
        var tray = root.traySlot.activeItem
        tray.baseWidth = 120
        tray.activeAnchor = tray.leftMark
        tray.menuOpen = true
        root.check(root.near(root.traySlot.panelIndicatorCenter, 22), "re-opening mid-fade on leftMark snaps to 22, got " + root.traySlot.panelIndicatorCenter)
        root.check(root.traySlot.panelIndicatorExtent === 13, "re-opening mid-fade keeps mark extent 13, got " + root.traySlot.panelIndicatorExtent)
      }, 150],

      [function() {
        // Close leftMark, then mid-fade open slot-centered managePopup (no mark).
        var tray = root.traySlot.activeItem
        tray.menuOpen = false
        root.check(root.near(root.traySlot.panelIndicatorCenter, 22), "closing leftMark freezes at 22, got " + root.traySlot.panelIndicatorCenter)
      }, 30],

      [function() {
        var tray = root.traySlot.activeItem
        tray.manageOpen = true
        root.check(root.traySlot.panelOpen === true, "slot-centered popup opens on same widget")
        root.check(root.near(root.traySlot.panelIndicatorCenter, 60), "slot-centered popup snaps to slot center 60, got " + root.traySlot.panelIndicatorCenter)
        root.check(root.traySlot.panelIndicatorExtent === 66, "slot-centered popup uses slot extent 66, got " + root.traySlot.panelIndicatorExtent)

        // Switch from mark widget to hinted widget (center=40, extent=44).
        tray.manageOpen = false
        root.bar.requestPopout(root.hintedSlot.activeItem)
        root.check(root.hintedSlot.panelOpen === true, "hinted widget opens")
        root.check(root.near(root.hintedSlot.panelIndicatorCenter, 40), "hinted widget uses slot center 40, got " + root.hintedSlot.panelIndicatorCenter)
        root.check(root.hintedSlot.panelIndicatorExtent === 44, "hinted widget uses openPanelIndicatorWidth 44, got " + root.hintedSlot.panelIndicatorExtent)
      }, 150],

      [function() {
        // Close hinted widget and immediately drop its host so activeItem becomes null.
        root.bar.releasePopout(root.hintedSlot.activeItem)
        root.hintedSlot.host = null
        root.check(root.hintedSlot.panelOpen === false, "panelOpen stays false when activeItem clears on close")
        root.check(root.near(root.hintedSlot.panelIndicatorCenter, 40), "closing and clearing activeItem holds center 40, got " + root.hintedSlot.panelIndicatorCenter)
        root.check(root.hintedSlot.panelIndicatorExtent === 44, "closing and clearing activeItem holds extent 44, got " + root.hintedSlot.panelIndicatorExtent)
      }, 40],

      [function() {
        root.check(root.near(root.hintedSlot.panelIndicatorCenter, 40), "center stays 40 mid-fade after activeItem clears, got " + root.hintedSlot.panelIndicatorCenter)
        root.check(root.hintedSlot.panelIndicatorExtent === 44, "extent stays 44 mid-fade after activeItem clears, got " + root.hintedSlot.panelIndicatorExtent)
      }, 20]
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

  Timer {
    id: quitter
    interval: 50
    onTriggered: Qt.quit()
  }
}
