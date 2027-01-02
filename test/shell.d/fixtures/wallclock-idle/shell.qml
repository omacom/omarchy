import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Ui

ShellRoot {
  id: root

  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  property var failures: []
  property bool finished: false

  function fail(message) {
    failures.push(String(message))
  }

  function assertTrue(condition, message) {
    if (!condition) fail(message)
  }

  function assertEqual(actual, expected, message) {
    if (actual !== expected) fail(message + " (expected=" + expected + ", actual=" + actual + ")")
  }

  function assertFresh(dateValue, message) {
    var diff = Math.abs(dateValue.getTime() - Date.now())
    if (!(diff < 2000)) fail(message + " (diffMs=" + diff + ")")
  }

  function wallClockOf(item) {
    if (!item || !item.data) return null
    for (var i = 0; i < item.data.length; i++) {
      var child = item.data[i]
      if (child && ("step" in child) && ("date" in child) && typeof child.arm === "function") return child
    }
    return null
  }

  function calendarOf(item) {
    for (var i = 0; i < item.children.length; i++) {
      var child = item.children[i]
      if (child && child.item && ("viewMonth" in child.item)) return child.item
    }
    return null
  }

  function finish() {
    if (finished) return
    finished = true
    resultFile.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
    exitTimer.start()
  }

  FileView {
    id: resultFile
    path: root.resultPath
    atomicWrites: true
    blockWrites: true
    printErrors: false
  }

  Timer {
    id: exitTimer
    interval: 50
    onTriggered: Qt.quit()
  }

  Item { id: host }

  QtObject {
    id: mockShell
    property bool sessionLocked: false
    property var bar: fakeBar
    property var barConfig: ({ position: "top" })
    property var lockConfig: ({ layout: "clock" })
    property var shellConfig: ({ version: 1, desktop: { widgets: [] }, lock: { layout: "clock" } })
    property var services: ({})
    function firstPartyServiceFor(id) { return null }
    function serviceFor(id) { return null }
    function updateEntryInline(moduleName, settings) { return true }
  }

  QtObject {
    id: fakeBar
    property bool vertical: false
    property string position: "top"
    property bool barHidden: false
    property bool sessionLocked: false
    property int barSize: 26
    property var activePopout: null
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

  // Bar stub without its own sessionLocked property to exercise bar.shell fallback.
  QtObject {
    id: shellOnlyBar
    property bool vertical: false
    property string position: "top"
    property bool barHidden: false
    property int barSize: 26
    property var activePopout: null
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

  PluginBarApi {
    id: scopedBarApi
    pluginId: "clone.clock"
    moduleName: "clone.clock"
    shell: mockShell
    foreground: "white"
    barForeground: "white"
    background: "black"
    urgent: "red"
    fontFamily: "monospace"
    barSize: 26
  }

  function testDirectWallClock() {
    var inactiveClock = Qt.createQmlObject("import qs.Commons; WallClock { active: false; step: 1000 }", host, "inactiveClock")
    assertEqual(inactiveClock.running, false, "WallClock constructed with active:false stays stopped")

    inactiveClock.step = 60000
    assertEqual(inactiveClock.running, false, "changing step while inactive keeps WallClock stopped")

    var stale = new Date(Date.now() - 10 * 60 * 1000)
    inactiveClock.date = stale
    ClockSync.resync()
    assertFresh(inactiveClock.date, "ClockSync.resync updates date even when WallClock is inactive")
    assertEqual(inactiveClock.running, false, "ClockSync.resync does not start an inactive WallClock")

    inactiveClock.date = stale
    inactiveClock.active = true
    assertFresh(inactiveClock.date, "activating WallClock immediately refreshes stale date")
    assertEqual(inactiveClock.running, true, "activating WallClock starts the timer")
    assertTrue(inactiveClock.interval >= 1 && inactiveClock.interval <= 60000, "active WallClock arms within one step")

    // Rapid toggle spam must leave timer cleanly stopped.
    for (var i = 0; i < 6; i++) {
      inactiveClock.active = false
      inactiveClock.active = true
    }
    inactiveClock.active = false
    assertEqual(inactiveClock.running, false, "rapid active toggle spam ends stopped")

    // Non-positive step must fall back to 60000 rather than spinning or NaN.
    inactiveClock.step = 0
    inactiveClock.active = true
    assertTrue(inactiveClock.running && inactiveClock.interval >= 1 && inactiveClock.interval <= 60000, "step=0 falls back to 60000 ms stride")
    inactiveClock.step = -500
    assertTrue(inactiveClock.running && inactiveClock.interval >= 1 && inactiveClock.interval <= 60000, "negative step falls back to 60000 ms stride")
    inactiveClock.destroy()
  }

  function testClockBarAndCalendar() {
    var comp = Qt.createComponent("file://" + rootPath + "/shell/plugins/panels/clock/BarWidget.qml", Component.PreferSynchronous)
    assertEqual(comp.status, Component.Ready, "clock BarWidget.qml compiles")
    if (comp.status !== Component.Ready) return

    var widget = comp.createObject(host, {
      bar: fakeBar,
      moduleName: "omarchy.clock",
      settings: { format: "HH:mm:ss" }
    })
    assertTrue(widget !== null, "clock BarWidget instantiates")
    if (!widget) return

    var labelClock = wallClockOf(widget)
    var calendar = calendarOf(widget)
    var calendarClock = wallClockOf(calendar)
    assertTrue(labelClock !== null && calendar !== null && calendarClock !== null, "clock widget and calendar expose WallClock")
    if (!labelClock || !calendar || !calendarClock) {
      widget.destroy()
      return
    }

    assertEqual(labelClock.step, 1000, "seconds format sets 1000 ms step")
    assertEqual(labelClock.running, true, "visible bar clock runs")
    assertEqual(calendar.opened, false, "calendar starts closed")
    assertEqual(calendarClock.running, false, "closed calendar WallClock stays stopped")

    // Fullscreen covers the bar: even a seconds clock must pause.
    var stale = new Date(Date.now() - 8 * 60 * 1000)
    widget.underFullscreen = true
    assertEqual(labelClock.running, false, "bar clock pauses under fullscreen")
    labelClock.date = stale
    widget.displayDate = stale
    widget.underFullscreen = false
    assertEqual(labelClock.running, true, "bar clock resumes after fullscreen")
    assertFresh(widget.displayDate, "bar clock displayDate catches up on fullscreen exit")

    // Hidden bar pauses and catches up on reveal.
    fakeBar.barHidden = true
    assertEqual(labelClock.running, false, "bar clock pauses while bar is hidden")
    labelClock.date = stale
    widget.displayDate = stale
    fakeBar.barHidden = false
    assertEqual(labelClock.running, true, "bar clock resumes when bar is shown")
    assertFresh(widget.displayDate, "bar clock displayDate catches up on bar reveal")

    // Session lock via bar.sessionLocked pauses and catches up on unlock.
    fakeBar.sessionLocked = true
    assertEqual(labelClock.running, false, "bar clock pauses while sessionLocked via bar")
    labelClock.date = stale
    widget.displayDate = stale
    fakeBar.sessionLocked = false
    assertEqual(labelClock.running, true, "bar clock resumes on unlock via bar")
    assertFresh(widget.displayDate, "bar clock displayDate catches up on unlock")

    // Bar without sessionLocked falls back to bar.shell.sessionLocked.
    widget.bar = shellOnlyBar
    mockShell.sessionLocked = true
    assertEqual(labelClock.running, false, "bar clock pauses via bar.shell.sessionLocked fallback")
    mockShell.sessionLocked = false
    assertEqual(labelClock.running, true, "bar clock resumes via bar.shell.sessionLocked fallback")

    // Scoped PluginBarApi (cloned widget) pauses on barHidden and sessionLocked.
    widget.bar = scopedBarApi
    scopedBarApi.barHidden = true
    assertEqual(labelClock.running, false, "cloned bar clock pauses on PluginBarApi.barHidden")
    scopedBarApi.barHidden = false
    assertEqual(labelClock.running, true, "cloned bar clock resumes on PluginBarApi.barHidden=false")
    scopedBarApi.sessionLocked = true
    assertEqual(labelClock.running, false, "cloned bar clock pauses on PluginBarApi.sessionLocked")
    scopedBarApi.sessionLocked = false
    assertEqual(labelClock.running, true, "cloned bar clock resumes on PluginBarApi.sessionLocked=false")
    widget.bar = fakeBar

    // Invisible widget pauses and catches up when shown.
    widget.visible = false
    assertEqual(labelClock.running, false, "bar clock pauses when widget is invisible")
    labelClock.date = stale
    widget.displayDate = stale
    widget.visible = true
    assertEqual(labelClock.running, true, "bar clock resumes when widget becomes visible")
    assertFresh(widget.displayDate, "bar clock displayDate catches up when shown")

    // Closed calendar IPC resync updates date without starting its timer, and keeps browsed month.
    var browsed = (calendar.viewMonth + 3) % 12
    calendar.viewMonth = browsed
    calendarClock.date = stale
    var ipc = IpcRegistry.call("omarchy.clock", "resync", [])
    assertEqual(ipc.ran, true, "omarchy.clock IPC resync executes")
    assertFresh(calendarClock.date, "closed calendar WallClock date catches up on IPC resync")
    assertEqual(calendarClock.running, false, "closed calendar WallClock remains stopped after IPC resync")
    assertEqual(calendar.viewMonth, browsed, "closed calendar IPC resync keeps browsed month")

    // Opening calendar starts its WallClock; locking pauses it; unlocking catches up.
    widget.open()
    assertEqual(calendar.opened, true, "calendar opens")
    assertEqual(calendarClock.running, true, "open calendar WallClock runs")
    fakeBar.sessionLocked = true
    assertEqual(calendarClock.running, false, "open calendar WallClock pauses when locked")

    // Simulate midnight/month change while locked on a browsed month: preserve browsed month.
    var pastMonthDate = new Date(2025, 0, 15, 12, 0, 0)
    calendar.today = pastMonthDate
    calendarClock.date = pastMonthDate
    calendar.viewYear = 2025
    calendar.viewMonth = 5
    fakeBar.sessionLocked = false
    assertEqual(calendarClock.running, true, "open calendar WallClock resumes on unlock")
    assertFresh(calendar.today, "open calendar today catches up on unlock")
    assertEqual(calendar.viewMonth, 5, "open calendar preserves browsed month across unlock catch-up")

    // Simulate midnight/month change while viewing current month: follow today on unlock.
    fakeBar.sessionLocked = true
    calendar.today = pastMonthDate
    calendarClock.date = pastMonthDate
    calendar.viewYear = 2025
    calendar.viewMonth = 0
    fakeBar.sessionLocked = false
    assertFresh(calendar.today, "open calendar today catches up when viewing current month")
    assertEqual(calendar.viewYear, calendar.today.getFullYear(), "open calendar follows today year when viewing current month")
    assertEqual(calendar.viewMonth, calendar.today.getMonth(), "open calendar follows today month when viewing current month")

    widget.close()
    assertEqual(calendar.opened, false, "calendar closes")
    assertEqual(calendarClock.running, false, "closing calendar stops its WallClock")

    widget.destroy()
  }

  function testDesktopWidgets() {
    var comp = Qt.createComponent("file://" + rootPath + "/shell/plugins/desktop-widgets/DesktopWidgets.qml", Component.PreferSynchronous)
    assertEqual(comp.status, Component.Ready, "DesktopWidgets.qml compiles")
    if (comp.status !== Component.Ready) return

    mockShell.sessionLocked = false
    mockShell.shellConfig = { version: 1, desktop: { widgets: [] }, lock: { layout: "clock" } }
    var desktop = comp.createObject(host, { shell: mockShell })
    assertTrue(desktop !== null, "DesktopWidgets instantiates")
    if (!desktop) return

    var clock = wallClockOf(desktop)
    assertTrue(clock !== null, "DesktopWidgets exposes WallClock")
    if (!clock) {
      desktop.destroy()
      return
    }

    assertEqual(clock.running, false, "DesktopWidgets WallClock stays stopped with no widgets")

    mockShell.shellConfig = { version: 1, desktop: { widgets: [{ id: "playing" }] }, lock: { layout: "clock" } }
    assertEqual(clock.running, false, "DesktopWidgets WallClock stays stopped with only non-time widgets")

    var stale = new Date(Date.now() - 9 * 60 * 1000)
    clock.date = stale
    mockShell.shellConfig = { version: 1, desktop: { widgets: [{ id: "clock" }] }, lock: { layout: "clock" } }
    assertEqual(clock.running, true, "DesktopWidgets WallClock starts when clock widget is configured")
    assertFresh(clock.date, "DesktopWidgets WallClock catches up stale date when activated")

    mockShell.sessionLocked = true
    assertEqual(clock.running, false, "DesktopWidgets WallClock pauses while session is locked")
    clock.date = stale
    mockShell.sessionLocked = false
    assertEqual(clock.running, true, "DesktopWidgets WallClock resumes on unlock")
    assertFresh(clock.date, "DesktopWidgets WallClock catches up on unlock")

    mockShell.shellConfig = { version: 1, desktop: { widgets: [{ id: "date" }] }, lock: { layout: "clock" } }
    assertEqual(clock.running, true, "DesktopWidgets WallClock stays active for date widget")

    mockShell.shellConfig = { version: 1, desktop: { widgets: [] }, lock: { layout: "clock" } }
    assertEqual(clock.running, false, "DesktopWidgets WallClock stops when time widgets are removed")

    desktop.destroy()
  }

  function testLockServiceClock() {
    var comp = Qt.createComponent("file://" + rootPath + "/shell/plugins/lock/Service.qml", Component.PreferSynchronous)
    assertEqual(comp.status, Component.Ready, "lock Service.qml compiles")
    if (comp.status !== Component.Ready) return

    mockShell.shellConfig = { version: 1, desktop: { widgets: [] }, lock: { layout: "clock" } }
    // Instantiate dynamically with null parent to match shell.qml's lock service loader.
    var service = comp.createObject(null)
    assertTrue(service !== null, "lock Service instantiates dynamically")
    if (!service) return
    service.omarchyPath = rootPath
    service.shell = mockShell

    var lockClock = wallClockOf(service)
    assertTrue(lockClock !== null, "lock Service exposes WallClock")
    if (!lockClock) {
      service.destroy()
      return
    }

    assertEqual(lockClock.running, false, "lock WallClock stays stopped while unlocked")

    // Non-clock layout keeps the lock WallClock stopped even while locked.
    mockShell.shellConfig = { version: 1, desktop: { widgets: [] }, lock: { layout: "minimal" } }
    service.lockRequested = true
    assertEqual(lockClock.running, false, "lock WallClock stays stopped for non-clock layout")

    // Splash and field layouts (even with leftover widgets) keep the lock WallClock stopped.
    mockShell.shellConfig = { version: 1, desktop: { widgets: [] }, lock: { layout: "splash" } }
    assertEqual(lockClock.running, false, "lock WallClock stays stopped for splash layout")
    mockShell.shellConfig = {
      version: 1,
      desktop: { widgets: [] },
      lock: { layout: "field", widgets: [{ id: "clock" }] }
    }
    assertEqual(lockClock.running, false, "lock WallClock stays stopped for field layout even with widgets")

    // Themed lock screens without clock/date widgets (only field position or picture) keep the timer stopped.
    mockShell.shellConfig = {
      version: 1,
      desktop: { widgets: [] },
      lock: { layout: "theme", position: "bottom-left", offset: [40, 40] }
    }
    assertEqual(lockClock.running, false, "lock WallClock stays stopped for position-only theme layout")
    mockShell.shellConfig = {
      version: 1,
      desktop: { widgets: [] },
      lock: { layout: "theme", widgets: [{ id: "picture" }] }
    }
    assertEqual(lockClock.running, false, "lock WallClock stays stopped for picture-only theme layout")
    mockShell.shellConfig = {
      version: 1,
      desktop: { widgets: [] },
      lock: { layout: "theme", widgets: [] }
    }
    assertEqual(lockClock.running, false, "lock WallClock stays stopped for empty-widgets theme layout")

    // Adding a clock or date widget in theme layout activates and catches up immediately.
    var stale = new Date(Date.now() - 7 * 60 * 1000)
    lockClock.date = stale
    mockShell.shellConfig = {
      version: 1,
      desktop: { widgets: [] },
      lock: { layout: "theme", widgets: [{ id: "picture" }, { id: "clock" }] }
    }
    assertEqual(lockClock.running, true, "lock WallClock runs for theme layout with clock widget")
    assertFresh(service.now, "lock Service.now catches up when theme clock widget activates")

    mockShell.shellConfig = {
      version: 1,
      desktop: { widgets: [] },
      lock: { layout: "theme", widgets: [{ id: "date" }] }
    }
    assertEqual(lockClock.running, true, "lock WallClock runs for theme layout with date widget")

    // Removing clock/date widgets from theme layout stops the timer again.
    mockShell.shellConfig = {
      version: 1,
      desktop: { widgets: [] },
      lock: { layout: "theme", widgets: [{ id: "picture" }] }
    }
    assertEqual(lockClock.running, false, "lock WallClock stops when theme clock/date widgets are removed")

    // Corner and clock layouts activate and catch up immediately from a stopped state.
    lockClock.date = stale
    mockShell.shellConfig = { version: 1, desktop: { widgets: [] }, lock: { layout: "corner" } }
    assertEqual(lockClock.running, true, "lock WallClock runs for corner layout")
    assertFresh(service.now, "lock Service.now catches up for corner layout")

    mockShell.shellConfig = { version: 1, desktop: { widgets: [] }, lock: { layout: "minimal" } }
    assertEqual(lockClock.running, false, "lock WallClock stops again for minimal layout")
    lockClock.date = stale
    mockShell.shellConfig = { version: 1, desktop: { widgets: [] }, lock: { layout: "clock" } }
    assertEqual(lockClock.running, true, "lock WallClock runs while locked with clock layout and lit displays")
    assertFresh(service.now, "lock Service.now catches up when clock layout activates")

    // Multi-user greeter handoff hides LockView and pauses the lock clock.
    service.loginScreenHandingOff = true
    assertEqual(lockClock.running, false, "lock WallClock pauses during login screen handoff")
    lockClock.date = stale
    service.loginScreenHandingOff = false
    assertEqual(lockClock.running, true, "lock WallClock resumes when handoff ends")
    assertFresh(service.now, "lock Service.now catches up when handoff ends")

    // Blanking displays (fingerprintPaused) pauses the lock clock.
    service.pauseFingerprint()
    assertEqual(lockClock.running, false, "lock WallClock pauses while displays are blanked")

    // Previewing the lock screen while blanked wakes the clock, then returns to paused.
    lockClock.date = stale
    service.previewVisible = true
    assertEqual(lockClock.running, true, "lock WallClock runs while previewVisible is true")
    assertFresh(service.now, "lock Service.now catches up when preview opens")
    service.previewVisible = false
    assertEqual(lockClock.running, false, "lock WallClock pauses again after preview closes while blanked")

    // Display wake resumes and catches up immediately.
    lockClock.date = stale
    service.resumeFingerprint()
    assertEqual(lockClock.running, true, "lock WallClock resumes on wake")
    assertFresh(service.now, "lock Service.now catches up on wake")

    // Cloned lock service uses shell.lockConfig (no shellConfig).
    service.shell = clonedLockShell
    clonedLockShell.lockConfig = { layout: "theme", widgets: [{ id: "picture" }] }
    assertEqual(lockClock.running, false, "cloned lock service stays stopped for picture-only theme")
    lockClock.date = stale
    clonedLockShell.lockConfig = { layout: "theme", widgets: [{ id: "clock" }] }
    assertEqual(lockClock.running, true, "cloned lock service runs for themed clock widget")
    assertFresh(service.now, "cloned lock service catches up when themed clock widget activates")
    service.shell = mockShell

    service.lockRequested = false
    assertEqual(lockClock.running, false, "lock WallClock stops on unlock")
    service.destroy()
  }

  QtObject {
    id: clonedLockShell
    property var lockConfig: ({ layout: "theme", widgets: [] })
    property var barConfig: ({ position: "top" })
    property var services: ({})
    function serviceFor(id) { return null }
  }

  QtObject {
    id: barRegistry
    property int revision: 0
    property var widgets: ({})
    function metadataFor(id) {
      if (id === "omarchy.tray" || id === "omarchy.clock") return { firstParty: true }
      if (id === "clone.clock") return { firstParty: false }
      return null
    }
  }

  QtObject {
    id: barHost
    property bool sessionLocked: false
    property var config: ({
      bar: {
        position: "top",
        background: "opaque",
        layout: {
          left: [],
          center: [{ id: "clone.clock", format: "HH:mm:ss" }],
          right: [{ id: "omarchy.tray" }],
          tray: [{ id: "omarchy.clock", format: "HH:mm:ss" }]
        }
      }
    })
    function mutateShellConfig(mutator) {
      var copy = JSON.parse(JSON.stringify(config))
      mutator(copy)
      config = copy
    }
    function updateEntryInline(moduleName, settings) { return true }
  }

  QtObject {
    id: fakeFullscreenWindow
    property bool underFullscreen: true
  }

  Timer {
    id: waitTimer
    property var checkFn: null
    property var doneFn: null
    property double deadline: 0
    interval: 20
    repeat: true

    function waitFor(predicate, timeoutMs, callback) {
      checkFn = predicate
      doneFn = callback
      deadline = Date.now() + timeoutMs
      if (predicate()) {
        var cb = doneFn
        checkFn = null
        doneFn = null
        Qt.callLater(function() { if (cb) cb(true) })
        return
      }
      start()
    }

    onTriggered: {
      var ok = checkFn && checkFn()
      if (!ok && Date.now() < deadline) return
      stop()
      var cb = doneFn
      checkFn = null
      doneFn = null
      if (cb) cb(!!ok)
    }
  }

  function findBarSlot(bar, moduleName, region) {
    if (!bar || !bar.moduleSlots) return null
    for (var i = 0; i < bar.moduleSlots.length; i++) {
      var slot = bar.moduleSlots[i]
      if (!slot || slot.moduleName !== moduleName) continue
      if (region && slot.region !== region) continue
      return slot
    }
    return null
  }

  function testBarTrayAndClonedFullscreen(done) {
    var trayComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/bar/widgets/Tray.qml", Component.PreferSynchronous)
    var clockComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/panels/clock/BarWidget.qml", Component.PreferSynchronous)
    var barComp = Qt.createComponent("file://" + rootPath + "/shell/plugins/bar/Bar.qml", Component.PreferSynchronous)
    assertEqual(trayComp.status, Component.Ready, "Tray.qml compiles for bar integration test")
    assertEqual(clockComp.status, Component.Ready, "clock BarWidget.qml compiles for bar integration test")
    assertEqual(barComp.status, Component.Ready, "Bar.qml compiles for bar integration test")
    if (trayComp.status !== Component.Ready || clockComp.status !== Component.Ready || barComp.status !== Component.Ready) {
      done()
      return
    }

    barRegistry.widgets = {
      "omarchy.tray": { component: trayComp },
      "omarchy.clock": { component: clockComp },
      "clone.clock": { component: clockComp }
    }

    var prevReduceMotionOverride = Style.reduceMotionOverride
    Style.reduceMotionOverride = false

    var bar = barComp.createObject(host, {
      barWidgetRegistry: barRegistry,
      shell: barHost,
      barConfig: barHost.config.bar
    })
    assertTrue(bar !== null, "Bar.qml instantiates for tray and clone test")
    if (!bar) {
      Style.reduceMotionOverride = prevReduceMotionOverride
      done()
      return
    }
    bar.barConfig = Qt.binding(function() { return barHost.config.bar })

    function cleanup() {
      Style.reduceMotionOverride = prevReduceMotionOverride
      bar.destroy()
      done()
    }

    waitTimer.waitFor(function() {
      var traySlot = findBarSlot(bar, "omarchy.tray", "right")
      var trayClockSlot = findBarSlot(bar, "omarchy.clock", "tray")
      var cloneSlot = findBarSlot(bar, "clone.clock", "center")
      return !!traySlot && !!traySlot.activeItem && !!traySlot.activeItem.sectionHost
        && !!trayClockSlot && !!trayClockSlot.activeItem && !!trayClockSlot.activeItem.bar
        && !!cloneSlot && !!cloneSlot.activeItem && !!cloneSlot.activeItem.bar
    }, 3000, function(ready) {
      assertTrue(ready, "Bar mounts tray, tray clock, and cloned center clock")
      if (!ready) { cleanup(); return }

      var traySlot = findBarSlot(bar, "omarchy.tray", "right")
      var trayClockSlot = findBarSlot(bar, "omarchy.clock", "tray")
      var cloneSlot = findBarSlot(bar, "clone.clock", "center")
      var tray = traySlot.activeItem
      var trayClock = trayClockSlot.activeItem
      var cloneClock = cloneSlot.activeItem
      var trayWallClock = wallClockOf(trayClock)
      var cloneWallClock = wallClockOf(cloneClock)
      assertTrue(trayWallClock !== null && cloneWallClock !== null, "bar-hosted clocks expose WallClock")
      if (!trayWallClock || !cloneWallClock) { cleanup(); return }

      // 1) Collapsed tray drawer keeps its slots mounted (visible: true), yet pauses its 1 Hz clock.
      assertEqual(tray.drawerOpen, false, "tray starts collapsed")
      assertEqual(tray.revealProgress, 0, "tray starts at revealProgress=0")
      assertEqual(trayClock.visible, true, "tray clock remains mounted with visible:true while collapsed")
      assertEqual(trayClock.inTraySection, true, "tray clock knows it is inTraySection")
      assertEqual(trayClock.traySectionHidden, true, "Bar marks collapsed tray clock traySectionHidden=true")
      assertEqual(trayWallClock.step, 1000, "tray clock uses 1 Hz seconds step")
      assertEqual(trayWallClock.running, false, "collapsed tray clock does not tick at 1 Hz")

      // 2) Cloned clock gets scoped PluginBarApi and still receives underFullscreen through Bar.qml.
      assertEqual(cloneSlot.host.firstParty, false, "clone.clock is non-first-party in Bar WidgetHost")
      assertTrue(cloneClock.bar !== bar, "clone.clock receives scoped PluginBarApi instead of host Bar")
      assertEqual(cloneClock.acceptsUnderFullscreen, true, "clock BarWidget opts into acceptsUnderFullscreen")
      assertEqual(cloneWallClock.running, true, "visible cloned center clock runs")

      var stale = new Date(Date.now() - 8 * 60 * 1000)
      var origCloneWindow = cloneSlot.window
      fakeFullscreenWindow.underFullscreen = true
      cloneSlot.window = fakeFullscreenWindow
      assertEqual(cloneClock.underFullscreen, true, "Bar.qml injects underFullscreen=true into cloned clock")
      assertEqual(cloneWallClock.running, false, "cloned clock pauses under fullscreen via Bar.qml")

      cloneWallClock.date = stale
      cloneClock.displayDate = stale
      fakeFullscreenWindow.underFullscreen = false
      assertEqual(cloneClock.underFullscreen, false, "Bar.qml clears underFullscreen on cloned clock")
      assertEqual(cloneWallClock.running, true, "cloned clock resumes when fullscreen clears via Bar.qml")
      assertFresh(cloneClock.displayDate, "cloned clock displayDate catches up on fullscreen exit")
      cloneSlot.window = origCloneWindow

      // 3) Expanding the tray drawer wakes the tray clock and refreshes stale time immediately.
      trayWallClock.date = stale
      trayClock.displayDate = stale
      tray.expanded = true
      assertEqual(trayClock.traySectionHidden, false, "expanding tray clears traySectionHidden immediately")
      assertEqual(trayWallClock.running, true, "expanding tray resumes tray clock immediately")
      assertFresh(trayClock.displayDate, "expanding tray refreshes stale displayDate immediately")

      // Rapid hover spam mid-animation then collapse must finish cleanly paused.
      tray.expanded = false
      tray.expanded = true
      tray.expanded = false
      tray.expanded = true
      tray.expanded = false

      waitTimer.waitFor(function() {
        return tray.revealProgress === 0 && !tray.drawerOpen && trayClock.traySectionHidden && !trayWallClock.running
      }, 1500, function(collapsedOk) {
        assertTrue(collapsedOk, "collapsing tray after animation pauses tray clock again")

        // 4) reduceMotion toggles tray drawer instantaneously without leaving the clock running.
        Style.reduceMotionOverride = true
        trayWallClock.date = stale
        trayClock.displayDate = stale
        tray.expanded = true
        assertEqual(tray.revealProgress, 1, "reduceMotion snaps tray open")
        assertEqual(trayWallClock.running, true, "reduceMotion tray open wakes clock")
        assertFresh(trayClock.displayDate, "reduceMotion tray open catches up displayDate")
        tray.expanded = false
        assertEqual(tray.revealProgress, 0, "reduceMotion snaps tray closed")
        assertEqual(trayClock.traySectionHidden, true, "reduceMotion tray close sets traySectionHidden=true")
        assertEqual(trayWallClock.running, false, "reduceMotion tray close pauses clock immediately")

        // 5) Opening calendar popup from a tray-hosted clock holds tray open and wakes the clock.
        trayWallClock.date = stale
        trayClock.displayDate = stale
        trayClock.open()
        assertEqual(bar.traySectionPopoutOpen, true, "opening tray clock popup sets traySectionPopoutOpen")
        assertEqual(tray.drawerOpen, true, "traySectionPopoutOpen holds tray drawer open")
        assertEqual(trayWallClock.running, true, "tray clock runs while its popup holds the tray open")
        assertFresh(trayClock.displayDate, "tray clock catches up when opened via popup")
        trayClock.close()
        assertEqual(bar.traySectionPopoutOpen, false, "closing tray clock popup releases traySectionPopoutOpen")
        assertEqual(tray.drawerOpen, false, "tray drawer closes after tray clock popup closes")
        assertEqual(trayWallClock.running, false, "tray clock pauses again after its popup closes")

        // 6) Moving clock out of tray into right section resumes it; putting clone into tray pauses it.
        barHost.mutateShellConfig(function(cfg) {
          cfg.bar.layout.center = []
          cfg.bar.layout.right = [{ id: "omarchy.tray" }, { id: "omarchy.clock", format: "HH:mm:ss" }]
          cfg.bar.layout.tray = [{ id: "clone.clock", format: "HH:mm:ss" }]
        })

        waitTimer.waitFor(function() {
          var movedClockSlot = findBarSlot(bar, "omarchy.clock", "right")
          var trayCloneSlot = findBarSlot(bar, "clone.clock", "tray")
          return !!movedClockSlot && !!movedClockSlot.activeItem
            && !!trayCloneSlot && !!trayCloneSlot.activeItem
        }, 2000, function(movedOk) {
          assertTrue(movedOk, "Bar moves omarchy.clock to right and clone.clock into tray")
          if (!movedOk) { cleanup(); return }

          var movedClock = findBarSlot(bar, "omarchy.clock", "right").activeItem
          var movedWallClock = wallClockOf(movedClock)
          var trayClone = findBarSlot(bar, "clone.clock", "tray").activeItem
          var trayCloneWallClock = wallClockOf(trayClone)

          assertEqual(movedClock.inTraySection, false, "clock moved out of tray clears inTraySection")
          assertEqual(movedClock.traySectionHidden, false, "clock moved out of tray clears traySectionHidden")
          assertEqual(movedWallClock.running, true, "clock moved out of tray resumes ticking")

          assertEqual(trayClone.inTraySection, true, "cloned clock moved into tray sets inTraySection")
          assertEqual(trayClone.traySectionHidden, true, "cloned clock in collapsed tray gets traySectionHidden=true")
          assertEqual(trayCloneWallClock.running, false, "cloned clock in collapsed tray stays paused")

          // 7) Notch crowding hides CenterSections with enabled:false / opacity:0 without flipping visible.
          barHost.mutateShellConfig(function(cfg) {
            cfg.bar.layout.centerBegin = [{ id: "clone.clock", format: "HH:mm:ss" }]
            cfg.bar.layout.center = [{ id: "omarchy.clock", format: "HH:mm:ss" }]
            cfg.bar.layout.right = [{ id: "omarchy.tray" }]
            cfg.bar.layout.tray = []
          })
          waitTimer.waitFor(function() {
            var cSlot = findBarSlot(bar, "omarchy.clock", "center")
            var bSlot = findBarSlot(bar, "clone.clock", "centerBegin")
            return !bar.vertical && !!cSlot && !!cSlot.activeItem && !!cSlot.activeItem.bar
              && !!bSlot && !!bSlot.activeItem && !!bSlot.activeItem.bar
          }, 2000, function(notchReady) {
            assertTrue(notchReady, "horizontal bar mounts center and centerBegin clocks for notch crowding test")
            if (!notchReady) { cleanup(); return }

            var cSlot = findBarSlot(bar, "omarchy.clock", "center")
            var bSlot = findBarSlot(bar, "clone.clock", "centerBegin")
            var cClock = cSlot.activeItem
            var bClock = bSlot.activeItem
            var cWallClock = wallClockOf(cClock)
            var bWallClock = wallClockOf(bClock)

            var sections = cSlot.parent
            while (sections && !("notchSpan" in sections && "fit" in sections))
              sections = sections.parent
            assertTrue(!!sections, "located CenterSections ancestor for notch crowding test")
            if (!sections) { cleanup(); return }

            assertEqual(cClock.enabled, true, "center clock starts enabled without notch crowding")
            assertEqual(bClock.enabled, true, "centerBegin clock starts enabled without notch crowding")
            assertEqual(cWallClock.running, true, "center clock runs without notch crowding")
            assertEqual(bWallClock.running, true, "centerBegin clock runs without notch crowding")

            // Make the notch span fill the bar so CenterSections hides both sections via enabled:false + opacity:0.
            sections.notchSpan = Math.max(sections.width, 1000)
            assertTrue(!!sections.fit && sections.fit.box === false && sections.fit.begin === false,
              "CenterSections marks center and centerBegin crowded around wide notch")
            assertEqual(cClock.visible, true, "notch-crowded center clock stays visible=true")
            assertEqual(bClock.visible, true, "notch-crowded centerBegin clock stays visible=true")
            assertEqual(cClock.enabled, false, "notch-crowded center clock inherits enabled=false")
            assertEqual(bClock.enabled, false, "notch-crowded centerBegin clock inherits enabled=false")
            assertEqual(cWallClock.running, false, "notch-crowded center clock pauses WallClock")
            assertEqual(bWallClock.running, false, "notch-crowded centerBegin clock pauses WallClock")

            // Clearing the notch restores enabled=true and immediately catches up stale displayDate.
            cWallClock.date = stale
            cClock.displayDate = stale
            bWallClock.date = stale
            bClock.displayDate = stale
            sections.notchSpan = 0
            assertEqual(cClock.enabled, true, "uncrowded center clock restores enabled=true")
            assertEqual(bClock.enabled, true, "uncrowded centerBegin clock restores enabled=true")
            assertEqual(cWallClock.running, true, "uncrowded center clock resumes WallClock")
            assertEqual(bWallClock.running, true, "uncrowded centerBegin clock resumes WallClock")
            assertFresh(cClock.displayDate, "uncrowded center clock catches up stale displayDate")
            assertFresh(bClock.displayDate, "uncrowded centerBegin clock catches up stale displayDate")

            // 8) Vertical bar orientation preserves collapsed-tray pausing and wake on expand.
            barHost.mutateShellConfig(function(cfg) {
              cfg.bar.position = "left"
              cfg.bar.layout.centerBegin = []
              cfg.bar.layout.center = []
              cfg.bar.layout.right = [{ id: "omarchy.tray" }, { id: "omarchy.clock", format: "HH:mm:ss" }]
              cfg.bar.layout.tray = [{ id: "clone.clock", format: "HH:mm:ss" }]
            })
            waitTimer.waitFor(function() {
              var vTraySlot = findBarSlot(bar, "omarchy.tray", "right")
              var vCloneSlot = findBarSlot(bar, "clone.clock", "tray")
              return bar.vertical && !!vTraySlot && !!vTraySlot.activeItem && !!vTraySlot.activeItem.sectionHost
                && !!vCloneSlot && !!vCloneSlot.activeItem && !!vCloneSlot.activeItem.bar
            }, 2000, function(verticalOk) {
              assertTrue(verticalOk, "vertical bar remounts tray and tray-hosted cloned clock")
              if (!verticalOk) { cleanup(); return }

              var vTray = findBarSlot(bar, "omarchy.tray", "right").activeItem
              var vClone = findBarSlot(bar, "clone.clock", "tray").activeItem
              var vCloneWallClock = wallClockOf(vClone)

              assertEqual(vClone.traySectionHidden, true, "vertical collapsed tray sets traySectionHidden=true")
              assertEqual(vCloneWallClock.running, false, "vertical collapsed tray keeps clock paused")

              vCloneWallClock.date = stale
              vClone.displayDate = stale
              vTray.expanded = true
              assertEqual(vClone.traySectionHidden, false, "vertical expanded tray clears traySectionHidden")
              assertEqual(vCloneWallClock.running, true, "vertical expanded tray resumes clock")
              assertFresh(vClone.displayDate, "vertical expanded tray refreshes stale displayDate")
              vTray.expanded = false
              assertEqual(vCloneWallClock.running, false, "vertical collapsed tray pauses clock again")

              cleanup()
            })
          })
        })
      })
    })
  }

  Timer {
    interval: 1
    running: true
    repeat: false
    onTriggered: {
      try {
        root.testDirectWallClock()
        root.testClockBarAndCalendar()
        root.testDesktopWidgets()
        root.testLockServiceClock()
      } catch (error) {
        root.fail("uncaught error: " + error)
        root.finish()
        return
      }
      root.testBarTrayAndClonedFullscreen(function() { root.finish() })
    }
  }
}
