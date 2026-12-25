import QtQuick
import QtQuick.Shapes
import qs.Commons
import qs.Commons as Commons

// A big fingerprint on a dark scrim with finger context above and status
// below. It arrives as a scratchy transmission, then lights up in 2D ridge
// zones from the core outward across the print as each touch is accepted.
Item {
  id: view

  required property var ctl

  signal closeRequested()

  // The scrim is near-black whatever the theme, so this palette is fixed.
  readonly property color onScrimDim: Qt.rgba(1, 1, 1, 0.68)
  readonly property color onScrimMuted: Qt.rgba(1, 1, 1, 0.44)
  readonly property color onScrimUrgent: "#ff6b6b"
  readonly property color tone: Commons.Color.accent

  readonly property string fingerLabel: {
    switch (ctl.finger) {
    case "right-index-finger": return Commons.I18n.t("fingerprint.fingerRightIndex")
    case "left-index-finger": return Commons.I18n.t("fingerprint.fingerLeftIndex")
    case "right-thumb": return Commons.I18n.t("fingerprint.fingerRightThumb")
    case "left-thumb": return Commons.I18n.t("fingerprint.fingerLeftThumb")
    case "right-middle-finger": return Commons.I18n.t("fingerprint.fingerRightMiddle")
    case "left-middle-finger": return Commons.I18n.t("fingerprint.fingerLeftMiddle")
    case "right-ring-finger": return Commons.I18n.t("fingerprint.fingerRightRing")
    case "left-ring-finger": return Commons.I18n.t("fingerprint.fingerLeftRing")
    case "right-little-finger": return Commons.I18n.t("fingerprint.fingerRightLittle")
    case "left-little-finger": return Commons.I18n.t("fingerprint.fingerLeftLittle")
    }
    return ""
  }

  readonly property string contextText: {
    if (ctl.phase === "full") return ""
    var parts = []
    if (fingerLabel !== "") parts.push(fingerLabel)
    var count = ctl.enrolled ? ctl.enrolled.length : 0
    if (count > 0) {
      var cap = ctl.capacity || 0
      var formattedCount = Commons.I18n.formatNumber(count, 0)
      if (cap > 0 && cap < 10)
        parts.push(Commons.I18n.t("fingerprint.enrolledOfCapacity").arg(formattedCount).arg(Commons.I18n.formatNumber(cap, 0)))
      else
        parts.push(Commons.I18n.t("fingerprint.enrolledCount").arg(formattedCount))
    }
    return parts.join(" · ")
  }

  readonly property string retryText: {
    switch (ctl.hint) {
    case "short": return Commons.I18n.t("fingerprint.retryShort")
    case "center": return Commons.I18n.t("fingerprint.retryCenter")
    case "lift": return Commons.I18n.t("fingerprint.retryLift")
    case "fast": return Commons.I18n.t("fingerprint.retryFast")
    case "nomatch": return Commons.I18n.t("fingerprint.retryNoMatch")
    case "again": return Commons.I18n.t("fingerprint.retryAgain")
    }
    return ""
  }

  readonly property string failureText: {
    switch (ctl.failure) {
    case "no-reader": return Commons.I18n.t("fingerprint.failNoReader")
    case "duplicate": return Commons.I18n.t("fingerprint.failDuplicate")
    case "full": return Commons.I18n.t("fingerprint.failFull")
    case "disconnected": return Commons.I18n.t("fingerprint.failDisconnected")
    case "enroll": return Commons.I18n.t("fingerprint.failEnroll")
    case "no-match": return Commons.I18n.t("fingerprint.failNoMatch")
    case "denied": return Commons.I18n.t("fingerprint.failDenied")
    }
    return Commons.I18n.t("fingerprint.failStopped")
  }

  readonly property string statusText: {
    var swipe = ctl.scanType === "swipe"
    var addingAnother = ctl.enrolled && ctl.enrolled.length > 0
    switch (ctl.phase) {
    case "full": return Commons.I18n.t("fingerprint.allEnrolled")
    case "setup": return Commons.I18n.t("fingerprint.preparing")
    case "enroll":
      if (retryText !== "") return retryText
      if (swipe) {
        if (ctl.stage > 0) return Commons.I18n.t("fingerprint.swipeAgain")
        return addingAnother ? Commons.I18n.t("fingerprint.swipeNew") : Commons.I18n.t("fingerprint.swipe")
      }
      if (ctl.stage > 0) return Commons.I18n.t("fingerprint.touchAgain")
      return addingAnother ? Commons.I18n.t("fingerprint.touchNew") : Commons.I18n.t("fingerprint.touch")
    case "verify":
      if (retryText !== "") return retryText
      return swipe ? Commons.I18n.t("fingerprint.verifySwipe") : Commons.I18n.t("fingerprint.verifyTouch")
    case "secure": return Commons.I18n.t("fingerprint.secure")
    case "done": return Commons.I18n.t("fingerprint.done")
    case "failed": return failureText
    }
    return ""
  }

  readonly property string stageText: {
    if (ctl.phase !== "enroll" || ctl.stages <= 0) return ""
    var shown = Math.min(ctl.stage, ctl.stages)
    return Commons.I18n.t("fingerprint.stageProgress")
      .arg(Commons.I18n.formatNumber(shown, 0))
      .arg(Commons.I18n.formatNumber(ctl.stages, 0))
  }

  readonly property string keyHintText: {
    if (ctl.phase === "failed") return Commons.I18n.t("fingerprint.hintRetryClose")
    if (ctl.phase === "full") return Commons.I18n.t("fingerprint.hintClose")
    if (ctl.busy) return Commons.I18n.t("fingerprint.hintCancel")
    return ""
  }

  // The scratchy transmission: noise is 1 at its worst and 0 when the picture
  // holds, redrawn on every frame of the timer. The panel opens on it settling,
  // flickers briefly on a missed touch, and signs off on it breaking up again
  // once a finger is registered. All are skipped with reduced motion.
  property real noise: 0
  property int frame: 0
  property bool signingOff: false

  signal signedOff()

  function transmit() {
    forceActiveFocus()
    settle()
    if (Style.duration(1) > 0) noise = 1
  }

  function settle() {
    farewell.stop()
    signingOff = false
    noise = 0
  }

  Timer {
    interval: 45
    repeat: true
    running: view.noise > 0 || view.signingOff
    onTriggered: {
      view.frame++
      if (view.signingOff) {
        view.noise = Math.min(1, view.noise + 0.06)
        if (view.noise === 1) {
          view.signingOff = false
          view.signedOff()
        }
      } else {
        view.noise = Math.max(0, view.noise - 0.045)
      }
    }
  }

  // Leaves the result up long enough to read before signing off.
  Timer {
    id: farewell
    interval: 1400
    onTriggered: {
      if (Style.duration(1) <= 0) view.signedOff()
      else view.signingOff = true
    }
  }

  Connections {
    target: view.ctl
    function onPhaseChanged() {
      if (view.ctl.phase === "done") farewell.restart()
      else farewell.stop()
      if (view.ctl.phase === "idle" || view.ctl.phase === "setup") whorl.lastProgress = 0
      else if (view.ctl.phase !== "failed") whorl.lastProgress = view.ctl.progress
    }
    function onProgressChanged() {
      if (view.ctl.phase !== "failed") whorl.lastProgress = view.ctl.progress
    }
    function onRetryCountChanged() {
      if (view.ctl.retryCount > 0 && Style.duration(1) > 0 && !view.signingOff)
        view.noise = Math.max(view.noise, 0.22)
    }
  }

  focus: true
  Keys.onEscapePressed: view.closeRequested()
  // Enter tries again after a failure. A finished run signs off by itself.
  Keys.onReturnPressed: if (view.ctl.phase === "failed") view.ctl.begin()
  Keys.onEnterPressed: if (view.ctl.phase === "failed") view.ctl.begin()

  Column {
    anchors.centerIn: parent
    spacing: Style.space(22)

    Text {
      textFormat: Text.PlainText
      anchors.horizontalCenter: parent.horizontalCenter
      width: Math.min(view.width - Style.space(48), Style.space(520))
      text: view.contextText !== "" ? view.contextText : " "
      color: view.onScrimMuted
      font.family: Style.font.family
      font.pixelSize: Style.font.body
      horizontalAlignment: Text.AlignHCenter
      elide: Text.ElideRight
    }

    Item {
      id: stage

      readonly property int bandCount: 14

      anchors.horizontalCenter: parent.horizontalCenter
      width: Style.space(264)
      height: width

      Item {
        id: whorl

        // The five continuous base ridges of the Material Design fingerprint
        // icon (Apache 2.0) on a 24-unit grid, drawn dim underneath so the full
        // silhouette stays clean with no seam overlaps.
        readonly property var baseRidges: [
          "M11.94 14.66C11.94 16.25 12.75 17.7 14.1 18.63C14.9 19.17 15.85 19.44 16.92 19.44C17.2 19.44 17.6 19.4 18.05 19.33",
          "M9.75 21.29C8.9 20.4 8.45 19.9 7.83 18.8C7.2 17.65 6.84 16.2 6.84 14.66C6.84 11.96 9.15 9.77 12 9.77C14.85 9.77 17.16 11.96 17.16 14.66",
          "M14.91 21.5C13.4 21.08 12.4 20.5 11.4 19.5C10.1 18.2 9.39 16.5 9.39 14.66C9.39 13.3 10.55 12.22 11.97 12.22C13.39 12.22 14.55 13.3 14.55 14.66C14.55 16 15.7 17.1 17.13 17.1C18.56 17.1 19.71 16 19.71 14.66C19.71 10.6 16.25 7.33 12 7.33C8.95 7.33 6.2 9.03 4.94 11.65C4.5 12.55 4.3 13.55 4.3 14.66C4.3 15.5 4.4 16.8 5 18.4",
          "M3.5 9.22C4.45 7.9 5.65 6.85 7.07 6.1C10.1 4.55 14 4.55 17 6.1C18.4 6.85 19.6 7.9 20.5 9.22",
          "M6.2 3.97C7.9 3 9.9 2.5 12.01 2.5C14.1 2.5 15.9 2.95 17.81 3.97"
        ]

        // Exact cubic Bezier subdivisions of the five ridges into 30 short
        // arcs ordered by 2D radial ring (core -> middle -> outer) and golden-
        // angle spread so each touch lights up distinct regions of the print.
        readonly property var segments: [
          { order: 0, length: 3.95, path: "M11.97 12.22C13.39 12.22 14.55 13.3 14.55 14.66" },
          { order: 1, length: 3.94, path: "M14.55 14.66C14.55 16 15.7 17.1 17.13 17.1" },
          { order: 2, length: 3.95, path: "M9.39 14.66C9.39 13.3 10.55 12.22 11.97 12.22" },
          { order: 3, length: 4.70, path: "M11.94 14.66C11.94 16.25 12.75 17.7 14.1 18.63" },
          { order: 4, length: 5.38, path: "M11.4 19.5C10.1 18.2 9.39 16.5 9.39 14.66" },
          { order: 5, length: 2.93, path: "M17.45 9.47C16.75 8.81 15.92 8.27 15 7.9" },
          { order: 6, length: 4.09, path: "M14.91 21.5C13.4 21.08 12.4 20.5 11.4 19.5" },
          { order: 7, length: 4.31, path: "M7.8 8.51C6.57 9.26 5.57 10.34 4.94 11.65" },
          { order: 8, length: 3.94, path: "M17.13 17.1C18.56 17.1 19.71 16 19.71 14.66" },
          { order: 9, length: 4.30, path: "M7.83 18.8C7.2 17.65 6.84 16.2 6.84 14.66" },
          { order: 10, length: 3.07, path: "M15 7.9C14.08 7.53 13.06 7.33 12 7.33" },
          { order: 11, length: 4.11, path: "M14.1 18.63C14.9 19.17 15.85 19.44 16.92 19.44C17.2 19.44 17.6 19.4 18.05 19.33" },
          { order: 12, length: 3.10, path: "M4.94 11.65C4.5 12.55 4.3 13.55 4.3 14.66" },
          { order: 13, length: 2.88, path: "M19.1 11.8C18.71 10.92 18.15 10.13 17.45 9.47" },
          { order: 14, length: 3.16, path: "M9.75 21.29C8.9 20.4 8.45 19.9 7.83 18.8" },
          { order: 15, length: 4.02, path: "M8.35 11.2C9.29 10.32 10.57 9.77 12 9.77" },
          { order: 16, length: 2.94, path: "M19.71 14.66C19.71 13.64 19.49 12.68 19.1 11.8" },
          { order: 17, length: 3.83, path: "M4.3 14.66C4.3 15.5 4.4 16.8 5 18.4" },
          { order: 18, length: 4.02, path: "M12 9.77C13.43 9.77 14.71 10.32 15.65 11.2" },
          { order: 19, length: 3.88, path: "M15.65 11.2C16.58 12.09 17.16 13.31 17.16 14.66" },
          { order: 20, length: 3.88, path: "M6.84 14.66C6.84 13.31 7.42 12.09 8.35 11.2" },
          { order: 21, length: 4.42, path: "M12 7.33C10.47 7.33 9.02 7.75 7.8 8.51" },
          { order: 22, length: 4.73, path: "M17 6.1C18.4 6.85 19.6 7.9 20.5 9.22" },
          { order: 23, length: 4.78, path: "M3.5 9.22C4.45 7.9 5.65 6.85 7.07 6.1" },
          { order: 24, length: 3.09, path: "M8.95 2.87C9.93 2.62 10.96 2.5 12.01 2.5" },
          { order: 25, length: 3.05, path: "M14.98 2.85C15.93 3.09 16.86 3.46 17.81 3.97" },
          { order: 26, length: 2.97, path: "M6.2 3.97C7.05 3.49 7.98 3.12 8.95 2.87" },
          { order: 27, length: 5.14, path: "M12.05 4.94C13.78 4.94 15.5 5.32 17 6.1" },
          { order: 28, length: 5.16, path: "M7.07 6.1C8.59 5.32 10.32 4.94 12.05 4.94" },
          { order: 29, length: 3.00, path: "M12.01 2.5C13.05 2.5 14.03 2.61 14.98 2.85" }
        ]

        // Freeze progress on failure instead of filling the whole print red.
        property real lastProgress: 0
        property real filled: view.ctl.phase === "failed" ? lastProgress : view.ctl.progress

        Behavior on filled {
          NumberAnimation { duration: Style.duration(260); easing.type: Easing.OutCubic }
        }

        anchors.fill: parent

        Repeater {
          model: whorl.baseRidges

          Shape {
            required property string modelData

            width: 24
            height: 24
            transform: Scale { xScale: whorl.width / 24; yScale: whorl.height / 24 }
            preferredRendererType: Shape.CurveRenderer

            ShapePath {
              strokeWidth: 1
              strokeColor: Qt.rgba(1, 1, 1, 0.18)
              fillColor: "transparent"
              capStyle: ShapePath.RoundCap
              PathSvg { path: modelData }
            }
          }
        }

        Item {
          anchors.fill: parent
          opacity: view.ctl.phase === "failed" ? 0.5 : 1
          // Composite the lit segments as one layer while dimmed so round caps
          // at segment joints never double-blend into darker dots.
          layer.enabled: opacity < 1

          Behavior on opacity {
            NumberAnimation { duration: Style.duration(220); easing.type: Easing.OutCubic }
          }

          Repeater {
            model: whorl.segments

            Shape {
              id: segment
              required property var modelData
              readonly property real share: Math.max(0, Math.min(1, whorl.filled * whorl.segments.length - modelData.order))
              readonly property real lit: share * modelData.length

              width: 24
              height: 24
              transform: Scale { xScale: whorl.width / 24; yScale: whorl.height / 24 }
              preferredRendererType: Shape.CurveRenderer

              ShapePath {
                strokeWidth: 1
                strokeColor: segment.lit > 0.01 ? view.tone : "transparent"
                fillColor: "transparent"
                capStyle: ShapePath.RoundCap
                strokeStyle: ShapePath.DashLine
                dashPattern: [Math.max(0.01, segment.lit), 1000]
                PathSvg { path: segment.modelData.path }
              }
            }
          }
        }
      }

      // The transmission: while it settles, the print is shown as bands torn
      // sideways, dropping out and coming back, under a scatter of scratches.
      Repeater {
        model: view.noise > 0 ? stage.bandCount : 0

        ShaderEffectSource {
          required property int index
          readonly property real band: stage.height / stage.bandCount

          sourceItem: whorl
          hideSource: true
          sourceRect: Qt.rect(0, index * band, stage.width, band)
          y: index * band
          width: stage.width
          height: band
          x: { const _ = view.frame; return (Math.random() - 0.5) * (Math.random() < 0.35 ? 2.4 : 0.5) * Style.space(70) * view.noise }
          opacity: { const _ = view.frame; return Math.random() < view.noise * 0.5 ? 0.15 : 1 }
        }
      }

      Repeater {
        model: view.noise > 0 ? 18 : 0

        Rectangle {
          x: { const _ = view.frame; return -Style.space(120) + Math.random() * (stage.width + Style.space(160)) }
          y: { const _ = view.frame; return Math.random() * stage.height }
          width: { const _ = view.frame; return Style.space(6) + Math.random() * Style.space(90) }
          height: Math.max(1, Style.space(1))
          color: "white"
          opacity: { const _ = view.frame; return Math.random() * 0.5 * view.noise }
        }
      }
    }

    Column {
      anchors.horizontalCenter: parent.horizontalCenter
      spacing: Style.space(8)

      Text {
        textFormat: Text.PlainText
        anchors.horizontalCenter: parent.horizontalCenter
        width: Math.min(view.width - Style.space(48), Style.space(520))
        // Hold the line's height while it is empty, so the print never shifts.
        text: view.statusText !== "" ? view.statusText : " "
        opacity: { const _ = view.frame; return view.noise > 0 && Math.random() < 0.5 ? 0.3 : 1 }
        color: view.ctl.phase === "failed" ? view.onScrimUrgent : view.onScrimDim
        font.family: Style.font.family
        font.pixelSize: Style.font.heading
        horizontalAlignment: Text.AlignHCenter
        wrapMode: Text.Wrap
      }

      Text {
        textFormat: Text.PlainText
        anchors.horizontalCenter: parent.horizontalCenter
        width: Math.min(view.width - Style.space(48), Style.space(520))
        text: view.stageText !== "" ? view.stageText : " "
        color: view.onScrimMuted
        font.family: Style.font.family
        font.pixelSize: Style.font.body
        horizontalAlignment: Text.AlignHCenter
      }

      Text {
        textFormat: Text.PlainText
        anchors.horizontalCenter: parent.horizontalCenter
        width: Math.min(view.width - Style.space(48), Style.space(520))
        text: view.keyHintText !== "" ? view.keyHintText : " "
        color: view.onScrimMuted
        font.family: Style.font.family
        font.pixelSize: Style.font.bodySmall
        horizontalAlignment: Text.AlignHCenter
      }
    }
  }
}
