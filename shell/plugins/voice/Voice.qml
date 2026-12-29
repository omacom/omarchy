// Omarchy Voice HUD
//
// Pluggable unboxed floating overlay host. Owns live session state, IPC, theme
// palette, and the shared motion clock; loads the active visual effect from
// effects/ (built-in: "ribbons", "halo") or ~/.config/omarchy/voice/effects/.
import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire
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
  property string taskStep: ""
  property string caption: ""
  property string replyText: ""
  property bool rightToLeft: false
  property string confirmation: ""
  property string command: ""
  property string directory: ""
  property string configEffect: "halo"
  property string overrideEffect: ""
  readonly property string effect: overrideEffect !== "" ? overrideEffect : configEffect

  readonly property string runtimeDir: Quickshell.env("XDG_RUNTIME_DIR") || ""
  readonly property string stateFilePath: runtimeDir !== "" ? (runtimeDir + "/omarchy-voice/state.json") : ""
  readonly property string configHome: Quickshell.env("XDG_CONFIG_HOME") || ((Quickshell.env("HOME") || "") + "/.config")
  readonly property string configFilePath: configHome !== "" ? (configHome + "/omarchy/voice.json") : ""
  readonly property string userEffectsDir: configHome !== "" ? (configHome + "/omarchy/voice/effects") : ""
  readonly property string effectSource: VoiceModel.effectSource(root.effect, root.userEffectsDir)

  // The light is redrawn only while the HUD is open and motion is allowed, so
  // a hidden or reduced-motion HUD costs nothing.
  readonly property bool animate: !Commons.Style.reduceMotion && root.opened

  // 0 to 1 as the HUD zooms in, once its window has revealed so the opening
  // frames aren't swallowed, and back to 0 as it zooms out. The window stays
  // mapped until the zoom out finishes. Effects scale and fade by it.
  property real presence: root.opened && panel.contentRevealed ? 1.0 : 0.0

  Behavior on presence {
    NumberAnimation {
      duration: root.opened ? Style.duration(250) : Style.duration(170)
      easing.type: Easing.Bezier
      easing.bezierCurve: Style.easeOut
    }
  }
  readonly property bool live: root.phase === "listening" || root.phase === "thinking" || root.phase === "speaking"

  // What Omi is doing on the computer right now, or how many tasks there are.
  readonly property string taskTag: root.bgTasks === 1 && root.taskStep !== "" ? root.taskStep : root.bgTasks > 0
    ? Commons.I18n.tn("voice.tasks", root.bgTasks).arg(Commons.I18n.formatNumber(root.bgTasks))
    : ""
  readonly property bool captionIsReply: root.phase === "speaking" || root.phase === "error"
  readonly property bool hasCaption: root.caption !== ""

  // ── Voice Level ────────────────────────────────────────────────────────────
  // 0 to 1: how loudly the user speaks into the default microphone, so effects
  // can pulse with their voice. Only measured while listening: while the HUD
  // speaks, the microphone would hear its own voice. Rises at once with each
  // syllable and falls back over a few frames, like the recording indicator.
  readonly property bool hearing: root.animate && root.phase === "listening"
  readonly property var microphone: root.hearing && Pipewire.defaultAudioSource && Pipewire.defaultAudioSource.audio
    ? Pipewire.defaultAudioSource
    : null
  property real voiceLevel: 0
  // The room's own noise in decibels: drops at once to any quieter moment and
  // creeps up only slowly, so a fan or a hum never reads as speech.
  // Seeded by the first reading after the microphone opens.
  property real noiseFloorDb: 0
  property bool noiseFloorKnown: false

  // Quickshell reports the peak on the cubic scale PipeWire volumes use, so
  // 60 * log10 of it is decibels. Speech stands 10 to 30 dB above the room, so
  // the level opens 8 dB above the floor and is full 28 dB past that. The floor
  // rises slowly enough that a long sentence, whose pauses pull it back down,
  // never gates itself out. A monitor's first buffers read silent: they would
  // sink the floor so low that the room itself read as speech, so they and
  // anything under -70 dB leave it alone.
  function followPeak(peak) {
    if (!(peak > 0)) {
      voiceLevel = voiceLevel * 0.7
      return
    }
    var db = 60 * Math.log(peak) / Math.LN10
    if (db < -70) {
      voiceLevel = voiceLevel * 0.7
      return
    }
    if (!noiseFloorKnown) {
      noiseFloorDb = db
      noiseFloorKnown = true
    }
    noiseFloorDb = db < noiseFloorDb ? db : noiseFloorDb + (db - noiseFloorDb) * 0.0015
    var level = Math.max(0, Math.min(1, (db - noiseFloorDb - 8) / 28))
    voiceLevel = level > voiceLevel ? level : voiceLevel + (level - voiceLevel) * 0.3
  }

  // About the last second of voiceLevel, newest first, sampled on each frame
  // of the motion clock, so an effect can draw the voice as a wave travelling
  // around it rather than one level for the whole shape.
  readonly property int voiceTrailLength: 56
  property var voiceTrail: []

  function sampleVoice() {
    var trail = root.voiceTrail
    trail.unshift(root.voiceLevel)
    if (trail.length > root.voiceTrailLength) trail.length = root.voiceTrailLength
  }

  // 0 to 1 along the trail, 0 the newest: linear between samples.
  function voiceAt(along) {
    var trail = root.voiceTrail
    if (trail.length === 0) return 0
    var at = Math.max(0, Math.min(1, along)) * (root.voiceTrailLength - 1)
    var i = Math.floor(at)
    var a = i < trail.length ? trail[i] : 0
    var b = i + 1 < trail.length ? trail[i + 1] : 0
    return a + (b - a) * (at - i)
  }

  onMicrophoneChanged: {
    if (!root.microphone) {
      root.voiceLevel = 0
      root.voiceTrail = []
      root.noiseFloorKnown = false
    }
  }

  // Bound, because a node's audio stays empty until it is.
  PwObjectTracker { objects: root.hearing && Pipewire.defaultAudioSource ? [Pipewire.defaultAudioSource] : [] }

  PwNodePeakMonitor {
    node: root.microphone
    enabled: !!root.microphone
    onPeakChanged: root.followPeak(peak)
  }

  // ── Shared Palette ─────────────────────────────────────────────────────────
  readonly property color phaseColor: root.phase === "error" ? Commons.Color.urgent : Commons.Color.accent
  readonly property color glowCool: root.shifted(root.phaseColor, -0.13, 0.02)
  readonly property color glowWarm: root.shifted(root.phaseColor, 0.14, 0.0)
  readonly property color ink: Commons.Color.popups.text
  readonly property color mist: Commons.Color.background
  readonly property bool darkMist: root.mist.hslLightness < 0.5
  readonly property string lightBlend: root.darkMist ? "lighter" : "source-over"
  readonly property color glowCore: root.darkMist
    ? root.blend(root.phaseColor, Qt.lighter(root.phaseColor, 1.9), 0.6)
    : Qt.darker(root.phaseColor, 1.25)

  function shifted(base, turn, lift) {
    var hue = base.hslHue < 0 ? 0 : base.hslHue
    var lightness = Math.max(0.0, Math.min(1.0, base.hslLightness + lift))
    var saturation = base.hslSaturation < 0.06 ? base.hslSaturation : Math.min(1.0, base.hslSaturation * 1.2 + 0.1)
    return Qt.hsla((hue + turn + 1.0) % 1.0, saturation, lightness, 1.0)
  }

  function blend(from, to, amount) {
    return Qt.rgba(from.r + (to.r - from.r) * amount, from.g + (to.g - from.g) * amount, from.b + (to.b - from.b) * amount, 1.0)
  }

  // ── Shared Motion Clock ────────────────────────────────────────────────────
  signal repaintRequested()

  property real clock: 0.35
  readonly property real turn: 2 * Math.PI * root.clock
  property real listening: root.phase === "listening" ? 1.0 : 0.0
  property real thinking: root.phase === "thinking" ? 1.0 : 0.0
  property real speaking: root.phase === "speaking" ? 1.0 : 0.0
  readonly property real resting: Math.max(0.0, 1.0 - root.listening - root.thinking - root.speaking)

  Behavior on listening { NumberAnimation { duration: Style.duration(260); easing.type: Easing.OutCubic } }
  Behavior on thinking { NumberAnimation { duration: Style.duration(260); easing.type: Easing.OutCubic } }
  Behavior on speaking { NumberAnimation { duration: Style.duration(260); easing.type: Easing.OutCubic } }

  // Constant motion, like a spinner: each effect shapes its own easing.
  NumberAnimation on clock {
    running: root.animate && root.live
    loops: Animation.Infinite
    from: 0.35
    to: 1.35
    duration: Style.duration(16000)
    easing.type: Easing.Linear
  }

  onClockChanged: {
    if (root.hearing) root.sampleVoice()
    root.repaintRequested()
  }
  onListeningChanged: root.repaintRequested()
  onThinkingChanged: root.repaintRequested()
  onSpeakingChanged: root.repaintRequested()
  onPhaseColorChanged: root.repaintRequested()
  onGlowCoreChanged: root.repaintRequested()
  onOpenedChanged: if (root.opened) root.repaintRequested()
  onMistChanged: root.repaintRequested()

  function applyState(payloadJson) {
    var next = VoiceModel.stateFromPayload(payloadJson)
    // Closing keeps the last phase and words, so the HUD zooms out as it was
    // rather than flashing to Idle.
    if (next.opened) {
      phase = next.phase
      bgTasks = next.bgTasks
      taskStep = next.taskStep
      caption = next.caption
      replyText = next.replyText
      rightToLeft = next.rightToLeft
      overrideEffect = next.effect
      command = next.command
      directory = next.directory
    }
    confirmation = next.confirmation
    opened = next.opened
  }

  function applyConfig(configJson) {
    configEffect = VoiceModel.effectFromConfig(configJson)
    wakeWord = VoiceModel.wakeWordFromConfig(configJson)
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

  // ── "Hey Omi" ──────────────────────────────────────────────────────────────
  // Listens only while it is switched on, the desktop is unlocked and the
  // microphone is live. The listener becomes the session it is called for, so
  // muting the microphone during one leaves it be, and it ends with it.
  property bool wakeWord: false
  readonly property bool microphoneLive: UntypedInput.active ? UntypedInput.known && !UntypedInput.muted
    : !!Pipewire.defaultAudioSource?.audio && !Pipewire.defaultAudioSource.audio.muted
  readonly property bool wakeable: root.wakeWord && !root.shell?.sessionLocked && (root.microphoneLive || root.opened)
  onWakeableChanged: wakeListener.running = root.wakeable

  PwObjectTracker { objects: root.wakeWord && Pipewire.defaultAudioSource ? [Pipewire.defaultAudioSource] : [] }

  Process {
    id: wakeListener
    command: ["omarchy-voice", "wake", "listen"]
    // One that failed would fail again: it waits for the switch, the lock or the microphone to change.
    onExited: function(code) { if (code === 0) wakeAgain.restart() }
  }

  Timer {
    id: wakeAgain
    interval: 1000
    onTriggered: wakeListener.running = root.wakeable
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

  FileView {
    id: configFile
    path: root.configFilePath
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.applyConfig(text())
    onLoadFailed: root.applyConfig("")
  }

  FileView {
    id: cancelConfirmation
    path: root.runtimeDir + "/omarchy-voice/cancel-confirmation"
    printErrors: false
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
    function setEffect(name: string): string {
      root.overrideEffect = ""
      root.configEffect = VoiceModel.normalizeEffectName(name)
      return root.effect
    }
    function close(): string {
      root.close()
      return "ok"
    }
  }

  OverlayWindow {
    id: panel
    shown: root.opened || root.presence > 0
    shownKeyboardFocus: root.confirmation ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    WlrLayershell.namespace: "omarchy-voice"
    mask: Region {
      item: effectLoader.item ? effectLoader.item.stopHitArea : null
      Region { item: commandPreview.visible ? commandPreview : null }
      Region { item: replyPreview.visible ? replyPreview : null }
    }

    // Nobody touches anything while Omi works or talks. Listening alone lets the screen rest.
    IdleInhibitor {
      window: panel
      enabled: root.opened && (root.bgTasks > 0 || root.phase === "thinking" || root.phase === "speaking")
    }

    Rectangle {
      id: commandPreview
      visible: root.confirmation !== ""
      anchors { top: parent.top; topMargin: 48; horizontalCenter: parent.horizontalCenter }
      width: Math.min(parent.width - 32, 780)
      height: Math.min(parent.height / 3, commandText.implicitHeight + 24)
      color: Commons.Color.background
      border.color: Commons.Color.accent
      radius: 8
      focus: visible
      onVisibleChanged: if (visible) forceActiveFocus()
      Keys.onEscapePressed: event => {
        cancelConfirmation.setText(root.confirmation)
        event.accepted = true
      }

      Flickable {
        anchors { fill: parent; margins: 12 }
        contentHeight: commandText.implicitHeight
        clip: true
        Text {
          id: commandText
          width: parent.width
          text: (root.replyText !== "" ? root.replyText + "\n\n" : "")
            + Commons.I18n.t("voice.confirmDirectory").arg("\u2066" + root.directory + "\u2069")
            + "\n\u2066" + root.command + "\u2069"
          textFormat: Text.PlainText
          LayoutMirroring.enabled: false
          horizontalAlignment: root.rightToLeft ? Text.AlignRight : Text.AlignLeft
          wrapMode: Text.WrapAnywhere
          color: root.ink
          font.family: Commons.Style.fontFamily
        }
      }
    }

    Rectangle {
      id: replyPreview
      visible: root.replyText !== "" && root.confirmation === ""
      opacity: root.presence
      z: 1
      anchors { bottom: parent.bottom; bottomMargin: Style.space(116); horizontalCenter: parent.horizontalCenter }
      width: Math.min(parent.width - Style.space(32), Style.space(620))
      height: Math.min(parent.height / 2, replyBody.implicitHeight + Style.space(24))
      color: Commons.Color.background
      border.color: Commons.Color.accent
      radius: Style.space(8)

      Flickable {
        anchors { fill: parent; margins: Style.space(12) }
        contentHeight: replyBody.implicitHeight
        boundsBehavior: Flickable.StopAtBounds
        clip: true
        onVisibleChanged: if (visible) contentY = 0

        ScrollBar.vertical: ScrollBar {
          id: replyScrollbar
          policy: ScrollBar.AsNeeded
        }

        Text {
          id: replyBody
          width: parent.width - replyScrollbar.width - Style.space(4)
          text: root.replyText
          textFormat: Text.PlainText
          LayoutMirroring.enabled: false
          horizontalAlignment: root.rightToLeft ? Text.AlignRight : Text.AlignLeft
          wrapMode: Text.Wrap
          color: root.ink
          font.family: Commons.Style.fontFamily
          font.pixelSize: Style.font.body
        }
      }
    }

    Loader {
      id: effectLoader
      anchors.fill: parent

      function loadActiveEffect() {
        setSource(root.effectSource, { hud: root })
      }

      Component.onCompleted: loadActiveEffect()
      onLoaded: root.repaintRequested()
      onStatusChanged: {
        if (status === Loader.Error && String(source).indexOf("HaloEffect.qml") < 0) {
          setSource("effects/HaloEffect.qml", { hud: root })
        }
      }
    }

    Connections {
      target: root
      function onEffectSourceChanged() {
        effectLoader.loadActiveEffect()
      }
    }
  }
}
