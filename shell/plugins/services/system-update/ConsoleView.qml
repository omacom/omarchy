import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Non-mirrored live monospace transcript viewer for the Console tab.
// Read-only by design: interactive terminal work pops out via `t` to the real
// tmux-backed PTY so cursor control, gum TUIs, and sudo echo suppression stay
// native.
Item {
  id: root

  property var lines: []
  property bool followTail: true
  property bool running: false
  property bool hasRun: false
  property string statusWhisper: ""
  property string fontFamily: Style.font.family

  signal followChanged(bool following)

  readonly property color dim: Qt.darker(Commons.Color.foreground, 1.4)

  function lineColor(kind) {
    if (kind === "error") return Commons.Color.urgent
    if (kind === "warning") return Commons.Color.warning
    if (kind === "heading") return Commons.Color.accent
    if (kind === "step") return Commons.Color.foreground
    return Util.alpha(Commons.Color.foreground, 0.88)
  }

  function scrollByLines(delta) {
    if (listView.count === 0) return
    var lineStep = Math.max(Style.space(16), Style.font.bodySmall + Style.space(5))
    var maxY = Math.max(0, listView.contentHeight - listView.height)
    var nextY = Math.max(0, Math.min(maxY, listView.contentY + delta * lineStep))
    listView.contentY = nextY
    var atBottom = nextY >= maxY - Style.space(6)
    if (delta < 0 && root.followTail) {
      root.followTail = false
      root.followChanged(false)
    } else if (atBottom && !root.followTail) {
      root.followTail = true
      root.followChanged(true)
    }
  }

  function scrollHalfPage(direction) {
    var half = Math.max(4, Math.floor(listView.height / Math.max(1, Style.font.bodySmall + Style.space(5)) / 2))
    scrollByLines(direction * half)
  }

  function jumpTop() {
    listView.contentY = 0
    if (root.followTail) {
      root.followTail = false
      root.followChanged(false)
    }
  }

  function jumpBottom() {
    root.followTail = true
    root.followChanged(true)
    Qt.callLater(function() {
      if (listView.count > 0) listView.positionViewAtEnd()
    })
  }

  onLinesChanged: {
    if (followTail && listView.count > 0) {
      Qt.callLater(function() {
        if (root.followTail && listView.count > 0) listView.positionViewAtEnd()
      })
    }
  }

  // Terminal output is never mirrored in RTL locales.
  LayoutMirroring.enabled: false
  LayoutMirroring.childrenInherit: true

  BorderSurface {
    anchors.fill: parent
    color: Util.alpha(Commons.Color.background, 0.55)
    borderSpec: Border.controlSpec("normal", Commons.Color.foreground, Commons.Color.accent)
    radius: Style.cornerRadius

    Item {
      anchors.fill: parent
      anchors.margins: Style.spacing.md

      // Subtle top status bar inside the console frame.
      Row {
        id: consoleMeta
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        spacing: Style.spacing.md

        Text {
          textFormat: Text.PlainText
          text: root.followTail
            ? Commons.I18n.t("update.consoleFollowing")
            : Commons.I18n.t("update.consolePaused")
          color: root.followTail ? Commons.Color.accent : Commons.Color.warning
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
          font.bold: true
          font.letterSpacing: 1.0
        }

        Text {
          visible: root.statusWhisper !== ""
          textFormat: Text.PlainText
          text: "\u00b7  " + root.statusWhisper
          color: Commons.Color.warning
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
          elide: Text.ElideRight
          width: Math.max(0, consoleMeta.width - Style.space(180))
        }
      }

      ListView {
        id: listView
        anchors.top: consoleMeta.bottom
        anchors.topMargin: Style.spacing.sm
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        clip: true
        model: root.lines
        boundsBehavior: Flickable.StopAtBounds
        spacing: Style.space(2)

        onMovementStarted: {
          if (root.followTail) {
            root.followTail = false
            root.followChanged(false)
          }
        }
        onMovementEnded: {
          var maxY = Math.max(0, contentHeight - height)
          if (contentY >= maxY - Style.space(8) && !root.followTail) {
            root.followTail = true
            root.followChanged(true)
          }
        }

        delegate: Text {
          required property var modelData
          width: listView.width
          textFormat: Text.PlainText
          text: modelData && modelData.text !== undefined ? modelData.text : ""
          color: root.lineColor(modelData ? modelData.kind : "normal")
          font.family: root.fontFamily
          font.pixelSize: Style.font.bodySmall
          font.bold: modelData && modelData.kind === "heading"
          wrapMode: Text.WrapAtWordBoundaryOrAnywhere
        }

        WheelScroll {
          flickable: listView
          onScrolled: function(delta) {
            var maxY = Math.max(0, listView.contentHeight - listView.height)
            var atBottom = listView.contentY >= maxY - Style.space(8)
            if (delta > 0 && root.followTail) {
              root.followTail = false
              root.followChanged(false)
            } else if (delta < 0 && atBottom && !root.followTail) {
              root.followTail = true
              root.followChanged(true)
            }
          }
        }
      }

      Text {
        visible: root.lines.length === 0
        anchors.centerIn: parent
        textFormat: Text.PlainText
        text: root.hasRun
          ? Commons.I18n.t("update.consoleEmpty")
          : Commons.I18n.t("update.consoleIdle")
        color: root.dim
        font.family: root.fontFamily
        font.pixelSize: Style.font.body
        wrapMode: Text.WordWrap
        horizontalAlignment: Text.AlignHCenter
        width: Math.min(implicitWidth, parent.width - Style.space(48))
      }
    }
  }
}
