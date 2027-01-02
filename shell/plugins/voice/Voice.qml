// Omarchy Voice HUD
//
// Pluggable unboxed floating overlay host. Owns live session state, IPC, theme
// palette, and the shared motion clock; loads the active visual effect from
// effects/ or ~/.config/omarchy/voice/effects/.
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
  property int bgTasks: 0
  property string replyText: ""
  property bool rightToLeft: false
  property string confirmation: ""
  // The hotkey the tour is at, and whether it is the person's to press.
  property var keys: []
  property bool yourTurn: false
  property string command: ""
  property string directory: ""
  property bool stateMuted: false
  property bool configSubtitles: false
  property bool configMuted: false
  readonly property bool muted: stateMuted || configMuted
  property bool menuOpen: false
  property bool historyOpen: false
  property string historyTab: "conversation"
  property bool speakersOpen: false
  property string voiceMatch: ""  // ready, missing, failed, or nothing when Omi isn't listening for voices, as in the tour
  property var enrolling: null
  property int unknownVoices: 0
  property var speakers: VoiceModel.parseSpeakers("")
  readonly property bool popupOpen: (menuOpen || historyOpen || speakersOpen) && confirmation === ""
  property string subtitleUserText: ""
  property string subtitleAssistantText: ""
  property bool subtitlesDone: false  // the words stay as they are while they fade
  property double speechStartedAtMs: 0
  property var speechWordStartsMs: []
  property var historyEntries: []
  property string liveNotifRaw: ""
  property string historyNotifRaw: ""
  property var omiNotifications: []
  readonly property bool subtitleVisible: root.opened && root.configSubtitles && !root.muted && root.replyText === "" && root.confirmation === "" && !root.subtitlesDone && (root.subtitleUserText !== "" || root.subtitleAssistantText !== "")
  property string configEffect: "auto"
  property string overrideEffect: ""
  readonly property string effect: overrideEffect !== "" ? overrideEffect : configEffect

  // [omi] in the theme's shell.toml.
  readonly property var tones: Commons.Color.pick("omi.colors", "").split(/\s+/).filter(name => name !== "").slice(0, 3)
    .map(name => Commons.Color.flatColor(name, Commons.Color.accent))
  readonly property real size: VoiceModel.number(Commons.Color.pick("omi.size", ""), 0, 48, 400)
  readonly property real speed: VoiceModel.number(Commons.Color.pick("omi.speed", ""), 1, 0, 3)

  readonly property string runtimeDir: Quickshell.env("XDG_RUNTIME_DIR") || ""
  readonly property string stateFilePath: runtimeDir !== "" ? (runtimeDir + "/omarchy-voice/state.json") : ""
  readonly property string conversationFilePath: runtimeDir !== "" ? (runtimeDir + "/omarchy-voice/conversation.json") : ""
  readonly property string configHome: Quickshell.env("XDG_CONFIG_HOME") || ((Quickshell.env("HOME") || "") + "/.config")
  readonly property string configFilePath: configHome !== "" ? (configHome + "/omarchy/voice.json") : ""
  readonly property string userEffectsDir: configHome !== "" ? (configHome + "/omarchy/voice/effects") : ""
  readonly property string stateHome: Quickshell.env("XDG_STATE_HOME") || ((Quickshell.env("HOME") || "") + "/.local/state")
  readonly property string speakersPath: stateHome !== "" ? (stateHome + "/omarchy/voice-speakers.json") : ""
  readonly property string notifLivePath: stateHome !== "" ? (stateHome + "/omarchy/notifications/live.json") : ""
  readonly property string notifHistoryPath: stateHome !== "" ? (stateHome + "/omarchy/notifications/history.json") : ""
  readonly property string effectSource: VoiceModel.effectSource(root.effect, root.userEffectsDir, Commons.Color.pick("omi.shape", ""))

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
    if (root.microphone) {
      root.voiceLevel = 0
      root.voiceTrail = []
      root.noiseFloorKnown = false
    } else if (root.hearing) {
      root.voiceLevel = 0
    } // otherwise the last of the voice fades out with the listening
  }

  // Bound, because a node's audio stays empty until it is.
  PwObjectTracker { objects: root.hearing && Pipewire.defaultAudioSource ? [Pipewire.defaultAudioSource] : [] }

  PwNodePeakMonitor {
    node: root.microphone
    enabled: !!root.microphone
    onPeakChanged: root.followPeak(peak)
  }

  // How much of an edge the bar takes, to stay clear of it.
  function barAt(edge) {
    var bar = root.shell && root.shell.bar
    return bar && !bar.barHidden && bar.position === edge && panel.screen ? bar.barSizeFor(panel.screen.name) : 0
  }

  // ── Shared Palette ─────────────────────────────────────────────────────────
  readonly property color phaseColor: tones.length === 0 ? Commons.Color.accent
    : tones.length === 2 ? root.blend(tones[0], tones[1], 0.5) : tones[tones.length >> 1]
  readonly property color glowCool: tones.length > 0 ? tones[0] : root.themed(root.shifted(root.phaseColor, -0.13, 0.02))
  readonly property color glowWarm: tones.length > 0 ? tones[tones.length - 1] : root.themed(root.shifted(root.phaseColor, 0.14, 0.0))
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

  function hueOf(color) {
    return color.hslSaturation < 0.06 ? -1 : color.hslHue
  }

  // The theme's own color nearest in hue, so that the glow stays in its palette. Not the accent again, unless there is no other.
  function themed(color) {
    var hues = Commons.Color.hues.map(value => Qt.color(value)).filter(hue => !Qt.colorEqual(hue, root.phaseColor))
    var nearest = VoiceModel.nearestHue(root.hueOf(color), hues.map(root.hueOf))
    return nearest < 0 ? root.phaseColor : hues[nearest]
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

  // Constant motion, like a spinner: each effect shapes its own easing. At speed 0 only the voice moves it.
  FrameAnimation {
    running: root.animate && root.live && (root.speed > 0 || root.hearing)
    onTriggered: {
      root.clock = (root.clock + frameTime * 1000 / Math.max(1, Style.duration(16000)) * root.speed) % 1
      if (root.hearing) root.sampleVoice()
      root.repaintRequested()
    }
  }

  onListeningChanged: root.repaintRequested()
  onThinkingChanged: root.repaintRequested()
  onSpeakingChanged: root.repaintRequested()
  onPhaseColorChanged: root.repaintRequested()
  onGlowCoreChanged: root.repaintRequested()
  onOpenedChanged: {
    if (root.opened) {
      root.repaintRequested()
      if (root.conversationFilePath !== "") conversationFile.reload()
    } else {
      root.closePopups()
      subtitleClearTimer.stop()
      root.subtitleUserText = ""
      root.subtitleAssistantText = ""
    }
  }
  // An approval takes the place of whatever is open.
  onConfirmationChanged: if (root.confirmation !== "") root.closePopups()
  onMistChanged: root.repaintRequested()

  function toggleMenu() {
    if (!root.opened || root.confirmation !== "") return
    if (root.historyOpen || root.speakersOpen) {
      root.closePopups()
      root.menuOpen = true
      return
    }
    root.menuOpen = !root.menuOpen
    if (root.menuOpen) speakersFile.reload()
  }

  function toggleSpeakers() {
    if (!root.opened || root.confirmation !== "" || root.voiceMatch === "") return
    var open = !root.speakersOpen
    root.closePopups()
    root.speakersOpen = open
    if (open) speakersFile.reload()
  }

  // Keys go to what closes the popup, once a field in it is done with them.
  function focusPopup() {
    popupBackdrop.forceActiveFocus()
  }

  function toggleHistory() {
    if (!root.opened || root.confirmation !== "") return
    root.menuOpen = false
    root.speakersOpen = false
    root.historyOpen = !root.historyOpen
    if (root.historyOpen) {
      if (root.conversationFilePath !== "") conversationFile.reload()
      if (root.notifLivePath !== "") notifLiveFile.reload()
      if (root.notifHistoryPath !== "") notifHistoryFile.reload()
    }
  }

  function closePopups() {
    root.menuOpen = false
    root.historyOpen = false
    root.speakersOpen = false
  }

  function rebuildNotifications() {
    root.omiNotifications = VoiceModel.filterOmiNotifications(root.liveNotifRaw, root.historyNotifRaw)
  }

  function applyState(payloadJson) {
    var next = VoiceModel.stateFromPayload(payloadJson)
    // Closing keeps the last phase and words, so the HUD zooms out as it was
    // rather than flashing to Idle.
    if (next.opened) {
      phase = next.phase
      bgTasks = next.bgTasks
      stateMuted = next.muted
      replyText = next.replyText
      rightToLeft = next.rightToLeft
      overrideEffect = next.effect
      command = next.command
      directory = next.directory
      keys = next.keys
      yourTurn = next.yourTurn
      voiceMatch = next.voiceMatch
      unknownVoices = next.unknownVoices

      // Once Omi listens again, the last words stay up for a moment and go.
      if (next.phase === "listening") {
        if (!subtitlesDone && !subtitleClearTimer.running) subtitleClearTimer.restart()
      } else {
        subtitleClearTimer.stop()
        if (subtitlesDone || next.spokenText === "" || next.userText !== subtitleUserText) {
          subtitlesDone = false
          subtitleUserText = next.userText
          subtitleAssistantText = ""
        }
        if (next.spokenText !== "" && !next.isFiller) {
          speechWordStartsMs = next.replyText === "" ? next.speechWordStartsMs : []
          speechStartedAtMs = next.speechStartedAtMs
          subtitleAssistantText = next.spokenText
        }
      }
    }
    confirmation = next.confirmation
    var learnt = enrolling !== null && next.enrolling === null
    var asked = enrolling === null && next.enrolling !== null
    enrolling = next.enrolling
    opened = next.opened
    if (learnt) speakersFile.reload()
    if (asked && !speakersOpen) toggleSpeakers()  // from a terminal, or through Omi
  }

  function applyConfig(configJson) {
    var prefs = VoiceModel.prefsFromConfig(configJson)
    configEffect = prefs.effect
    configSubtitles = prefs.subtitles
    configMuted = prefs.muted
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

  Timer {
    id: subtitleClearTimer
    interval: 1800
    repeat: false
    onTriggered: root.subtitlesDone = true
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
    id: conversationFile
    path: root.conversationFilePath
    watchChanges: root.opened || root.historyOpen
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.historyEntries = VoiceModel.parseHistory(text(), root.opened)
    onLoadFailed: root.historyEntries = []
  }

  FileView {
    id: speakersFile
    path: root.speakersPath
    watchChanges: root.speakersOpen
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.speakers = VoiceModel.parseSpeakers(text())
    onLoadFailed: root.speakers = VoiceModel.parseSpeakers("")
  }

  FileView {
    id: notifLiveFile
    path: root.notifLivePath
    watchChanges: root.historyOpen
    printErrors: false
    onFileChanged: reload()
    onLoaded: {
      root.liveNotifRaw = text()
      root.rebuildNotifications()
    }
    onLoadFailed: {
      root.liveNotifRaw = ""
      root.rebuildNotifications()
    }
  }

  FileView {
    id: notifHistoryFile
    path: root.notifHistoryPath
    watchChanges: root.historyOpen
    printErrors: false
    onFileChanged: reload()
    onLoaded: {
      root.historyNotifRaw = text()
      root.rebuildNotifications()
    }
    onLoadFailed: {
      root.historyNotifRaw = ""
      root.rebuildNotifications()
    }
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
    function toggleMenu(): string {
      root.toggleMenu()
      return root.menuOpen ? "open" : "closed"
    }
    function toggleHistory(tab: string): string {
      var wantTab = (tab === "conversation" || tab === "notifications") ? tab : ""
      if (root.historyOpen && wantTab !== "" && root.historyTab !== wantTab) {
        root.historyTab = wantTab
        Qt.callLater(historyDrawer.scrollToEdge)
        return "open"
      }
      if (wantTab !== "") root.historyTab = wantTab
      root.toggleHistory()
      return root.historyOpen ? "open" : "closed"
    }
    function toggleSpeakers(): string {
      root.toggleSpeakers()
      return root.speakersOpen ? "open" : "closed"
    }
    function close(): string {
      root.close()
      return "ok"
    }
  }

  OverlayWindow {
    id: panel
    shown: root.opened || root.presence > 0
    shownKeyboardFocus: root.confirmation || root.popupOpen ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    WlrLayershell.namespace: "omarchy-voice"
    mask: Region {
      item: effectLoader.item ? effectLoader.item.stopHitArea : null
      Region { item: effectLoader.item && effectLoader.item.openHitArea ? effectLoader.item.openHitArea : null }
      Region { item: commandPreview.visible ? commandPreview : null }
      Region { item: replyPreview.visible ? replyPreview : null }
      Region { item: unknownVoiceChip.visible ? unknownVoiceChip : null }
      Region { item: root.popupOpen ? popupBackdrop : null }
    }

    // Takes the click or Escape that closes the menu, the history or the speakers.
    MouseArea {
      id: popupBackdrop
      anchors.fill: parent
      enabled: root.popupOpen
      acceptedButtons: Qt.AllButtons
      onPressed: root.closePopups()
      focus: root.popupOpen
      onEnabledChanged: if (enabled) forceActiveFocus()
      Keys.onEscapePressed: root.closePopups()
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
          text: root.replyText
            + (root.directory !== "" ? "\n\n" + Commons.I18n.t("voice.confirmDirectory").arg("\u2066" + root.directory + "\u2069") : "")
            + (root.command !== "" ? "\n\u2066" + root.command + "\u2069" : "")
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
      anchors { bottom: parent.bottom; bottomMargin: root.barAt("bottom") + Style.space(116); horizontalCenter: parent.horizontalCenter }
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

    KeyCaps {
      id: keyCaps
      visible: root.keys.length > 0 && root.confirmation === ""
      opacity: root.presence
      keys: root.keys
      highlighted: root.yourTurn
      anchors { bottom: replyPreview.visible ? replyPreview.top : (subtitleBar.visible ? subtitleBar.top : replyPreview.bottom); bottomMargin: (replyPreview.visible || subtitleBar.visible) ? Commons.Style.space(16) : 0; horizontalCenter: parent.horizontalCenter }

      // Shows what to do, until it is done.
      SequentialAnimation {
        running: keyCaps.visible && keyCaps.highlighted && !Style.reduceMotion
        loops: Animation.Infinite
        onStopped: keyCaps.pressed = false
        PauseAnimation { duration: Style.duration(1400) }
        PropertyAction { target: keyCaps; property: "pressed"; value: true }
        PauseAnimation { duration: Style.duration(220) }
        PropertyAction { target: keyCaps; property: "pressed"; value: false }
      }
    }

    SubtitleBar {
      id: subtitleBar
      hud: root
    }

    VoiceContextMenu {
      id: contextMenu
      hud: root
    }

    HistoryDrawer {
      id: historyDrawer
      hud: root
    }

    SpeakersDrawer {
      hud: root
    }

    UnknownVoiceChip {
      id: unknownVoiceChip
      hud: root
    }

    Loader {
      id: effectLoader
      anchors { fill: parent; bottomMargin: root.barAt("bottom"); rightMargin: root.barAt("right") }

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
