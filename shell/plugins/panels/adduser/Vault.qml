import QtQuick
import QtQuick.Shapes
import qs.Commons
import qs.Commons as Commons

// Precision concentric vault / tumbler instrument for adding a person to this
// computer. Drawn on a 248-unit grid and scaled cleanly to width/height:
// - 32-slot outer dial (one per LUKS2 key slot, new seat at 12 o'clock)
// - Disk Lock interlocking seal that unlatches and fractures into the 32 seats
// - Three counter-rotating tumbler rings that nudge on input, spin during
//   provisioning, and drop into their 12 o'clock gates outside-in on completion
// - Eight radial calibrated pin-tumblers in the core that physically slide on
//   password entry, with a -22.5° phase-alignment mirror reticle on confirm
// - Dual counter-tracing orbital crown when Administrator is selected
// - 16-band horizontal-shear scratchy transmission on open and sign-off
Item {
  id: vault

  property string step: "auth"      // gate | auth | name | role | pw | confirm | working | done | failed | blocked
  property bool encrypted: true
  property int peopleCount: 1
  property bool authed: false
  property string username: ""
  property bool admin: false
  property int authLength: 0
  property var pinDepths: []
  property int passwordLength: 0
  property int confirmLength: 0
  property bool matched: false
  property bool refused: false
  property real progress: 0
  property bool animated: true

  signal signedOff()

  readonly property color onScrimUrgent: "#ff6b6b"
  readonly property bool isWorking: step === "working"
  readonly property bool isDone: step === "done"
  readonly property bool isFailed: step === "failed" || step === "blocked"
  readonly property bool isSealed: step === "gate"
  readonly property bool showMirror: step === "confirm" || matched
  readonly property bool pinsLocked: passwordLength >= 6

  property color tone: (refused || isFailed) ? onScrimUrgent : Commons.Color.accent
  Behavior on tone {
    enabled: vault.animated
    ColorAnimation { duration: Style.duration(160); easing.type: Easing.InOutQuad }
  }

  // Scratchy transmission state (matching fingerprint/EnrollView.qml).
  property real noise: 0
  property string noiseMode: "" // "" | "in" | "out"
  property int noiseFrame: 0

  // Animated choreography properties.
  property real sealBreak: isSealed ? 0 : 1
  property real sealSpin: 0
  property real authSweep: 0
  property real phaseAngle: -22.5
  property real phaseTrace: 0
  property real matchRipple: 0
  property real conduitProgress: 0
  property real seatRipple: 0
  property bool seatLit: false
  property bool authSlotLit: false
  property bool spinning: false

  // Ring angles (degrees clockwise from 12 o'clock).
  property real ring0Angle: 20
  property real ring1Angle: 150
  property real ring2Angle: 265
  property real ring0Target: 20
  property real ring1Target: 150
  property real ring2Target: 265
  property real ringLitFraction: 0

  // Spark trigger for the most recently struck pin.
  property int lastHitPin: -1
  property int hitSerial: 0

  readonly property var stepIndexMap: ({
    gate: 0, auth: 1, name: 2, role: 3, pw: 4, confirm: 5
  })

  function reset(sealed) {
    noiseTimer.stop()
    unsealTimer.stop()
    authSweepTimer.stop()
    convergeTimer.stop()
    doneStep1.stop()
    doneStep2.stop()
    doneStep3.stop()
    farewellTimer.stop()
    ring0Anim.stop(); ring1Anim.stop(); ring2Anim.stop()
    sealBreakAnim.stop(); sealSpinAnim.stop()
    authSweepAnim.stop(); phaseAnim.stop(); phaseTraceAnim.stop()
    matchRippleAnim.stop(); conduitAnim.stop(); seatRippleAnim.stop()

    noise = 0
    noiseMode = ""
    spinning = false
    seatLit = false
    authSlotLit = false
    lastHitPin = -1
    sealBreak = sealed ? 0 : 1
    sealSpin = 0
    authSweep = 0
    phaseAngle = -22.5
    phaseTrace = 0
    matchRipple = 0
    conduitProgress = 0
    seatRipple = 0
    ringLitFraction = 0

    var idx = sealed ? 0 : 1
    ring0Target = 20 + idx * 45
    ring1Target = 150 - idx * 30
    ring2Target = 265 + idx * 60
    ring0Angle = ring0Target
    ring1Angle = ring1Target
    ring2Angle = ring2Target
  }

  function transmitIn() {
    if (Style.duration(1) <= 0) {
      noise = 0
      noiseMode = ""
      return
    }
    noiseMode = "in"
    noise = 1
    noiseFrame++
    noiseTimer.restart()
  }

  function signOff() {
    if (Style.duration(1) <= 0) {
      vault.signedOff()
      return
    }
    noiseMode = "out"
    noise = 0.06
    noiseFrame++
    noiseTimer.restart()
  }

  function settle() {
    noiseTimer.stop()
    farewellTimer.stop()
    noiseMode = ""
    noise = 0
  }

  function nudge() {
    if (spinning || Style.duration(1) <= 0) return
    ring0Target += 12
    ring1Target -= 8
    tweenRing(0, ring0Target, 160)
    tweenRing(1, ring1Target, 160)
  }

  function pulsePin(pinIndex) {
    lastHitPin = pinIndex
    hitSerial++
  }

  function advanceToStep(nextStep) {
    var idx = stepIndexMap[nextStep]
    if (idx !== undefined && !spinning) {
      ring0Target = 20 + idx * 45
      ring1Target = 150 - idx * 30
      ring2Target = 265 + idx * 60
      tweenRing(0, ring0Target, 300)
      tweenRing(1, ring1Target, 300)
      tweenRing(2, ring2Target, 300)
    }
    if (nextStep === "confirm" && !matched) {
      phaseAnim.stop()
      phaseAngle = -22.5
    }
  }

  function bumpRoleRing(isAdmin) {
    if (spinning) return
    ring2Target += isAdmin ? 22.5 : -22.5
    tweenRing(2, ring2Target, 260)
  }

  function playUnseal(onComplete) {
    unsealTimer._cb = onComplete
    if (Style.duration(1) <= 0) {
      sealBreak = 1
      sealSpin = 11.25
      if (onComplete) onComplete()
      return
    }
    sealSpinAnim.to = 11.25
    sealSpinAnim.restart()
    sealBreakAnim.to = 1
    sealBreakAnim.restart()
    unsealTimer.restart()
  }

  function playAuthSweep(onComplete) {
    authSweepTimer._cb = onComplete
    if (Style.duration(1) <= 0) {
      authSlotLit = true
      authSweep = 0
      if (onComplete) onComplete()
      return
    }
    authSweep = 0
    authSweepAnim.restart()
    authSweepTimer.restart()
  }

  function playConverge(onComplete) {
    convergeTimer._cb = onComplete
    if (Style.duration(1) <= 0) {
      phaseAngle = 0
      phaseTrace = 0
      matchRipple = 0
      if (onComplete) onComplete()
      return
    }
    phaseAnim.to = 0
    phaseAnim.restart()
    phaseTrace = 0
    phaseTraceAnim.restart()
    matchRipple = 0
    matchRippleAnim.restart()
    convergeTimer.restart()
  }

  function playMismatchReset() {
    if (Style.duration(1) <= 0) {
      phaseAngle = -22.5
      return
    }
    phaseAnim.to = -22.5
    phaseAnim.restart()
  }

  function startWorking() {
    ring0Anim.stop(); ring1Anim.stop(); ring2Anim.stop()
    ringLitFraction = 0.2
    spinning = !Style.reduceMotion
  }

  function stopWorking() {
    spinning = false
  }

  function playDone(onReadyForSignOff) {
    spinning = false
    farewellTimer._cb = onReadyForSignOff
    if (Style.duration(1) <= 0) {
      ring0Angle = Math.round(ring0Angle / 360) * 360
      ring1Angle = Math.round(ring1Angle / 360) * 360
      ring2Angle = Math.round(ring2Angle / 360) * 360
      ringLitFraction = 1
      conduitProgress = 1
      seatLit = true
      farewellTimer.restart()
      return
    }
    // Drop the three tumblers into their 12 o'clock gates, outside in.
    tweenRing(2, Math.round(ring2Angle / 360) * 360, 520)
    doneStep1.restart()
    doneStep2.restart()
    doneStep3.restart()
  }

  function tweenRing(index, toAngle, ms) {
    var anim = index === 0 ? ring0Anim : index === 1 ? ring1Anim : ring2Anim
    anim.stop()
    anim.duration = Style.duration(ms)
    anim.to = toAngle
    anim.restart()
  }

  NumberAnimation { id: ring0Anim; target: vault; property: "ring0Angle"; duration: Style.duration(300); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
  NumberAnimation { id: ring1Anim; target: vault; property: "ring1Angle"; duration: Style.duration(300); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
  NumberAnimation { id: ring2Anim; target: vault; property: "ring2Angle"; duration: Style.duration(300); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }

  Behavior on ringLitFraction {
    enabled: vault.animated
    NumberAnimation { duration: Style.duration(260); easing.type: Easing.OutCubic }
  }

  NumberAnimation { id: sealSpinAnim; target: vault; property: "sealSpin"; duration: Style.duration(320); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
  SequentialAnimation {
    id: sealBreakAnim
    property real to: 1
    PauseAnimation { duration: Style.duration(240) }
    NumberAnimation { target: vault; property: "sealBreak"; to: sealBreakAnim.to; duration: Style.duration(320); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
  }
  Timer {
    id: unsealTimer
    property var _cb: null
    interval: 620
    onTriggered: { if (_cb) { var f = _cb; _cb = null; f() } }
  }

  NumberAnimation { id: authSweepAnim; target: vault; property: "authSweep"; from: 0; to: 1; duration: Style.duration(420); easing.type: Easing.OutCubic }
  Timer {
    id: authSweepTimer
    property var _cb: null
    interval: 460
    onTriggered: {
      vault.authSlotLit = true
      vault.authSweep = 0
      if (_cb) { var f = _cb; _cb = null; f() }
    }
  }

  NumberAnimation { id: phaseAnim; target: vault; property: "phaseAngle"; duration: Style.duration(280); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
  SequentialAnimation {
    id: phaseTraceAnim
    PauseAnimation { duration: Style.duration(200) }
    NumberAnimation { target: vault; property: "phaseTrace"; from: 0; to: 1; duration: Style.duration(300); easing.type: Easing.OutCubic }
  }
  SequentialAnimation {
    id: matchRippleAnim
    PauseAnimation { duration: Style.duration(200) }
    NumberAnimation { target: vault; property: "matchRipple"; from: 0; to: 1; duration: Style.duration(420); easing.type: Easing.OutCubic }
  }
  Timer {
    id: convergeTimer
    property var _cb: null
    interval: 780
    onTriggered: {
      vault.phaseTrace = 0
      vault.matchRipple = 0
      if (_cb) { var f = _cb; _cb = null; f() }
    }
  }

  Timer {
    id: doneStep1
    interval: 140
    onTriggered: vault.tweenRing(1, Math.round(vault.ring1Angle / 360) * 360, 520)
  }
  Timer {
    id: doneStep2
    interval: 280
    onTriggered: {
      vault.tweenRing(0, Math.round(vault.ring0Angle / 360) * 360, 520)
      vault.ringLitFraction = 1
    }
  }
  Timer {
    id: doneStep3
    interval: 760
    onTriggered: {
      conduitAnim.restart()
      seatRippleAnim.restart()
      vault.seatLit = true
      farewellTimer.restart()
    }
  }
  NumberAnimation { id: conduitAnim; target: vault; property: "conduitProgress"; from: 0; to: 1; duration: Style.duration(300); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
  SequentialAnimation {
    id: seatRippleAnim
    PauseAnimation { duration: Style.duration(240) }
    NumberAnimation { target: vault; property: "seatRipple"; from: 0; to: 1; duration: Style.duration(420); easing.type: Easing.OutCubic }
  }
  Timer {
    id: farewellTimer
    property var _cb: null
    interval: 1800
    onTriggered: {
      if (_cb) { var f = _cb; _cb = null; f() }
      vault.signOff()
    }
  }

  // Continuous counter-rotation while provisioning (the only linear motion).
  FrameAnimation {
    running: vault.spinning && vault.animated && !Style.reduceMotion
    onTriggered: {
      vault.ring0Angle += frameTime * 90
      vault.ring1Angle -= frameTime * 60
      vault.ring2Angle += frameTime * 36
    }
  }

  Timer {
    id: noiseTimer
    interval: 45
    repeat: true
    running: false
    onTriggered: {
      vault.noiseFrame++
      if (vault.noiseMode === "in") {
        vault.noise = Math.max(0, vault.noise - 0.17)
        if (vault.noise <= 0) {
          vault.noiseMode = ""
          noiseTimer.stop()
        }
      } else if (vault.noiseMode === "out") {
        vault.noise = Math.min(1, vault.noise + 0.075)
        if (vault.noise >= 1) {
          vault.noiseMode = ""
          noiseTimer.stop()
          vault.signedOff()
        }
      } else {
        noiseTimer.stop()
      }
    }
  }

  function ptX(r, deg) { return 124 + r * Math.sin(deg * Math.PI / 180) }
  function ptY(r, deg) { return 124 - r * Math.cos(deg * Math.PI / 180) }
  function rayPath(r0, r1, deg) {
    return "M" + ptX(r0, deg).toFixed(2) + " " + ptY(r0, deg).toFixed(2) +
           "L" + ptX(r1, deg).toFixed(2) + " " + ptY(r1, deg).toFixed(2)
  }

  // ------------------------------------------------------------------ scene
  Item {
    id: instrument
    anchors.fill: parent

    Item {
      id: canvas248
      width: 248
      height: 248
      transform: Scale { xScale: instrument.width / 248; yScale: instrument.height / 248 }

      // 1. Hairline reference geometry + calibration rays.
      Shape {
        anchors.fill: parent
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
          strokeWidth: 0.6
          strokeColor: Qt.rgba(1, 1, 1, 0.13)
          fillColor: "transparent"
          PathAngleArc { centerX: 124; centerY: 124; radiusX: 116; radiusY: 116; startAngle: 0; sweepAngle: 360 }
        }
        ShapePath {
          strokeWidth: 0.6
          strokeColor: Qt.rgba(1, 1, 1, 0.13)
          fillColor: "transparent"
          PathAngleArc { centerX: 124; centerY: 124; radiusX: 52; radiusY: 52; startAngle: 0; sweepAngle: 360 }
        }
        ShapePath {
          strokeWidth: 0.6
          strokeColor: Qt.rgba(1, 1, 1, 0.13)
          fillColor: "transparent"
          PathAngleArc { centerX: 124; centerY: 124; radiusX: 18; radiusY: 18; startAngle: 0; sweepAngle: 360 }
        }
        ShapePath {
          strokeWidth: 0.6
          strokeColor: Qt.rgba(1, 1, 1, 0.13)
          fillColor: "transparent"
          PathSvg {
            path: {
              var d = ""
              for (var i = 0; i < 4; i++) {
                d += vault.rayPath(110, 122, 45 + i * 90)
                d += vault.rayPath(49.5, 54.5, i * 90)
              }
              return d
            }
          }
        }
      }

      // 2. 72 outer degree ticks (unlit batch + progress-lit batch).
      Shape {
        anchors.fill: parent
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
          strokeWidth: 0.6
          strokeColor: Qt.rgba(1, 1, 1, 0.16)
          fillColor: "transparent"
          PathSvg {
            path: {
              var d = ""
              for (var i = 0; i < 72; i++) {
                var major = i % 6 === 0
                d += vault.rayPath(major ? 117.4 : 118.2, major ? 122 : 120.6, i * 5)
              }
              return d
            }
          }
        }
        ShapePath {
          strokeWidth: 0.8
          strokeColor: vault.progress > 0.005 ? vault.tone : "transparent"
          fillColor: "transparent"
          PathSvg {
            path: {
              var count = Math.floor(vault.progress * 72)
              if (count <= 0) return ""
              var d = ""
              for (var i = 0; i < count; i++) {
                var major = i % 6 === 0
                d += vault.rayPath(major ? 117.4 : 118.2, major ? 122 : 120.6, i * 5)
              }
              return d
            }
          }
        }
      }

      // 3. Telemetry ticks at 30%, 70%, 90% during working/failed.
      Repeater {
        model: [0.3, 0.7, 0.9]
        Shape {
          required property real modelData
          anchors.fill: parent
          opacity: vault.isWorking || vault.isFailed ? 1 : 0
          Behavior on opacity { enabled: vault.animated; NumberAnimation { duration: Style.duration(200); easing.type: Easing.OutCubic } }
          preferredRendererType: Shape.CurveRenderer
          ShapePath {
            strokeWidth: 1.2
            strokeColor: vault.progress >= modelData - 0.001 ? vault.tone : Qt.rgba(1, 1, 1, 0.3)
            fillColor: "transparent"
            PathSvg { path: vault.rayPath(111.2, 114.4, modelData * 360) }
          }
        }
      }

      // 4. 32-slot LUKS2 dial + 12 o'clock seat bracket.
      Item {
        anchors.fill: parent
        opacity: vault.sealBreak
        Repeater {
          model: 32
          Shape {
            required property int index
            readonly property bool isNew: index === 0
            readonly property bool isYou: index === 31
            readonly property bool isUsed: index >= (32 - Math.min(31, Math.max(1, vault.peopleCount)))
            readonly property bool isLit: (isNew && vault.seatLit) || (isYou && vault.authSlotLit && vault.encrypted)
            readonly property bool isLive: vault.authed || (vault.authSweep > 0 && (index / 32) <= vault.authSweep)
            readonly property real r0: index % 8 === 0 ? 96 : (index % 4 === 0 ? 97.5 : 99)
            readonly property real r1: index % 8 === 0 ? 109 : (index % 4 === 0 ? 108 : 107)
            anchors.fill: parent
            preferredRendererType: Shape.CurveRenderer
            ShapePath {
              strokeWidth: isLit ? 4.2 : 0
              strokeColor: isLit ? Qt.alpha(vault.tone, 0.28) : "transparent"
              fillColor: "transparent"
              capStyle: ShapePath.RoundCap
              PathSvg { path: vault.rayPath(r0, r1, index * 11.25) }
            }
            ShapePath {
              strokeWidth: isLit ? 2.0 : 1.5
              strokeColor: {
                if (isLit) return vault.tone
                if (!vault.encrypted && !isNew) return Qt.rgba(1, 1, 1, 0.09)
                if (isLive && isUsed) return Qt.rgba(1, 1, 1, 0.85)
                if (isUsed) return Qt.rgba(1, 1, 1, 0.45)
                if (isLive) return Qt.rgba(1, 1, 1, 0.32)
                return Qt.rgba(1, 1, 1, 0.14)
              }
              fillColor: "transparent"
              capStyle: ShapePath.RoundCap
              PathSvg { path: vault.rayPath(r0, r1, index * 11.25) }
            }
          }
        }
        Shape {
          anchors.fill: parent
          preferredRendererType: Shape.CurveRenderer
          ShapePath {
            strokeWidth: 0.9
            strokeColor: vault.seatLit ? vault.tone : Qt.rgba(1, 1, 1, 0.42)
            fillColor: "transparent"
            PathSvg {
              path: "M" + vault.ptX(111.5, -2.6).toFixed(2) + " " + vault.ptY(111.5, -2.6).toFixed(2) +
                    "L" + vault.ptX(114.4, -2.6).toFixed(2) + " " + vault.ptY(114.4, -2.6).toFixed(2) +
                    "L" + vault.ptX(114.4, 2.6).toFixed(2) + " " + vault.ptY(114.4, 2.6).toFixed(2) +
                    "L" + vault.ptX(111.5, 2.6).toFixed(2) + " " + vault.ptY(111.5, 2.6).toFixed(2)
            }
          }
        }
      }

      // 5. Disk Lock interlocking seal over the dial.
      Shape {
        anchors.fill: parent
        visible: vault.sealBreak < 0.995
        opacity: 1 - vault.sealBreak
        rotation: vault.sealSpin
        transformOrigin: Item.Center
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
          strokeWidth: 3.4
          strokeColor: Qt.alpha(vault.tone, 0.22)
          fillColor: "transparent"
          PathAngleArc { centerX: 124; centerY: 124; radiusX: 103; radiusY: 103; startAngle: -90; sweepAngle: 360 }
        }
        ShapePath {
          strokeWidth: 1.5
          strokeColor: vault.tone
          fillColor: "transparent"
          PathAngleArc { centerX: 124; centerY: 124; radiusX: 103; radiusY: 103; startAngle: -90; sweepAngle: 360 }
        }
        ShapePath {
          strokeWidth: 0.6
          strokeColor: Qt.alpha(vault.tone, 0.55)
          fillColor: "transparent"
          PathAngleArc { centerX: 124; centerY: 124; radiusX: 98.5; radiusY: 98.5; startAngle: 0; sweepAngle: 360 }
        }
        ShapePath {
          strokeWidth: 0.6
          strokeColor: Qt.alpha(vault.tone, 0.55)
          fillColor: "transparent"
          PathAngleArc { centerX: 124; centerY: 124; radiusX: 107.5; radiusY: 107.5; startAngle: 0; sweepAngle: 360 }
        }
        ShapePath {
          strokeWidth: 3.8
          strokeColor: vault.tone
          fillColor: "transparent"
          PathSvg {
            path: vault.rayPath(98.5, 107.5, 0) + vault.rayPath(98.5, 107.5, 90) +
                  vault.rayPath(98.5, 107.5, 180) + vault.rayPath(98.5, 107.5, 270)
          }
        }
      }

      // 6. Administrator orbital crown (dual counter-tracing segmented rings + cardinal lock pips).
      Item {
        id: crownLayer
        anchors.fill: parent
        property real reveal: vault.admin ? 1 : 0
        Behavior on reveal {
          enabled: vault.animated
          NumberAnimation { duration: Style.duration(260); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
        }
        visible: reveal > 0.005

        Repeater {
          model: 4
          Shape {
            required property int index
            anchors.fill: parent
            preferredRendererType: Shape.CurveRenderer
            ShapePath {
              strokeWidth: 3.0
              strokeColor: Qt.alpha(vault.tone, 0.2 * crownLayer.reveal)
              fillColor: "transparent"
              capStyle: ShapePath.RoundCap
              PathAngleArc {
                centerX: 124; centerY: 124; radiusX: 93; radiusY: 93
                startAngle: -90 + 13 + index * 90
                sweepAngle: 64 * crownLayer.reveal
              }
            }
            ShapePath {
              strokeWidth: 1.1
              strokeColor: vault.tone
              fillColor: "transparent"
              capStyle: ShapePath.RoundCap
              PathAngleArc {
                centerX: 124; centerY: 124; radiusX: 93; radiusY: 93
                startAngle: -90 + 13 + index * 90
                sweepAngle: 64 * crownLayer.reveal
              }
            }
          }
        }
        Repeater {
          model: 8
          Shape {
            required property int index
            anchors.fill: parent
            preferredRendererType: Shape.CurveRenderer
            ShapePath {
              strokeWidth: 0.8
              strokeColor: Qt.alpha(vault.tone, 0.75)
              fillColor: "transparent"
              capStyle: ShapePath.RoundCap
              PathAngleArc {
                centerX: 124; centerY: 124; radiusX: 89.5; radiusY: 89.5
                startAngle: -90 + 34.5 + index * 45
                sweepAngle: -24 * crownLayer.reveal
              }
            }
          }
        }
        Shape {
          anchors.fill: parent
          opacity: crownLayer.reveal
          preferredRendererType: Shape.CurveRenderer
          ShapePath {
            strokeWidth: 1.6
            strokeColor: vault.tone
            fillColor: "transparent"
            PathSvg {
              path: vault.rayPath(87.6, 95, -5) + vault.rayPath(87.6, 95, 5) +
                    vault.rayPath(87.6, 95, 90) + vault.rayPath(87.6, 95, 180) + vault.rayPath(87.6, 95, 270)
            }
          }
        }
      }

      // 7. Three counter-rotating tumbler rings (r = 60, 70, 80).
      Repeater {
        model: [
          { r: 60, h: 5.5, segs: [140, 250], notches: [30, 90, 200, 300, 330] },
          { r: 70, h: 4.7, segs: [95, 200], notches: [24, 48, 72, 130, 154, 240, 264, 288, 312] },
          { r: 80, h: 4.1, segs: [60, 180, 300], notches: [20, 30, 40, 90, 100, 110, 120, 130, 140, 150, 210, 250, 330] }
        ]

        Item {
          id: tumblerRing
          required property var modelData
          required property int index
          anchors.fill: parent
          rotation: index === 0 ? vault.ring0Angle : index === 1 ? vault.ring1Angle : vault.ring2Angle
          transformOrigin: Item.Center

          Shape {
            anchors.fill: parent
            preferredRendererType: Shape.CurveRenderer

            // Micro-notches on inner edge.
            ShapePath {
              strokeWidth: 0.6
              strokeColor: Qt.rgba(1, 1, 1, 0.24)
              fillColor: "transparent"
              PathSvg {
                path: {
                  var d = ""
                  var ns = tumblerRing.modelData.notches
                  for (var i = 0; i < ns.length; i++)
                    d += vault.rayPath(tumblerRing.modelData.r - 3.4, tumblerRing.modelData.r - 1.3, ns[i])
                  return d
                }
              }
            }
          }

          // Segmented base ring leaving the gate open at 12 o'clock.
          Repeater {
            model: {
              var cuts = [tumblerRing.modelData.h]
              for (var i = 0; i < tumblerRing.modelData.segs.length; i++) {
                cuts.push(tumblerRing.modelData.segs[i] - 2.5)
                cuts.push(tumblerRing.modelData.segs[i] + 2.5)
              }
              cuts.push(360 - tumblerRing.modelData.h)
              var spans = []
              for (var j = 0; j < cuts.length; j += 2) spans.push({ a0: cuts[j], span: cuts[j + 1] - cuts[j] })
              return spans
            }
            Shape {
              required property var modelData
              anchors.fill: parent
              preferredRendererType: Shape.CurveRenderer
              ShapePath {
                strokeWidth: 1.1
                strokeColor: Qt.rgba(1, 1, 1, 0.3)
                fillColor: "transparent"
                capStyle: ShapePath.RoundCap
                PathAngleArc {
                  centerX: 124; centerY: 124
                  radiusX: tumblerRing.modelData.r; radiusY: tumblerRing.modelData.r
                  startAngle: -90 + modelData.a0
                  sweepAngle: modelData.span
                }
              }
            }
          }

          // Lit accent arc during working (20%) and done (100%).
          Shape {
            anchors.fill: parent
            visible: vault.ringLitFraction > 0.005
            preferredRendererType: Shape.CurveRenderer
            ShapePath {
              strokeWidth: 3.2
              strokeColor: Qt.alpha(vault.tone, 0.22)
              fillColor: "transparent"
              capStyle: ShapePath.RoundCap
              PathAngleArc {
                centerX: 124; centerY: 124
                radiusX: tumblerRing.modelData.r; radiusY: tumblerRing.modelData.r
                startAngle: -90 + tumblerRing.modelData.h
                sweepAngle: (360 - tumblerRing.modelData.h * 2) * vault.ringLitFraction
              }
            }
            ShapePath {
              strokeWidth: 1.2
              strokeColor: vault.tone
              fillColor: "transparent"
              capStyle: ShapePath.RoundCap
              PathAngleArc {
                centerX: 124; centerY: 124
                radiusX: tumblerRing.modelData.r; radiusY: tumblerRing.modelData.r
                startAngle: -90 + tumblerRing.modelData.h
                sweepAngle: (360 - tumblerRing.modelData.h * 2) * vault.ringLitFraction
              }
            }
          }
        }
      }

      // 8. Phase-alignment mirror reticle (-22.5° out of phase until confirm match).
      Item {
        id: mirrorLayer
        anchors.fill: parent
        opacity: vault.showMirror ? 1 : 0
        rotation: vault.phaseAngle
        transformOrigin: Item.Center
        Behavior on opacity { enabled: vault.animated; NumberAnimation { duration: Style.duration(180); easing.type: Easing.OutCubic } }

        Repeater {
          model: 8
          Item {
            id: mSlot
            required property int index
            readonly property int depthVal: {
              var arr = vault.pinDepths || []
              for (var i = arr.length - 1; i >= 0; i--) {
                if (i % 8 === index) return arr[i]
              }
              return 0
            }
            readonly property bool engaged: depthVal > 0 && vault.confirmLength > index
            anchors.fill: parent
            rotation: 22.5 + index * 45
            transformOrigin: Item.Center

            Shape {
              anchors.fill: parent
              preferredRendererType: Shape.CurveRenderer
              ShapePath {
                strokeWidth: 0.9
                strokeColor: vault.refused ? vault.onScrimUrgent : vault.matched ? vault.tone : Qt.rgba(1, 1, 1, 0.4)
                fillColor: "transparent"
                PathAngleArc { centerX: 124; centerY: 124; radiusX: 55.5; radiusY: 55.5; startAngle: -97; sweepAngle: 14 }
              }
            }
            Rectangle {
              x: 123.1
              y: 75.5 + (mSlot.engaged ? mSlot.depthVal * 3 + 1.5 : 0)
              width: 1.8
              height: 8
              radius: 0.6
              color: vault.refused ? vault.onScrimUrgent : vault.matched ? Qt.rgba(0, 0, 0, 0.62) : mSlot.engaged ? "#ffffff" : Qt.rgba(1, 1, 1, 0.3)
              Behavior on y { enabled: vault.animated; NumberAnimation { duration: Style.duration(180); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }
              Behavior on color { enabled: vault.animated; ColorAnimation { duration: Style.duration(160); easing.type: Easing.InOutQuad } }
            }
          }
        }
      }

      // 9. Eight calibrated radial pin-tumblers in the core.
      Repeater {
        model: 8
        Item {
          id: pinSlot
          required property int index
          readonly property int depthVal: {
            var arr = vault.pinDepths || []
            for (var i = arr.length - 1; i >= 0; i--) {
              if (i % 8 === index) return arr[i]
            }
            return 0
          }
          readonly property bool isSet: depthVal > 0
          property real spark: 0
          anchors.fill: parent
          rotation: 22.5 + index * 45
          transformOrigin: Item.Center

          Connections {
            target: vault
            function onHitSerialChanged() {
              if (vault.lastHitPin === pinSlot.index && vault.animated && !Style.reduceMotion) {
                sparkAnim.restart()
              }
            }
          }
          NumberAnimation { id: sparkAnim; target: pinSlot; property: "spark"; from: 1; to: 0; duration: Style.duration(300); easing.type: Easing.OutCubic }

          // Track + depth scale ticks.
          Shape {
            anchors.fill: parent
            preferredRendererType: Shape.CurveRenderer
            ShapePath {
              strokeWidth: 0.6
              strokeColor: Qt.rgba(1, 1, 1, 0.13)
              fillColor: "transparent"
              PathSvg { path: "M124 74V103M127.4 88h2.4M127.4 91h2.4M127.4 94h2.4M127.4 97h2.4M127.4 100h2.4" }
            }
          }

          // Sliding pin body + impact spark line.
          Item {
            y: pinSlot.isSet ? pinSlot.depthVal * 3 : 0
            Behavior on y { enabled: vault.animated; NumberAnimation { duration: Style.duration(180); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }

            Rectangle {
              x: 121.5; y: 74; width: 5; height: 11; radius: 1.2
              color: pinSlot.spark > 0.25 ? "#ffffff"
                : pinSlot.isSet ? (vault.pinsLocked ? vault.tone : Qt.alpha(vault.tone, 0.45))
                : Qt.rgba(0, 0, 0, 0.5)
              border.width: 0.9
              border.color: pinSlot.spark > 0.25 ? "#ffffff"
                : pinSlot.isSet ? vault.tone : Qt.rgba(1, 1, 1, 0.3)
              Behavior on color { enabled: vault.animated; ColorAnimation { duration: Style.duration(160); easing.type: Easing.InOutQuad } }
              Behavior on border.color { enabled: vault.animated; ColorAnimation { duration: Style.duration(160); easing.type: Easing.InOutQuad } }
            }
            Rectangle {
              x: 117.5; y: 86.5; width: 13; height: 1
              color: "#ffffff"
              opacity: pinSlot.spark
            }
          }
        }
      }

      // 10. Centre aperture: standby reticle on auth -> brackets + monogram once named.
      Item {
        id: coreAperture
        anchors.fill: parent
        property real namedFrac: vault.username.length > 0 ? 1 : 0
        Behavior on namedFrac { enabled: vault.animated; NumberAnimation { duration: Style.duration(220); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }

        // Standby reticle (rotates 30° per auth password keystroke).
        Shape {
          anchors.fill: parent
          opacity: 1 - coreAperture.namedFrac
          rotation: vault.authLength * 30
          transformOrigin: Item.Center
          Behavior on rotation { enabled: vault.animated; NumberAnimation { duration: Style.duration(180); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }
          preferredRendererType: Shape.CurveRenderer

          ShapePath {
            strokeWidth: 0.85
            strokeColor: vault.authed ? vault.tone : Qt.rgba(1, 1, 1, 0.42)
            fillColor: "transparent"
            PathAngleArc { centerX: 124; centerY: 124; radiusX: 7; radiusY: 7; startAngle: -65; sweepAngle: 310 }
          }
          ShapePath {
            strokeWidth: 0.85
            strokeColor: vault.authed ? vault.tone : Qt.rgba(1, 1, 1, 0.42)
            fillColor: "transparent"
            PathSvg { path: vault.rayPath(10.5, 14.5, 0) + vault.rayPath(10.5, 14.5, 90) + vault.rayPath(10.5, 14.5, 180) + vault.rayPath(10.5, 14.5, 270) }
          }
          ShapePath {
            strokeWidth: 0
            strokeColor: "transparent"
            fillColor: Qt.rgba(1, 1, 1, 0.6)
            PathAngleArc { centerX: 124; centerY: 124; radiusX: 1.2; radiusY: 1.2; startAngle: 0; sweepAngle: 360 }
          }
        }

        // Precision framing brackets + uppercase initial.
        Shape {
          anchors.fill: parent
          visible: coreAperture.namedFrac > 0.005
          opacity: coreAperture.namedFrac
          preferredRendererType: Shape.CurveRenderer
          ShapePath {
            strokeWidth: 0.9
            strokeColor: vault.tone
            fillColor: "transparent"
            PathSvg { path: "M117 111H111.5V137H117M131 137H136.5V111H131" }
          }
        }
        Text {
          anchors.centerIn: parent
          textFormat: Text.PlainText
          text: vault.username.length > 0 ? vault.username.charAt(0).toUpperCase() : ""
          color: Qt.rgba(1, 1, 1, 0.94)
          opacity: coreAperture.namedFrac
          font.family: Style.font.family
          font.pixelSize: 17
          font.bold: true
        }
      }

      // 11. Active traces: auth sweep, progress charge ring, confirm phase trace, completion conduit & ripples.
      Shape {
        anchors.fill: parent
        preferredRendererType: Shape.CurveRenderer

        // Auth unlock sweep (r = 103).
        ShapePath {
          strokeWidth: 3.0
          strokeColor: vault.authSweep > 0.005 ? Qt.alpha(vault.tone, 0.24) : "transparent"
          fillColor: "transparent"
          PathAngleArc { centerX: 124; centerY: 124; radiusX: 103; radiusY: 103; startAngle: -90; sweepAngle: 360 * vault.authSweep }
        }
        ShapePath {
          strokeWidth: 1.2
          strokeColor: vault.authSweep > 0.005 ? vault.tone : "transparent"
          fillColor: "transparent"
          PathAngleArc { centerX: 124; centerY: 124; radiusX: 103; radiusY: 103; startAngle: -90; sweepAngle: 360 * vault.authSweep }
        }

        // Progress charge ring (r = 116).
        ShapePath {
          strokeWidth: 3.6
          strokeColor: vault.progress > 0.005 ? Qt.alpha(vault.tone, 0.24) : "transparent"
          fillColor: "transparent"
          PathAngleArc { centerX: 124; centerY: 124; radiusX: 116; radiusY: 116; startAngle: -90; sweepAngle: 360 * vault.progress }
        }
        ShapePath {
          strokeWidth: 1.6
          strokeColor: vault.progress > 0.005 ? vault.tone : "transparent"
          fillColor: "transparent"
          PathAngleArc { centerX: 124; centerY: 124; radiusX: 116; radiusY: 116; startAngle: -90; sweepAngle: 360 * vault.progress }
        }

        // Confirm phase convergence trace (r = 55.5) + ripple.
        ShapePath {
          strokeWidth: 1.2
          strokeColor: vault.phaseTrace > 0.005 ? vault.tone : "transparent"
          fillColor: "transparent"
          PathAngleArc { centerX: 124; centerY: 124; radiusX: 55.5; radiusY: 55.5; startAngle: -90; sweepAngle: 360 * vault.phaseTrace }
        }
        ShapePath {
          strokeWidth: 0.9
          strokeColor: vault.matchRipple > 0.005 && vault.matchRipple < 0.995 ? Qt.alpha(vault.tone, (1 - vault.matchRipple) * 0.9) : "transparent"
          fillColor: "transparent"
          PathAngleArc { centerX: 124; centerY: 124; radiusX: 22 + 34 * vault.matchRipple; radiusY: 22 + 34 * vault.matchRipple; startAngle: 0; sweepAngle: 360 }
        }

        // Completion vertical conduit (from core y=104 up to 12 o'clock seat y=28) + seat ripple.
        ShapePath {
          strokeWidth: 3.4
          strokeColor: vault.conduitProgress > 0.005 ? Qt.alpha(vault.tone, 0.25) : "transparent"
          fillColor: "transparent"
          capStyle: ShapePath.RoundCap
          PathMove { x: 124; y: 104 }
          PathLine { x: 124; y: 104 - 76 * vault.conduitProgress }
        }
        ShapePath {
          strokeWidth: 1.5
          strokeColor: vault.conduitProgress > 0.005 ? vault.tone : "transparent"
          fillColor: "transparent"
          capStyle: ShapePath.RoundCap
          PathMove { x: 124; y: 104 }
          PathLine { x: 124; y: 104 - 76 * vault.conduitProgress }
        }
        ShapePath {
          strokeWidth: 0.9
          strokeColor: vault.seatRipple > 0.005 && vault.seatRipple < 0.995 ? Qt.alpha(vault.tone, (1 - vault.seatRipple) * 0.9) : "transparent"
          fillColor: "transparent"
          PathAngleArc { centerX: 124; centerY: 21; radiusX: 3 + 12 * vault.seatRipple; radiusY: 3 + 12 * vault.seatRipple; startAngle: 0; sweepAngle: 360 }
        }
      }
    }
  }

  // 12. 16-band horizontal-shear scratchy transmission (open settle + done sign-off).
  Repeater {
    model: vault.noise > 0 ? 16 : 0
    ShaderEffectSource {
      required property int index
      readonly property real bandHeight: vault.height / 16
      readonly property real amp: vault.noiseMode === "in" ? Style.space(34) : Style.space(70)
      sourceItem: instrument
      hideSource: true
      sourceRect: Qt.rect(0, index * bandHeight, vault.width, bandHeight)
      y: index * bandHeight
      width: vault.width
      height: bandHeight
      x: { const _ = vault.noiseFrame; return (Math.random() - 0.5) * (Math.random() < 0.35 ? 2.4 : 0.5) * amp * vault.noise }
      opacity: { const _ = vault.noiseFrame; return Math.random() < vault.noise * 0.5 ? 0.15 : 1 }
    }
  }

  Repeater {
    model: vault.noise > 0 ? (vault.noiseMode === "in" ? 4 : 16) : 0
    Rectangle {
      x: { const _ = vault.noiseFrame; return -Style.space(100) + Math.random() * (vault.width + Style.space(140)) }
      y: { const _ = vault.noiseFrame; return Math.random() * vault.height }
      width: { const _ = vault.noiseFrame; return Style.space(6) + Math.random() * Style.space(90) }
      height: Math.max(1, Style.space(1))
      color: "#ffffff"
      opacity: { const _ = vault.noiseFrame; return ((vault.noiseMode === "in" ? 0.2 : 0) + Math.random() * 0.5) * vault.noise }
    }
  }
}
