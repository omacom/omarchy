import QtQuick
import Quickshell
import Quickshell.Io

ShellRoot {
  id: root

  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []
  property var svc: null
  property var arrivalWasHeight: ({})
  property bool sawAnimatedMove: false

  function fail(message) {
    failures.push(String(message))
  }

  function assertTrue(condition, message) {
    if (!condition) fail(message)
  }

  // Let queued insertions and measurements run first. A resize can start
  // another move while the previous one is settling.
  function afterLayout(callback) {
    function resume() {
      svc.settled.disconnect(resume)
      Qt.callLater(check)
    }
    function check() {
      if (svc.t < 1) svc.settled.connect(resume)
      else callback()
    }
    Qt.callLater(check)
  }

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }

  function finish() {
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }

  function makeNote(id, app, summary, body) {
    return Qt.createQmlObject('import QtQuick; QtObject { ' +
      'property int id: ' + id + '; ' +
      'property string appName: ' + JSON.stringify(app) + '; ' +
      'property string appIcon: ""; ' +
      'property string desktopEntry: ""; ' +
      'property string image: ""; ' +
      'property string summary: ' + JSON.stringify(summary) + '; ' +
      'property string body: ' + JSON.stringify(body) + '; ' +
      'property int urgency: 1; ' +
      'property real expireTimeout: 8000; ' +
      'property var hints: ({}); ' +
      'property var actions: []; ' +
      'property bool tracked: false; ' +
      'signal closed(); ' +
      'function dismiss() { closed() } ' +
      'function expire() { closed() } ' +
      '}', root)
  }

  function makeAction(label) {
    return Qt.createQmlObject('import QtQuick; QtObject { ' +
      'property string identifier: ' + JSON.stringify(label.toLowerCase()) + '; ' +
      'property string text: ' + JSON.stringify(label) + '; ' +
      'function invoke() {} ' +
      '}', root)
  }

  QtObject {
    id: mockShell
    property var bar: null
    property var appLibrary: null
    property var bootIntro: QtObject { property bool startupPending: false }
  }

  Component.onCompleted: {
    var comp = Qt.createComponent("file://" + root.rootPath + "/shell/plugins/notifications/Service.qml")
    if (comp.status !== Component.Ready) {
      fail("Service.qml failed to load: " + comp.errorString())
      finish()
      return
    }
    svc = comp.createObject(root, { shell: mockShell })
    if (!svc) {
      fail("Service.qml failed to instantiate")
      finish()
      return
    }

    svc.wasChanged.connect(function() {
      for (var k in svc.was) {
        if (arrivalWasHeight[k] === undefined && svc.was[k] && svc.was[k].height > 0)
          arrivalWasHeight[k] = svc.was[k].height
      }
    })
    svc.tChanged.connect(function() {
      if (svc.t < 1) sawAnimatedMove = true
    })

    // 1. Wave of 4 action cards in the same deck.
    var notes = []
    for (var i = 1; i <= 4; i++) {
      var n = makeNote(100 + i, "WaveApp", "Card " + i, "")
      n.actions = [makeAction("Open"), makeAction("Edit")]
      notes.push(n)
      svc.handleNotification(n)
    }

    afterLayout(function() {
      var k4 = svc.keyForOriginal(104), k3 = svc.keyForOriginal(103), k2 = svc.keyForOriginal(102)
      var h4 = svc.heights[k4] || 0, h3 = svc.heights[k3] || 0
      assertTrue(h4 > 70, "front action card has button bar height (got " + h4 + ")")
      assertTrue(h3 > 0 && h3 < h4, "stacked behind card hides button bar (" + h3 + " < " + h4 + ")")
      assertTrue(Math.abs((arrivalWasHeight[k4] || 0) - h4) < 0.5,
        "arriving card snapshots its measured height (" + arrivalWasHeight[k4] + " vs " + h4 + ")")

      // 2. Animated close promotes k3 to front and grows it smoothly.
      svc.closeToast(k4, "dismissed", false)
      afterLayout(function() {
        var h3Now = svc.heights[k3] || 0
        assertTrue(Math.abs(h3Now - h4) < 0.5, "animated-promoted card grows to button bar height (" + h3Now + " vs " + h4 + ")")
        var p3 = svc.placements[k3]
        assertTrue(p3 && Math.abs(p3.height - h4) < 0.5, "promoted card placement uses updated height")

        // 3. Instant keyboard dismissal jumps k2 with its button bar.
        sawAnimatedMove = false
        svc.closeToast(k3, "dismissed", true)
        afterLayout(function() {
          assertTrue(!sawAnimatedMove && svc.t === 1, "instant dismissal jumps without animating (t=" + svc.t + ")")
          var h2Now = svc.heights[k2] || 0
          assertTrue(Math.abs(h2Now - h4) < 0.5, "instant-promoted card gets button bar height (" + h2Now + " vs " + h4 + ")")

          // 4. Expanded, hover, and sole changes across a body card and dynamic-width card.
          svc.clearAll("dismissed", true)
          afterLayout(function() {
            var solo = makeNote(201, "SoloApp", "Solo", "Line 1\nLine 2\nLine 3\nLine 4\nLine 5\nLine 6")
            solo.actions = [makeAction("Reply")]
            svc.handleNotification(solo)
            afterLayout(function() {
              var ks = svc.keyForOriginal(201)
              svc.hoverKey = ks
              svc.pointerEntered("app:soloapp")
              afterLayout(function() {
                var dyn = makeNote(202, "ShortApp", "Build completed now", "")
                svc.handleNotification(dyn)
                afterLayout(function() {
                  var kd = svc.keyForOriginal(202)
                  var wdRest = svc.widths[kd] || 0
                  assertTrue(wdRest > 0 && wdRest < svc.notificationWidth,
                    "single-line dynamic toast shrinks below baseWidth (" + wdRest + ")")
                  sawAnimatedMove = false
                  svc.hoverKey = kd
                  afterLayout(function() {
                    assertTrue(sawAnimatedMove, "hovering after earlier jumps animates instead of jumping")
                    var wdHover = svc.widths[kd] || 0
                    assertTrue(wdHover > wdRest,
                      "hovering dynamic toast widens for close button (" + wdHover + " > " + wdRest + ")")
                    svc.hoverKey = ""
                    svc.commit(function() { svc.expanded = false; svc.openDeck = "" })
                    afterLayout(function() {
                      svc.closeToast(kd, "dismissed", true)
                      afterLayout(function() {
                        svc.clearAll("dismissed", true)
                        afterLayout(finish)
                      })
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
}
