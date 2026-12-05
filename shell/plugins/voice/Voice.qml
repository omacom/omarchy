// Omarchy Voice HUD · Variant 4 · FLOATING PILL
//
// The least HUD that still feels alive: a glass capsule holding one orb and
// one word. The orb pings like sonar while it listens, grows a satellite in
// orbit while it thinks, and beats while it speaks; a glint of rim light runs
// along the capsule's top edge in time with it. When a background task starts
// a chip appears and the capsule widens to hold it; when there are words, it
// grows up and out of the corner into a card and settles back afterwards.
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
  property string label: VoiceModel.labelForPhase("idle")
  property string icon: "\u{F036C}"
  property string mode: "live"
  property string brain: ""
  property bool aec: false
  property int bgTasks: 0
  property string caption: ""

  readonly property string runtimeDir: Quickshell.env("XDG_RUNTIME_DIR") || ""
  readonly property string stateFilePath: runtimeDir !== "" ? (runtimeDir + "/omarchy-voice/state.json") : ""

  // Every looping animation below runs only while the HUD is open and motion
  // is allowed, so a hidden or reduced-motion HUD costs nothing.
  readonly property bool animate: !Style.reduceMotion && root.opened
  readonly property bool live: root.phase === "listening" || root.phase === "thinking" || root.phase === "speaking"

  readonly property color phaseColor: root.phase === "error"
    ? Commons.Color.urgent
    : Commons.Color.accent
  readonly property color ink: Commons.Color.popups.text
  readonly property string taskTag: root.bgTasks > 0
    ? (root.bgTasks === 1 ? "1 task" : root.bgTasks + " tasks")
    : ""
  // The caption is the assistant's words while it speaks (or fails), and the
  // user's own words otherwise.
  readonly property bool captionIsReply: root.phase === "speaking" || root.phase === "error"

  function applyState(payloadJson) {
    var next = VoiceModel.stateFromPayload(payloadJson)
    phase = next.phase
    label = next.label
    icon = next.icon
    mode = next.mode
    brain = next.brain
    aec = next.aec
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
    opened = false
    phase = "idle"
    label = "Idle"
    caption = ""
  }

  // Stop active voice capture immediately when the desktop locks so room audio
  // can never trigger voice commands on a locked machine.
  Connections {
    target: root.shell
    ignoreUnknownSignals: true
    function onSessionLockedChanged() {
      if (root.shell && root.shell.sessionLocked && root.opened) {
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
    function state(): string {
      return root.opened ? root.phase : "closed"
    }
    function ping(): string {
      return "ok"
    }
  }

  readonly property int pad: Style.space(8)
  readonly property int gap: Style.space(10)
  readonly property int orbSize: Style.space(30)
  readonly property int stopSize: Style.space(22)
  readonly property int wideWidth: Style.space(320)
  readonly property bool hasCaption: root.caption !== ""
  readonly property int rimMs: root.phase === "speaking" ? 1100 : (root.phase === "thinking" ? 800 : 2000)

  OverlayWindow {
    id: panel
    shown: root.opened
    shownKeyboardFocus: WlrKeyboardFocus.None
    WlrLayershell.namespace: "omarchy-voice"
    // Only the capsule takes pointer input (for its stop button); the rest of
    // the monitor passes clicks straight through to the desktop.
    mask: Region {
      item: card
    }

    BorderSurface {
      id: card

      readonly property real innerLeft: card.borderLeft + root.pad
      readonly property real innerTop: card.borderTop + root.pad
      // Sized from final values, never from anything mid-animation, so the
      // capsule eases to its new shape once and its content never reflows.
      readonly property real compactWidth: innerLeft + root.orbSize + root.gap + phaseLabel.implicitWidth
        + (root.bgTasks > 0 ? Style.space(8) + taskChip.width : 0)
        + root.gap + root.stopSize + root.pad + card.borderRight
      readonly property real captionWidth: root.wideWidth - card.borderLeft - card.borderRight - 2 * root.pad - Style.space(16)

      width: Math.round(root.hasCaption ? Math.max(root.wideWidth, compactWidth) : compactWidth)
      height: Math.round(innerTop + root.orbSize
        + (root.hasCaption ? Style.space(8) + captionText.implicitHeight + Style.space(5) : 0)
        + root.pad + card.borderBottom)
      anchors.right: parent.right
      anchors.bottom: parent.bottom
      anchors.rightMargin: Style.space(22)
      anchors.bottomMargin: Style.space(22)
      // Glass: more of the desktop shows through than a normal popup.
      color: Util.alpha(Commons.Color.background, 0.82)
      borderSpec: Border.surfaceSpec(
        "popups",
        "border",
        Util.alpha(root.phaseColor, 0.38),
        Math.max(1, Style.space(1))
      )
      // A true capsule when compact, a soft card once it has grown.
      radius: Math.min(height / 2, Style.space(24))
      clip: true
      opacity: root.opened ? 1 : 0
      scale: root.opened ? 1.0 : 0.96
      transformOrigin: Item.BottomRight

      Behavior on width {
        enabled: root.opened
        NumberAnimation {
          duration: Style.duration(220)
          easing.type: Easing.Bezier
          easing.bezierCurve: Style.easeOut
        }
      }

      Behavior on height {
        enabled: root.opened
        NumberAnimation {
          duration: Style.duration(220)
          easing.type: Easing.Bezier
          easing.bezierCurve: Style.easeOut
        }
      }

      Behavior on opacity {
        NumberAnimation {
          duration: root.opened ? Style.duration(180) : Style.duration(120)
          easing.type: Easing.OutCubic
        }
      }

      Behavior on scale {
        NumberAnimation {
          duration: root.opened ? Style.duration(200) : Style.duration(130)
          easing.type: Easing.Bezier
          easing.bezierCurve: Style.easeOut
        }
      }

      // Glass sheen: light from above, falling off down the capsule.
      Rectangle {
        anchors.fill: parent
        radius: card.radius
        gradient: Gradient {
          GradientStop { position: 0.0; color: Util.alpha(root.ink, 0.10) }
          GradientStop { position: 0.5; color: Util.alpha(root.ink, 0.02) }
          GradientStop { position: 1.0; color: "transparent" }
        }
      }

      // The orb's colour spilling into the glass around it.
      Rectangle {
        anchors.fill: parent
        radius: card.radius
        gradient: Gradient {
          orientation: Gradient.Horizontal
          GradientStop { position: 0.0; color: Util.alpha(root.phaseColor, root.phase === "speaking" ? 0.22 : 0.13) }
          GradientStop { position: 0.55; color: Util.alpha(root.phaseColor, 0.03) }
          GradientStop { position: 1.0; color: "transparent" }
        }
      }

      // Rim light: a glint that runs the top edge, and a steady glow below.
      Rectangle {
        id: rim
        // Where the glint is along the edge, 0..1; off either end is dark.
        property real sweep: 0.22
        function stop(at) { return Math.max(0.0, Math.min(1.0, at)) }
        x: Math.round(card.radius * 0.7)
        y: card.borderTop
        width: Math.max(0, card.width - 2 * x)
        height: Math.max(1, Style.space(1))
        gradient: Gradient {
          orientation: Gradient.Horizontal
          GradientStop { position: 0.0; color: "transparent" }
          GradientStop { position: rim.stop(rim.sweep - 0.2); color: "transparent" }
          GradientStop { position: rim.stop(rim.sweep); color: Util.alpha(Qt.lighter(root.phaseColor, 1.4), 0.95) }
          GradientStop { position: rim.stop(rim.sweep + 0.2); color: "transparent" }
          GradientStop { position: 1.0; color: "transparent" }
        }

        SequentialAnimation on sweep {
          running: root.animate && root.live
          loops: Animation.Infinite
          NumberAnimation {
            from: -0.2
            to: 1.2
            duration: Style.duration(root.rimMs)
            easing.type: Easing.OutCubic
          }
          PauseAnimation { duration: Style.duration(root.rimMs * 0.6) }
        }
      }

      Rectangle {
        x: rim.x
        y: card.height - card.borderBottom - height
        width: rim.width
        height: rim.height
        gradient: Gradient {
          orientation: Gradient.Horizontal
          GradientStop { position: 0.0; color: "transparent" }
          GradientStop { position: 0.3; color: Util.alpha(root.phaseColor, 0.45) }
          GradientStop { position: 1.0; color: "transparent" }
        }
      }

      // ── The orb ──────────────────────────────────────────────────────────
      Item {
        id: orb
        property real beat: 0.0
        property real coreScale: root.phase === "thinking" ? 0.78 : (root.phase === "listening" ? 1.06 : 1.0)
        x: card.innerLeft
        y: card.innerTop
        width: root.orbSize
        height: root.orbSize

        Behavior on coreScale {
          NumberAnimation {
            duration: Style.duration(220)
            easing.type: Easing.Bezier
            easing.bezierCurve: Style.easeOut
          }
        }

        // Halo.
        Rectangle {
          anchors.fill: parent
          radius: width / 2
          color: Util.alpha(root.phaseColor, 0.14 + orb.beat * 0.12)
        }

        // Listening: two sonar rings leaving the core in turn.
        Repeater {
          model: 2
          delegate: Rectangle {
            required property int index
            property real ping: 0.0
            visible: root.phase === "listening" && root.animate
            anchors.centerIn: parent
            width: orb.width
            height: width
            radius: width / 2
            color: "transparent"
            border.width: Math.max(1, Style.space(1))
            border.color: root.phaseColor
            scale: 0.7 + ping * 0.72
            opacity: (1.0 - ping) * 0.7

            SequentialAnimation on ping {
              running: root.animate && root.phase === "listening"
              loops: Animation.Infinite
              PauseAnimation { duration: Style.duration(index * 800) }
              NumberAnimation { from: 0.0; to: 1.0; duration: Style.duration(1700); easing.type: Easing.OutCubic }
              PauseAnimation { duration: Style.duration((1 - index) * 800) }
            }
          }
        }

        // Thinking: a satellite on a faint orbit.
        Rectangle {
          visible: root.phase === "thinking"
          anchors.fill: parent
          anchors.margins: Style.space(2)
          radius: width / 2
          color: "transparent"
          border.width: 1
          border.color: Util.alpha(root.phaseColor, 0.28)
        }

        Item {
          visible: root.phase === "thinking"
          anchors.fill: parent

          Rectangle {
            width: Style.space(6)
            height: width
            radius: width / 2
            anchors.horizontalCenter: parent.horizontalCenter
            y: Style.space(2) - height / 2
            color: Qt.lighter(root.phaseColor, 1.3)
          }

          RotationAnimation on rotation {
            running: root.animate && root.phase === "thinking"
            loops: Animation.Infinite
            from: 0
            to: 360
            direction: RotationAnimation.Clockwise
            duration: Style.duration(1300)
            easing.type: Easing.Linear
          }
        }

        // Core: lit from above, with a specular fleck.
        Rectangle {
          id: core
          anchors.centerIn: parent
          width: Math.round(orb.width * 0.62)
          height: width
          radius: width / 2
          scale: orb.coreScale * (1.0 + orb.beat * 0.2)
          gradient: Gradient {
            GradientStop { position: 0.0; color: Qt.lighter(root.phaseColor, 1.45) }
            GradientStop { position: 1.0; color: root.phaseColor }
          }

          Rectangle {
            x: Math.round(parent.width * 0.24)
            y: Math.round(parent.height * 0.16)
            width: Math.max(2, Math.round(parent.width * 0.26))
            height: width
            radius: width / 2
            color: Util.alpha(Qt.lighter(root.phaseColor, 1.9), 0.75)
          }
        }

        // Speaking: an uneven beat, like stressed and unstressed syllables.
        SequentialAnimation {
          id: beating
          running: root.animate && root.phase === "speaking"
          loops: Animation.Infinite
          onRunningChanged: if (!running) orb.beat = 0.0
          NumberAnimation { target: orb; property: "beat"; to: 1.0; duration: Style.duration(130); easing.type: Easing.OutCubic }
          NumberAnimation { target: orb; property: "beat"; to: 0.3; duration: Style.duration(170); easing.type: Easing.OutCubic }
          NumberAnimation { target: orb; property: "beat"; to: 0.75; duration: Style.duration(120); easing.type: Easing.OutCubic }
          NumberAnimation { target: orb; property: "beat"; to: 0.0; duration: Style.duration(240); easing.type: Easing.OutCubic }
          NumberAnimation { target: orb; property: "beat"; to: 0.55; duration: Style.duration(140); easing.type: Easing.OutCubic }
          NumberAnimation { target: orb; property: "beat"; to: 0.1; duration: Style.duration(200); easing.type: Easing.OutCubic }
        }
      }

      // ── One word ─────────────────────────────────────────────────────────
      Text {
        id: phaseLabel
        textFormat: Text.PlainText
        x: orb.x + orb.width + root.gap
        y: Math.round(orb.y + (orb.height - height) / 2)
        text: root.label
        font.family: Style.font.family
        font.pixelSize: Style.font.body
        font.bold: true
        color: root.ink
      }

      // ── Background tasks ─────────────────────────────────────────────────
      Rectangle {
        id: taskChip
        x: phaseLabel.x + phaseLabel.implicitWidth + Style.space(8)
        y: Math.round(orb.y + (orb.height - height) / 2)
        width: chipRow.implicitWidth + Style.space(14)
        height: Style.space(20)
        radius: height / 2
        color: Util.alpha(Commons.Color.accent, 0.16)
        border.width: 1
        border.color: Util.alpha(Commons.Color.accent, 0.42)
        opacity: root.bgTasks > 0 ? 1 : 0
        scale: root.bgTasks > 0 ? 1.0 : 0.96

        Behavior on opacity {
          NumberAnimation {
            duration: root.bgTasks > 0 ? Style.duration(180) : Style.duration(90)
            easing.type: Easing.OutCubic
          }
        }

        Behavior on scale {
          NumberAnimation {
            duration: Style.duration(180)
            easing.type: Easing.Bezier
            easing.bezierCurve: Style.easeOut
          }
        }

        Row {
          id: chipRow
          anchors.centerIn: parent
          spacing: Style.space(5)

          Rectangle {
            width: Style.space(5)
            height: width
            radius: width / 2
            anchors.verticalCenter: parent.verticalCenter
            color: Commons.Color.accent

            SequentialAnimation on opacity {
              running: root.animate && root.bgTasks > 0
              loops: Animation.Infinite
              NumberAnimation { to: 0.3; duration: Style.duration(600); easing.type: Easing.InOutSine }
              NumberAnimation { to: 1.0; duration: Style.duration(600); easing.type: Easing.InOutSine }
            }
          }

          Text {
            textFormat: Text.PlainText
            anchors.verticalCenter: parent.verticalCenter
            // Keeps its last wording while the chip fades out.
            property string shown: ""
            readonly property string wanted: root.taskTag
            onWantedChanged: if (wanted !== "") shown = wanted
            Component.onCompleted: shown = wanted
            text: shown
            font.family: Style.font.family
            font.pixelSize: Style.font.caption
            font.bold: true
            color: Commons.Color.accent
          }
        }
      }

      Rectangle {
        id: stopButton
        x: card.width - card.borderRight - root.pad - width
        y: Math.round(orb.y + (orb.height - height) / 2)
        width: root.stopSize
        height: root.stopSize
        radius: width / 2
        color: stopMouse.containsMouse ? Util.alpha(root.ink, 0.16) : Util.alpha(root.ink, 0.05)

        Text {
          textFormat: Text.PlainText
          anchors.centerIn: parent
          text: "×"
          font.family: Style.font.family
          font.pixelSize: Style.font.title
          color: stopMouse.containsMouse ? root.ink : Util.alpha(root.ink, 0.55)
        }

        MouseArea {
          id: stopMouse
          anchors.fill: parent
          hoverEnabled: true
          cursorShape: Qt.PointingHandCursor
          onClicked: Quickshell.execDetached(["omarchy-voice", "stop"])
        }
      }

      // ── Words ────────────────────────────────────────────────────────────
      // Laid out at its final width from the start; the capsule's clip
      // reveals it as the glass grows.
      Text {
        id: captionText
        textFormat: Text.PlainText
        x: card.innerLeft + Style.space(8)
        y: orb.y + orb.height + Style.space(8)
        width: card.captionWidth
        wrapMode: Text.Wrap
        maximumLineCount: 3
        elide: Text.ElideRight
        text: root.caption
        font.family: Style.font.family
        font.pixelSize: Style.font.body
        color: root.captionIsReply ? root.ink : Util.alpha(root.ink, 0.74)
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
