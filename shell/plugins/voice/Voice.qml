// Omarchy Voice HUD · Harmonic Ribbons
//
// No card, no window: four ribbons of light hung in open air above the bottom
// edge, pinched to nothing at both ends so they start and stop nowhere. They
// lie together as one slow-breathing thread while it listens, plait into a
// braid while it thinks, and open into the peaks of a voice while it speaks.
// The phase floats above them and the words below, each on a mist that has no
// edge.
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "VoiceModel.js" as VoiceModel

Item {
  id: root

  property var shell: null

  property bool opened: false
  property string phase: "idle"
  readonly property string label: VoiceModel.labelForPhase(root.phase, Commons.I18n.t)
  property int bgTasks: 0
  property string caption: ""

  readonly property string runtimeDir: Quickshell.env("XDG_RUNTIME_DIR") || ""
  readonly property string stateFilePath: runtimeDir !== "" ? (runtimeDir + "/omarchy-voice/state.json") : ""

  // The light below is redrawn only while the HUD is open and motion is
  // allowed, so a hidden or reduced-motion HUD costs nothing. With motion off
  // it is one still frame of the same light.
  readonly property bool animate: !Commons.Style.reduceMotion && root.opened
  readonly property bool live: root.phase === "listening" || root.phase === "thinking" || root.phase === "speaking"

  readonly property string taskTag: root.bgTasks > 0
    ? Commons.I18n.tn("voice.tasks", root.bgTasks).arg(Commons.I18n.formatNumber(root.bgTasks))
    : ""
  // The caption is the assistant's words while it speaks (or fails), and the
  // user's own words otherwise.
  readonly property bool captionIsReply: root.phase === "speaking" || root.phase === "error"
  readonly property bool hasCaption: root.caption !== ""

  function applyState(payloadJson) {
    var next = VoiceModel.stateFromPayload(payloadJson)
    phase = next.phase
    bgTasks = next.bgTasks
    caption = next.caption
    opened = next.opened
  }

  function refreshFromFile() {
    if (stateFilePath === "") return
    stateFile.reload()
  }

  function open(payloadJson) {
    if (payloadJson && String(payloadJson).trim() !== "") {
      applyState(payloadJson)
    } else {
      refreshFromFile()
    }
  }

  function close() {
    applyState("")
  }

  // Stop active or starting voice capture immediately when the desktop locks so
  // room audio can never trigger voice commands on a locked machine.
  Connections {
    target: root.shell
    ignoreUnknownSignals: true
    function onSessionLockedChanged() {
      if (root.shell && root.shell.sessionLocked) {
        root.close()
        Quickshell.execDetached(["omarchy-voice", "stop"])
      }
    }
  }

  FileView {
    id: stateFile
    path: root.stateFilePath
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.applyState(text())
    onLoadFailed: root.close()
  }

  ShellIpc {
    target: "voice"
    function refresh(): string {
      root.refreshFromFile()
      return "ok"
    }
    function update(payloadJson: string): string {
      root.applyState(payloadJson)
      return "ok"
    }
    function close(): string {
      root.close()
      return "ok"
    }
  }

  // ── Palette ────────────────────────────────────────────────────────────────
  // Every tone is the theme's: the accent (or urgent, on an error), two
  // neighbours a short turn round the colour wheel either side of it, and a
  // near-white core. A theme with a grey accent gets a grey light.
  readonly property color phaseColor: root.phase === "error" ? Commons.Color.urgent : Commons.Color.accent
  readonly property color glowCool: root.shifted(root.phaseColor, -0.13, 0.02)
  readonly property color glowWarm: root.shifted(root.phaseColor, 0.14, 0.0)
  readonly property color ink: Commons.Color.popups.text
  readonly property color mist: Commons.Color.background
  // Light adds up on a dark theme, the way light does. On a light theme there
  // is nothing brighter to add up to, so the same tones are laid on as colour
  // and the core runs deeper instead of whiter.
  readonly property bool darkMist: root.mist.hslLightness < 0.5
  readonly property string lightBlend: root.darkMist ? "lighter" : "source-over"
  readonly property color glowCore: root.darkMist
    ? root.blend(root.phaseColor, Qt.lighter(root.phaseColor, 1.9), 0.6)
    : Qt.darker(root.phaseColor, 1.25)

  function shifted(base, turn, lift) {
    var hue = base.hslHue < 0 ? 0 : base.hslHue
    var lightness = Math.max(0.0, Math.min(1.0, base.hslLightness + lift))
    // A grey stays grey; anything with colour in it is turned and deepened.
    var saturation = base.hslSaturation < 0.06 ? base.hslSaturation : Math.min(1.0, base.hslSaturation * 1.2 + 0.1)
    return Qt.hsla((hue + turn + 1.0) % 1.0, saturation, lightness, 1.0)
  }

  function blend(from, to, amount) {
    return Qt.rgba(from.r + (to.r - from.r) * amount, from.g + (to.g - from.g) * amount, from.b + (to.b - from.b) * amount, 1.0)
  }

  // A patch of the theme's background that melts to nothing with no edge to
  // see: what keeps the light and the words readable over any wallpaper. It
  // is painted small and stretched, so growing or moving it costs nothing.
  component Mist: Item {
    id: mistPatch
    property color tint: root.mist
    property real peak: 0.7
    onTintChanged: mistCanvas.requestPaint()
    onPeakChanged: mistCanvas.requestPaint()

    Canvas {
      id: mistCanvas
      width: 160
      height: 160
      transformOrigin: Item.TopLeft
      transform: Scale {
        xScale: mistPatch.width / mistCanvas.width
        yScale: mistPatch.height / mistCanvas.height
      }
      onPaint: {
        var ctx = getContext("2d")
        ctx.reset()
        ctx.clearRect(0, 0, width, height)
        var reach = width / 2
        var fall = [1.0, 0.99, 0.95, 0.86, 0.72, 0.54, 0.36, 0.2, 0.09, 0.03, 0.0]
        var patch = ctx.createRadialGradient(reach, reach, 0, reach, reach, reach)
        for (var i = 0; i < fall.length; i++) patch.addColorStop(i / (fall.length - 1), Util.alpha(mistPatch.tint, mistPatch.peak * fall[i]))
        ctx.fillStyle = patch
        ctx.fillRect(0, 0, width, height)
      }
    }
  }

  // ── Motion ─────────────────────────────────────────────────────────────────
  // One clock drives all the light. Each phase is a pattern over that clock,
  // cross-faded by weight, so a change of phase never makes the light jump.
  // Every pattern runs a whole number of times per lap, so the lap has no
  // seam; the clock rests part-way round so a still frame is already alive.
  property real clock: 0.35
  readonly property real turn: 2 * Math.PI * root.clock
  property real listening: root.phase === "listening" ? 1.0 : 0.0
  property real thinking: root.phase === "thinking" ? 1.0 : 0.0
  property real speaking: root.phase === "speaking" ? 1.0 : 0.0
  readonly property real resting: Math.max(0.0, 1.0 - root.listening - root.thinking - root.speaking)

  Behavior on listening { NumberAnimation { duration: Style.duration(260); easing.type: Easing.OutCubic } }
  Behavior on thinking { NumberAnimation { duration: Style.duration(260); easing.type: Easing.OutCubic } }
  Behavior on speaking { NumberAnimation { duration: Style.duration(260); easing.type: Easing.OutCubic } }

  // Constant motion, like a spinner: the patterns do the easing.
  NumberAnimation on clock {
    running: root.animate && root.live
    loops: Animation.Infinite
    from: 0.35
    to: 1.35
    duration: Style.duration(16000)
    easing.type: Easing.Linear
  }

  onClockChanged: glow.requestPaint()
  onListeningChanged: glow.requestPaint()
  onThinkingChanged: glow.requestPaint()
  onSpeakingChanged: glow.requestPaint()
  onPhaseColorChanged: glow.requestPaint()
  onGlowCoreChanged: glow.requestPaint()
  onOpenedChanged: if (root.opened) glow.requestPaint()
  onMistChanged: glow.requestPaint()

  readonly property int ribbonWidth: Style.space(560)
  readonly property int ribbonHeight: Style.space(180)
  readonly property int wordsWidth: Style.space(520)
  readonly property int stopSize: Style.space(22)
  readonly property real tracking: Style.spaceReal(1.6)

  OverlayWindow {
    id: panel
    shown: root.opened
    shownKeyboardFocus: WlrKeyboardFocus.None
    WlrLayershell.namespace: "omarchy-voice"
    // Only the stop mark takes pointer input; the light, the words and the
    // rest of the monitor pass clicks straight through to the desktop.
    mask: Region {
      item: stopHitArea
    }

    Item {
      id: stage
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.bottom: parent.bottom
      width: Math.min(parent.width, Style.space(780))
      height: Style.space(400)
      transformOrigin: Item.Bottom
      opacity: root.opened ? 1 : 0
      scale: root.opened ? 1.0 : 0.97

      Behavior on opacity {
        NumberAnimation {
          duration: root.opened ? Style.duration(220) : Style.duration(140)
          easing.type: Easing.OutCubic
        }
      }

      Behavior on scale {
        NumberAnimation {
          duration: root.opened ? Style.duration(220) : Style.duration(140)
          easing.type: Easing.Bezier
          easing.bezierCurve: Style.easeOut
        }
      }

      // ── Mist ─────────────────────────────────────────────────────────────
      Mist {
        tint: root.mist
        peak: 0.8
        anchors.centerIn: glow
        width: glow.width * 1.25
        height: glow.height * 1.9
      }

      Mist {
        tint: root.mist
        peak: 0.6
        anchors.centerIn: kicker
        width: kicker.width + Style.space(150)
        height: kicker.height + Style.space(70)
      }

      // A halo of mist that follows the words, however many lines they run to.
      Mist {
        tint: root.mist
        peak: 0.8
        anchors.centerIn: captionText
        width: captionText.contentWidth + Style.space(240)
        height: captionText.contentHeight + Style.space(150)
        opacity: captionText.opacity
      }

      // ── Ribbons ──────────────────────────────────────────────────────────
      Canvas {
        id: glow
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: Style.space(112)
        width: Math.min(root.ribbonWidth, stage.width - Style.space(24))
        height: root.ribbonHeight

        readonly property real stride: Math.max(3, Style.space(4))
        readonly property real hair: Math.max(1, Style.spaceReal(1.2))

        // Zero at both ends of a ribbon, full in the middle.
        function taper(u) {
          var s = Math.sin(Math.PI * Math.max(0.0, Math.min(1.0, u)))
          return s * s
        }

        onPaint: {
          var ctx = getContext("2d")
          ctx.reset()
          ctx.clearRect(0, 0, width, height)
          var w = width
          var h = height
          var turn = root.turn
          var L = root.listening
          var T = root.thinking
          var S = root.speaking
          var R = root.resting
          var breath = 0.5 + 0.5 * Math.sin(turn * 4)
          // Speech comes in stressed and unstressed syllables, not a steady hum.
          var syllable = 0.72 + 0.28 * Math.sin(turn * 11) * Math.sin(turn * 3 + 1.0)
          var energy = R * 0.4 + L * (0.6 + 0.2 * breath) + T * 0.7 + S * (0.82 + 0.18 * syllable)
          ctx.globalCompositeOperation = root.lightBlend
          var mid = h / 2
          var full = 2 * Math.PI

          // The air around the ribbons, lit by them.
          ctx.save()
          ctx.translate(w / 2, mid)
          ctx.scale(1, 0.8 * h / w)
          var air = ctx.createRadialGradient(0, 0, 0, 0, 0, w / 2)
          air.addColorStop(0.0, Util.alpha(root.phaseColor, 0.4 * energy))
          air.addColorStop(0.3, Util.alpha(root.phaseColor, 0.24 * energy))
          air.addColorStop(0.6, Util.alpha(root.glowCool, 0.1 * energy))
          air.addColorStop(0.85, Util.alpha(root.glowWarm, 0.02 * energy))
          air.addColorStop(1.0, Util.alpha(root.glowWarm, 0.0))
          ctx.fillStyle = air
          ctx.fillRect(-w / 2, -w / 2, w, w)
          ctx.restore()

          // Three ribbons of colour and a core of the brightest light, widest
          // first. Each is a translucent body between its curve and the
          // centre line, then a soft sleeve and a crisp filament along the curve.
          var tones = [root.glowCool, root.glowWarm, root.phaseColor, root.glowCore]
          var share = [1.0, 0.84, 0.66, 0.4]
          ctx.lineJoin = "round"
          ctx.lineCap = "round"
          for (var r = 0; r < 4; r++) {
            var tone = tones[r]
            var stress = 0.74 + 0.26 * Math.sin(turn * (9 + r) + r * 1.7)
            var ys = []
            for (var x = 0; x <= w; x += glow.stride) {
              var u = x / w
              var still = 0.06 * Math.sin(u * full + r * 1.3)
              var calm = (0.16 + 0.1 * breath) * Math.sin(u * full * 1.25 + turn * 2 + r * 0.7)
                + 0.05 * Math.sin(u * full * 3 - turn * 3 + r * 1.9)
              var braid = r < 3
                ? 0.52 * Math.sin(u * full * 2 - turn * 6 + r * full / 3)
                : 0.18 * Math.sin(u * full * 4 - turn * 12)
              var voice = share[r] * (0.7 * Math.sin(u * full * (1.5 + r * 0.5) + turn * (7 + 2 * r) + r)
                + 0.3 * Math.sin(u * full * (4 + r) - turn * (13 + r) + r * 2.0)) * stress * syllable
              ys.push(mid + mid * 0.94 * glow.taper(u) * (R * still + L * calm + T * braid + S * voice))
            }

            var along = ctx.createLinearGradient(0, 0, w, 0)
            along.addColorStop(0.0, Util.alpha(tone, 0.0))
            along.addColorStop(0.16, Util.alpha(tone, 0.6))
            along.addColorStop(0.5, Util.alpha(Qt.lighter(tone, 1.15), 1.0))
            along.addColorStop(0.84, Util.alpha(tone, 0.6))
            along.addColorStop(1.0, Util.alpha(tone, 0.0))

            // Body.
            ctx.beginPath()
            ctx.moveTo(0, mid)
            for (var p = 0; p < ys.length; p++) ctx.lineTo(p * glow.stride, ys[p])
            ctx.lineTo(w, mid)
            ctx.closePath()
            ctx.fillStyle = along
            ctx.globalAlpha = r < 3 ? 0.12 + 0.12 * S + 0.06 * T : 0.0
            if (ctx.globalAlpha > 0) ctx.fill()

            // Sleeve and filament.
            ctx.beginPath()
            ctx.moveTo(0, ys[0])
            for (var q = 1; q < ys.length; q++) ctx.lineTo(q * glow.stride, ys[q])
            ctx.strokeStyle = along
            var sleeves = r < 3 ? [[16, 0.09], [7, 0.22], [2, 0.95]] : [[9, 0.14], [4, 0.36], [1.6, 1.0]]
            for (var i = 0; i < sleeves.length; i++) {
              ctx.lineWidth = glow.hair * sleeves[i][0]
              ctx.globalAlpha = sleeves[i][1] * (0.55 + 0.45 * energy)
              ctx.stroke()
            }
          }
        }
      }

      // ── Phase, background tasks, stop ────────────────────────────────────
      // One quiet line that never moves: the phase, what is running behind it, and
      // the way out.
      Row {
        id: kicker
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: glow.top
        anchors.bottomMargin: -Style.space(8)
        spacing: Style.space(10)

        Text {
          id: phaseLabel
          textFormat: Text.PlainText
          anchors.verticalCenter: parent.verticalCenter
          text: root.label
          font.family: Style.font.family
          font.pixelSize: Style.font.bodySmall
          font.bold: true
          font.capitalization: Font.AllUppercase
          font.letterSpacing: root.tracking
          color: root.ink
          style: Text.Outline
          styleColor: Util.alpha(root.mist, 0.5)
        }

        Text {
          id: taskText
          textFormat: Text.PlainText
          // Keeps its last wording while it fades out.
          property string shown: ""
          readonly property string wanted: root.taskTag
          onWantedChanged: if (wanted !== "") shown = wanted
          Component.onCompleted: shown = wanted
          anchors.verticalCenter: parent.verticalCenter
          text: shown
          font.family: Style.font.family
          font.pixelSize: Style.font.bodySmall
          color: root.blend(root.phaseColor, root.ink, 0.4)
          style: Text.Outline
          styleColor: Util.alpha(root.mist, 0.5)
          opacity: root.bgTasks > 0 ? 1 : 0
          visible: opacity > 0

          Behavior on opacity {
            NumberAnimation {
              duration: root.bgTasks > 0 ? Style.duration(180) : Style.duration(90)
              easing.type: Easing.OutCubic
            }
          }
        }

        Item {
          id: stopHitArea
          anchors.verticalCenter: parent.verticalCenter
          width: root.stopSize
          height: root.stopSize

          // A breath of light under the pointer; nothing at rest.
          Rectangle {
            anchors.fill: parent
            radius: width / 2
            color: Util.alpha(root.ink, 0.14)
            opacity: stopMouse.containsMouse ? 1 : 0
          }

          Text {
            textFormat: Text.PlainText
            anchors.centerIn: parent
            text: "×"
            font.family: Style.font.family
            font.pixelSize: Style.font.title
            color: stopMouse.containsMouse ? root.ink : Util.alpha(root.ink, 0.62)
            style: Text.Outline
            styleColor: Util.alpha(root.mist, 0.4)
          }

          MouseArea {
            id: stopMouse
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: Quickshell.execDetached(["omarchy-voice", "stop"])
          }
        }
      }

      // ── Words ────────────────────────────────────────────────────────────
      Text {
        id: captionText
        textFormat: Text.PlainText
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: glow.bottom
        anchors.topMargin: -Style.space(4)
        width: Math.min(root.wordsWidth, stage.width - Style.space(48))
        horizontalAlignment: Text.AlignHCenter
        wrapMode: Text.Wrap
        maximumLineCount: 3
        elide: Text.ElideRight
        text: root.caption
        font.family: Style.font.family
        font.pixelSize: Style.font.heading
        lineHeight: 1.25
        color: root.captionIsReply ? root.ink : Util.alpha(root.ink, 0.82)
        style: Text.Outline
        styleColor: Util.alpha(root.mist, 0.55)
        opacity: root.hasCaption ? 1 : 0

        Behavior on opacity {
          NumberAnimation {
            duration: root.hasCaption ? Style.duration(200) : Style.duration(90)
            easing.type: Easing.OutCubic
          }
        }
      }
    }
  }
}
