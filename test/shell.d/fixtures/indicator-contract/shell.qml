import QtQuick
import Quickshell
import qs.Commons as Commons

ShellRoot {
  id: root

  property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  property var failures: []
  property var commands: []

  function fail(message) {
    failures.push(String(message))
  }

  function assertTrue(condition, message) {
    if (!condition) fail(message)
  }

  function after(interval, callback) {
    var timer = Qt.createQmlObject("import QtQuick; Timer {}", root)
    timer.interval = interval
    timer.triggered.connect(function() {
      timer.destroy()
      callback()
    })
    timer.start()
  }

  QtObject {
    id: notificationService
    property bool doNotDisturb: false
    function setDoNotDisturb(value) {
      doNotDisturb = !!value
    }
  }

  QtObject {
    id: idleService
    property bool stayAwake: false
    readonly property bool idleEnabled: !stayAwake
    function setIdleEnabled(value) {
      stayAwake = !value
    }
  }

  QtObject {
    id: nightlightService
    property bool enabled: false
    function setNightlight(value) {
      enabled = !!value
    }
  }

  QtObject {
    id: remoteSessionService
    property bool active: false
    property var peers: []
    property int refreshes: 0
    function refresh() {
      refreshes++
    }
  }

  QtObject {
    id: mockShell
    function firstPartyServiceFor(id) {
      if (id === "omarchy.notifications") return notificationService
      if (id === "omarchy.idle") return idleService
      if (id === "omarchy.nightlight") return nightlightService
      if (id === "omarchy.remote-session") return remoteSessionService
      return null
    }
  }

  QtObject {
    id: mockBar
    property bool vertical: false
    property int barSize: 26
    property string fontFamily: "monospace"
    property color barForeground: "white"
    property color urgent: "red"
    property bool foregroundAnimationEnabled: false
    property var shell: mockShell
    function run(command) {
      root.commands.push(String(command))
    }
    function showTooltip(target, text) {}
    function hideTooltip(target) {}
    function registerClickTarget(target) {}
    function unregisterClickTarget(target) {}
  }

  QtObject {
    id: indicatorHost
    property bool revealInactiveIndicators: true
    signal refreshRequested()
  }

  function createIndicator(name) {
    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/bar/indicators/" + name + ".qml")
    if (component.status !== Component.Ready) {
      fail(name + " failed to load: " + component.errorString())
      return null
    }

    var item = component.createObject(root, {
      indicatorHost: indicatorHost,
      indicatorBlock: "inactive",
      activeOverride: null
    })
    if (!item) {
      fail(name + " failed to instantiate: " + component.errorString())
      return null
    }
    return item
  }

  function injectBar(item) {
    assertTrue(item.bar === null || item.bar === undefined, item.moduleName + " starts without bar")
    item.bar = mockBar
    assertTrue(item.bar === mockBar, item.moduleName + " accepts delayed bar injection")
  }

  function commandCount(command) {
    var count = 0
    for (var i = 0; i < commands.length; i++) {
      if (commands[i] === command) count++
    }
    return count
  }

  function writeResult() {
    var payload = JSON.stringify({
      ok: failures.length === 0,
      failures: failures,
      commands: commands,
      dnd: notificationService.doNotDisturb
    })

    if (resultPath) {
      Quickshell.execDetached(["bash", "-lc", "printf '%s' " + shellQuote(payload) + " > " + shellQuote(resultPath)])
    }
  }

  function checkIndicatorTray() {
    idleService.setIdleEnabled(true)

    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/bar/widgets/Indicators.qml")
    if (component.status !== Component.Ready) {
      fail("Indicators failed to load: " + component.errorString())
      writeResult()
      return
    }

    var tray = component.createObject(root, {
      bar: mockBar,
      settings: { items: ["StayAwake"] }
    })
    if (!tray) {
      fail("Indicators failed to instantiate: " + component.errorString())
      writeResult()
      return
    }

    Qt.callLater(function() {
      root.assertTrue(tray.implicitWidth === 0, "inactive indicator tray starts collapsed")
      tray.setIndicatorAreaHovered(true)

      Qt.callLater(function() {
        root.assertTrue(tray.implicitWidth > 0, "inactive indicator tray expands on hover")
        tray.setIndicatorAreaHovered(false)

        root.after(340, function() {
          root.assertTrue(tray.implicitWidth === 0, "inactive indicator tray collapses after hover")
          tray.destroy()
          root.checkFixedEdges([["start", false], ["end", false], ["start", true], ["end", true]])
        })
      })
    })
  }

  function indicatorSlot(item, id) {
    if (!item) return null
    if (item.indicatorId === id && typeof item.slotShown === "boolean") return item
    var children = item.children || []
    for (var i = 0; i < children.length; i++) {
      var found = indicatorSlot(children[i], id)
      if (found) return found
    }
    return null
  }

  function hoverIndicator(slot, hovered) {
    var children = slot.children[0].item.children
    for (var i = 0; i < children.length; i++) {
      var area = children[i]
      if (area.hoverEnabled === undefined || typeof area.entered !== "function") continue
      if (hovered) area.entered()
      else area.exited()
      return
    }
    fail("indicator has no hover area")
  }

  // Rows and columns lay out on the next frame, and this fixture has no window
  // to draw one. Run the pending layouts innermost first, as a frame would.
  function layOut(item) {
    var children = item.children || []
    for (var i = 0; i < children.length; i++) layOut(children[i])
    if (typeof item.forceLayout === "function") item.forceLayout()
  }

  function checkFixedEdges(cases) {
    if (cases.length === 0) {
      checkInactiveOrders([false, true])
      return
    }
    checkFixedEdge(cases[0][0], cases[0][1], function() {
      root.checkFixedEdges(cases.slice(1))
    })
  }

  function checkInactiveOrders(cases) {
    if (cases.length === 0) {
      checkTraySection(function() {
        checkDeferredReorder(writeResult)
      })
      return
    }
    checkInactiveOrder(cases[0], function() {
      root.checkInactiveOrders(cases.slice(1))
    })
  }

  // In the tray's drawer, an idle widget with its icons hidden takes no room,
  // leaving nothing to hover, so there it shows them without one.
  function checkTraySection(done) {
    notificationService.doNotDisturb = false
    remoteSessionService.active = false
    nightlightService.setNightlight(false)
    idleService.setIdleEnabled(true)

    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/bar/widgets/Indicators.qml")
    var tray = component.createObject(root)
    if (!tray) {
      fail("tray section: Indicators failed to instantiate: " + component.errorString())
      done()
      return
    }
    tray.fixedEdge = "start"
    tray.inTraySection = true
    tray.bar = mockBar
    tray.moduleName = "omarchy.indicators"
    tray.settings = { items: ["Dnd", "NightLight"] }

    Qt.callLater(function() {
      root.layOut(tray)
      root.assertTrue(tray.implicitWidth > 0, "tray section: idle indicators show without a hover, got width " + tray.implicitWidth)
      tray.destroy()
      done()
    })
  }

  // Facing the other way, the widget mirrors its inactive icons along with its
  // blocks, so they read outward from the active block from either side.
  // Turning around moves the icons; it builds none of them again.
  function checkInactiveOrder(vertical, done) {
    var label = "inactive order " + (vertical ? "vertical" : "horizontal")
    var ids = ["Dnd", "NightLight", "StayAwake"]
    notificationService.doNotDisturb = false
    remoteSessionService.active = false
    nightlightService.setNightlight(false)
    idleService.setIdleEnabled(true)
    mockBar.vertical = vertical

    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/bar/widgets/Indicators.qml")
    var tray = component.createObject(root)
    if (!tray) {
      fail(label + ": Indicators failed to instantiate: " + component.errorString())
      mockBar.vertical = false
      done()
      return
    }
    tray.fixedEdge = "end"
    tray.bar = mockBar
    tray.moduleName = "omarchy.indicators"
    tray.settings = { items: ids }
    tray.setIndicatorAreaHovered(true)

    function slots() {
      return ids.map(function(id) { return root.indicatorSlot(tray, id) })
    }

    function order(found) {
      if (found.some(function(slot) { return !slot })) return "missing"
      var placed = found.map(function(slot, at) {
        var point = slot.mapToItem(tray, 0, 0)
        return { id: ids[at], at: vertical ? point.y : point.x }
      })
      placed.sort(function(a, b) { return a.at - b.at })
      return placed.map(function(item) { return item.id }).join(",")
    }

    function finish() {
      mockBar.vertical = false
      tray.destroy()
      done()
    }

    Qt.callLater(function() {
      root.layOut(tray)
      var before = slots()
      var endOrder = order(before)
      root.assertTrue(endOrder === "Dnd,NightLight,StayAwake", label + ": an end-fixed widget shows its inactive icons in layout order, got " + endOrder)
      tray.fixedEdge = "start"

      Qt.callLater(function() {
        root.layOut(tray)
        var after = slots()
        var startOrder = order(after)
        root.assertTrue(startOrder === "StayAwake,NightLight,Dnd", label + ": a start-fixed widget mirrors its inactive icons, got " + startOrder)
        root.assertTrue(after.every(function(slot, at) { return slot === before[at] }), label + ": turning around keeps every inactive icon")
        finish()
      })
    })
  }

  // Revealing the inactive icons, or another one turning active, grows the
  // widget. Whatever was already showing must keep its distance from the edge
  // the bar holds still, or its click target slides out from under the pointer.
  function checkFixedEdge(edge, vertical, done) {
    var label = edge + (vertical ? " vertical" : " horizontal")
    var awayFromEdge = edge === "start" ? "NightLight,StayAwake" : "StayAwake,NightLight"
    notificationService.doNotDisturb = false
    remoteSessionService.active = false
    nightlightService.setNightlight(true)
    idleService.setIdleEnabled(false)
    mockBar.vertical = vertical

    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/bar/widgets/Indicators.qml")
    var tray = component.createObject(root)
    if (!tray) {
      fail(label + ": Indicators failed to instantiate: " + component.errorString())
      mockBar.vertical = false
      done()
      return
    }
    // In the order the bar's slots inject: the edge ahead of the bar, which is
    // what sets the indicators that are already active reporting in.
    tray.fixedEdge = edge
    tray.bar = mockBar
    tray.moduleName = "omarchy.indicators"
    tray.settings = { items: ["NightLight", "StayAwake"] }

    function extent() {
      return vertical ? tray.height : tray.width
    }

    function span(slot) {
      var point = slot.mapToItem(tray, 0, 0)
      var start = vertical ? point.y : point.x
      return { start: start, end: start + (vertical ? slot.height : slot.width) }
    }

    function distance(slot) {
      var slotSpan = span(slot)
      return edge === "start" ? slotSpan.start : extent() - slotSpan.end
    }

    // A span as distances from the fixed edge, which holds still on the bar
    // while the widget grows.
    function fromEdge(itemSpan) {
      return edge === "start" ? itemSpan : { start: extent() - itemSpan.end, end: extent() - itemSpan.start }
    }

    function hiddenBlockZone() {
      var children = tray.children || []
      for (var i = 0; i < children.length; i++) {
        if (children[i].objectName === "hiddenBlockZone") return children[i]
      }
      return null
    }

    function finish() {
      mockBar.vertical = false
      idleService.setIdleEnabled(true)
      tray.destroy()
      done()
    }

    Qt.callLater(function() {
      var startup = tray.activeIndicatorIds.join(",")
      root.assertTrue(startup === awayFromEdge, label + ": indicators already active at startup line up from the fixed edge in layout order, expected " + awayFromEdge + ", got " + startup)
      idleService.setIdleEnabled(true)

      Qt.callLater(function() {
        root.layOut(tray)
        var nightLight = root.indicatorSlot(tray, "NightLight")
        root.assertTrue(!!nightLight && nightLight.visible, label + ": Night Light shows while active")
        if (!nightLight) {
          finish()
          return
        }
        var collapsedExtent = extent()
        var collapsedDistance = distance(nightLight)
        var zone = hiddenBlockZone()
        var hiddenZone = zone ? fromEdge(span(zone)) : null
        root.assertTrue(!!zone, label + ": the widget has a hover zone for its hidden icons")
        root.hoverIndicator(nightLight, true)

        Qt.callLater(function() {
          root.layOut(tray)
          var stayAwake = root.indicatorSlot(tray, "StayAwake")
          var revealedDistance = distance(nightLight)
          if (hiddenZone && stayAwake) {
            var revealedAt = fromEdge(span(stayAwake))
            root.assertTrue(hiddenZone.start <= revealedAt.start && hiddenZone.end >= revealedAt.end,
              label + ": hovering where a hidden icon reveals reaches the zone (zone " + hiddenZone.start + "-" + hiddenZone.end +
              ", icon " + revealedAt.start + "-" + revealedAt.end + " from the fixed edge)")
          }
          root.assertTrue(extent() > collapsedExtent, label + ": revealing grows the widget")
          root.assertTrue(revealedDistance === collapsedDistance,
            label + ": revealing keeps the active icon " + collapsedDistance + "px from the fixed edge, got " + revealedDistance)
          if (stayAwake) {
            var active = span(nightLight)
            var inactive = span(stayAwake)
            var farSide = edge === "start" ? inactive.start >= active.end : inactive.end <= active.start
            root.assertTrue(farSide, label + ": inactive icons reveal on the far side of the active ones (active " +
              active.start + "-" + active.end + ", inactive " + inactive.start + "-" + inactive.end + ")")
          } else {
            root.fail(label + ": Stay Awake shows in the revealed inactive block")
          }
          if (stayAwake) {
            root.hoverIndicator(stayAwake, true)
            root.hoverIndicator(nightLight, false)
            root.assertTrue(tray.indicatorItemHovered, label + ": entering the next icon before leaving the previous keeps the reveal")
            root.hoverIndicator(stayAwake, false)
          } else {
            root.hoverIndicator(nightLight, false)
          }
          root.after(340, function() {
            idleService.setIdleEnabled(false)
            Qt.callLater(function() {
              var actual = tray.activeIndicatorIds.join(",")
              root.assertTrue(actual === awayFromEdge, label + ": a newly active icon lands away from the fixed edge, expected " + awayFromEdge + ", got " + actual)
              tray.settings = { items: ["RemoteSession", "NightLight"] }
              remoteSessionService.active = true
              Qt.callLater(function() {
                var remoteSlot = root.indicatorSlot(tray, "RemoteSession")
                if (remoteSlot) {
                  root.hoverIndicator(remoteSlot, true)
                  remoteSessionService.active = false
                  root.after(200, function() {
                    root.assertTrue(!tray.indicatorItemHovered, label + ": disabling a hovered non-revealable icon releases its hold")
                    finish()
                  })
                } else {
                  root.fail(label + ": Remote Session slot missing")
                  finish()
                }
              })
            })
          })
        })
      })
    })
  }

  // Toggling an indicator while hovered updates it in place rather than
  // moving its click target out from under the pointer. Only once hover ends
  // does it glide into the active/inactive partition for the next hover.
  function checkDeferredReorder(done) {
    var ids = ["ScreenRecording", "Reminder", "NightLight", "Dnd", "StayAwake"]
    notificationService.doNotDisturb = false
    remoteSessionService.active = false
    nightlightService.setNightlight(false)
    idleService.setIdleEnabled(false)
    mockBar.vertical = false

    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/bar/widgets/Indicators.qml")
    var tray = component.createObject(root)
    if (!tray) {
      fail("deferred reorder: Indicators failed to instantiate: " + component.errorString())
      done()
      return
    }
    tray.fixedEdge = "end"
    tray.bar = mockBar
    tray.moduleName = "omarchy.indicators"
    tray.settings = { items: ids }

    function visibleOrder() {
      var placed = []
      for (var i = 0; i < ids.length; i++) {
        var slot = root.indicatorSlot(tray, ids[i])
        if (slot && slot.visible) placed.push({ id: ids[i], x: slot.x })
      }
      placed.sort(function(a, b) { return a.x - b.x })
      return placed.map(function(item) { return item.id }).join(",")
    }

    function finish() {
      idleService.setIdleEnabled(true)
      nightlightService.setNightlight(false)
      notificationService.doNotDisturb = false
      tray.destroy()
      done()
    }

    Qt.callLater(function() {
      root.assertTrue(visibleOrder() === "StayAwake", "deferred reorder: starts collapsed to active E, got " + visibleOrder())
      tray.hoverRevealHeld = true

      Qt.callLater(function() {
        root.assertTrue(visibleOrder() === "ScreenRecording,Reminder,NightLight,Dnd,StayAwake", "deferred reorder: hover reveals abcdE, got " + visibleOrder())
        var nlSlot = root.indicatorSlot(tray, "NightLight")
        var staySlot = root.indicatorSlot(tray, "StayAwake")
        var nlHoveredX = nlSlot ? nlSlot.x : -1
        var stayHoveredX = staySlot ? staySlot.x : -1

        nightlightService.setNightlight(true)
        Qt.callLater(function() {
          root.assertTrue(visibleOrder() === "ScreenRecording,Reminder,NightLight,Dnd,StayAwake", "deferred reorder: toggling c on stays abCdE while hovered, got " + visibleOrder())
          root.assertTrue(nlSlot && nlSlot.x === nlHoveredX, "deferred reorder: toggled icon stays at x=" + nlHoveredX + ", got " + (nlSlot ? nlSlot.x : -1))

          // Leaving triggers the 140ms glide while keeping widget extent steady
          // so anchored icons don't wobble on GridLayout ceil-rounding.
          tray.hoverRevealHeld = false
          if (tray.collapsing) {
            root.assertTrue(tray.implicitWidth === 105, "deferred reorder: width holds steady during collapse glide, got " + tray.implicitWidth)
            root.assertTrue(staySlot && staySlot.x === stayHoveredX, "deferred reorder: anchored icon holds x during collapse glide")
            var midX = tray.animatedSlotOffset("NightLight", 0.5)
            root.assertTrue(midX > nlHoveredX && midX < stayHoveredX, "deferred reorder: newly active icon glides toward fixed edge, midX=" + midX)
          }

          root.after(240, function() {
            root.assertTrue(!tray.collapsing, "deferred reorder: collapse glide finishes")
            root.assertTrue(visibleOrder() === "NightLight,StayAwake", "deferred reorder: collapses to CE, got " + visibleOrder())

            tray.hoverRevealHeld = true
            Qt.callLater(function() {
              root.assertTrue(visibleOrder() === "ScreenRecording,Reminder,Dnd,NightLight,StayAwake", "deferred reorder: next hover shows abdCE, got " + visibleOrder())
              var nlActiveX = nlSlot ? nlSlot.x : -1

              nightlightService.setNightlight(false)
              Qt.callLater(function() {
                root.assertTrue(visibleOrder() === "ScreenRecording,Reminder,Dnd,NightLight,StayAwake", "deferred reorder: toggling C off stays abdcE while hovered, got " + visibleOrder())
                root.assertTrue(nlSlot && nlSlot.x === nlActiveX, "deferred reorder: deactivated icon stays at x=" + nlActiveX + ", got " + (nlSlot ? nlSlot.x : -1))

                tray.hoverRevealHeld = false
                root.after(240, function() {
                  root.assertTrue(visibleOrder() === "StayAwake", "deferred reorder: collapses back to E, got " + visibleOrder())

                  tray.hoverRevealHeld = true
                  Qt.callLater(function() {
                    root.assertTrue(visibleOrder() === "ScreenRecording,Reminder,NightLight,Dnd,StayAwake", "deferred reorder: re-hover restores abcdE, got " + visibleOrder())
                    tray.hoverRevealHeld = false
                    tray.cancelCollapse()

                    tray.settings = { items: ids, alwaysShow: true }
                    notificationService.doNotDisturb = true
                    Qt.callLater(function() {
                      root.assertTrue(visibleOrder() === "ScreenRecording,Reminder,NightLight,Dnd,StayAwake", "deferred reorder: alwaysShow keeps fixed canonical order, got " + visibleOrder())
                      checkActiveOnlyNewcomers(["end", "start"], finish)
                    })
                  })
                })
              })
            })
          })
        })
      })
    })
  }

  // Active-only indicators that turn on during hover must appear strictly on
  // the far non-fixed edge and join frozenVisibleIds so neither a second
  // newcomer nor a deactivation during the same hover shifts existing slots.
  function checkActiveOnlyNewcomers(edges, done) {
    if (edges.length === 0) {
      done()
      return
    }
    var edge = edges[0]
    var label = "active-only newcomers (" + edge + ")"
    var ids = ["PasswordlessSudo", "RemoteSession", "Dnd"]
    notificationService.doNotDisturb = true
    remoteSessionService.active = false
    mockBar.vertical = false

    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/bar/widgets/Indicators.qml")
    var tray = component.createObject(root)
    if (!tray) {
      fail(label + ": Indicators failed to instantiate: " + component.errorString())
      done()
      return
    }
    tray.fixedEdge = edge
    tray.bar = mockBar
    tray.moduleName = "omarchy.indicators"
    tray.settings = { items: ids }

    function visibleOrder() {
      var placed = []
      for (var i = 0; i < ids.length; i++) {
        var slot = root.indicatorSlot(tray, ids[i])
        if (slot && slot.visible) placed.push({ id: ids[i], x: slot.x })
      }
      placed.sort(function(a, b) { return a.x - b.x })
      return placed.map(function(item) { return item.id }).join(",")
    }

    function distFromFixed(slot) {
      return edge === "start" ? slot.x : (tray.implicitWidth - slot.x)
    }

    Qt.callLater(function() {
      tray.hoverRevealHeld = true
      Qt.callLater(function() {
        var sudoSlot = root.indicatorSlot(tray, "PasswordlessSudo")
        var remoteSlot = root.indicatorSlot(tray, "RemoteSession")
        var dndSlot = root.indicatorSlot(tray, "Dnd")
        var dndDist = distFromFixed(dndSlot)

        tray.setIndicatorActive("PasswordlessSudo", true)
        Qt.callLater(function() {
          var expectedFirst = edge === "start" ? "Dnd,PasswordlessSudo" : "PasswordlessSudo,Dnd"
          root.assertTrue(visibleOrder() === expectedFirst, label + ": first newcomer lands on far edge, expected " + expectedFirst + ", got " + visibleOrder())
          root.assertTrue(distFromFixed(dndSlot) === dndDist, label + ": first newcomer keeps Dnd anchored")
          var sudoDist = distFromFixed(sudoSlot)

          remoteSessionService.active = true
          Qt.callLater(function() {
            var expectedSecond = edge === "start" ? "Dnd,PasswordlessSudo,RemoteSession" : "RemoteSession,PasswordlessSudo,Dnd"
            root.assertTrue(visibleOrder() === expectedSecond, label + ": second newcomer lands beyond first without inserting between icons, expected " + expectedSecond + ", got " + visibleOrder())
            root.assertTrue(distFromFixed(sudoSlot) === sudoDist, label + ": second newcomer keeps first newcomer click target steady")
            root.assertTrue(distFromFixed(dndSlot) === dndDist, label + ": second newcomer keeps Dnd anchored")
            var remoteDist = distFromFixed(remoteSlot)

            tray.setIndicatorActive("PasswordlessSudo", false)
            Qt.callLater(function() {
              root.assertTrue(sudoSlot && sudoSlot.visible, label + ": deactivated newcomer stays in place until hover ends")
              root.assertTrue(distFromFixed(remoteSlot) === remoteDist, label + ": deactivating first newcomer keeps second newcomer steady")
              root.assertTrue(distFromFixed(dndSlot) === dndDist, label + ": deactivating first newcomer keeps Dnd steady")

              tray.hoverRevealHeld = false
              root.after(240, function() {
                var expectedCollapsed = edge === "start" ? "Dnd,RemoteSession" : "RemoteSession,Dnd"
                root.assertTrue(visibleOrder() === expectedCollapsed, label + ": deactivated newcomer collapses on leave, expected " + expectedCollapsed + ", got " + visibleOrder())
                remoteSessionService.active = false
                tray.destroy()
                checkActiveOnlyNewcomers(edges.slice(1), done)
              })
            })
          })
        })
      })
    })
  }

  function shellQuote(value) {
    return "'" + String(value).replace(/'/g, "'\\''") + "'"
  }

  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")

  // Indicator text comes from the catalogs, which load just after the
  // shell starts; check once they have.
  Timer {
    interval: 1
    running: Object.keys(Commons.I18n.strings).length > 0
    repeat: false
    onTriggered: {
      var dnd = root.createIndicator("Dnd")
      if (dnd) {
        dnd.moduleName = "Dnd"
        root.injectBar(dnd)
        notificationService.doNotDisturb = false
        dnd.triggerPress(Qt.LeftButton)
        root.assertTrue(notificationService.doNotDisturb === true, "DND left click toggles notification service")
      }

      var nightLight = root.createIndicator("NightLight")
      if (nightLight) {
        nightLight.moduleName = "NightLight"
        root.injectBar(nightLight)
        nightLight.triggerPress(Qt.LeftButton)
        root.assertTrue(nightlightService.enabled === true, "Night Light left click toggles the nightlight service")
      }

      var screenRecording = root.createIndicator("ScreenRecording")
      if (screenRecording) {
        screenRecording.moduleName = "ScreenRecording"
        root.injectBar(screenRecording)
        screenRecording.triggerPress(Qt.LeftButton)
        root.assertTrue(root.commandCount("omarchy-menu toggle trigger.capture.screenrecord") === 1, "Screen Recording left click opens capture menu when idle")
        screenRecording.recording = true
        screenRecording.triggerPress(Qt.LeftButton)
        root.assertTrue(root.commandCount("omarchy-capture-screenrecording --stop-recording") === 1, "Screen Recording left click stops active recording")
      }

      var remoteSession = root.createIndicator("RemoteSession")
      if (remoteSession) {
        remoteSession.moduleName = "RemoteSession"
        root.injectBar(remoteSession)
        root.assertTrue(remoteSession.active === false, "Remote Session starts inactive without a gliff server")
        root.assertTrue(remoteSession.pressable === false, "Remote Session is not pressable")
        remoteSessionService.active = true
        remoteSessionService.peers = ["10.0.0.5"]
        root.assertTrue(remoteSession.active === true, "Remote Session follows the service state")
        root.assertTrue(remoteSession.tooltipText === "Remote session from 10.0.0.5", "Remote Session tooltip names the connected peer")
        indicatorHost.refreshRequested()
        root.assertTrue(remoteSessionService.refreshes === 1, "Remote Session refresh re-probes the service")
      }

      var passwordlessIndicators = ["PasswordlessLogin", "PasswordlessSudo"]
      for (var p = 0; p < passwordlessIndicators.length; p++) {
        var name = passwordlessIndicators[p]
        var item = root.createIndicator(name)
        if (item) {
          item.moduleName = name
          root.assertTrue(item.revealWhenInactive === false, name + " opts out of inactive hover reveal")
          root.assertTrue(item.belongsInBlock === false && item.visible === false, name + " stays hidden in the inactive block even while revealed")
          item.destroy()
        }
      }

      var stayAwake = root.createIndicator("StayAwake")
      if (stayAwake) {
        stayAwake.moduleName = "StayAwake"
        root.injectBar(stayAwake)
        stayAwake.triggerPress(Qt.LeftButton)
        root.assertTrue(idleService.stayAwake === true, "Stay Awake left click toggles the idle service")
      }

      root.checkIndicatorTray()
    }
  }
}
