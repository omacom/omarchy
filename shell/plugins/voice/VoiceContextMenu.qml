import QtQuick
import Quickshell
import qs.Commons as Commons
import qs.Ui

BorderSurface {
  id: menu

  required property var hud

  readonly property real maxRowWidth: Math.max(
    subtitlesRow.contentWidth,
    muteRow.contentWidth,
    historyRow.contentWidth,
    matchRow.contentWidth,
    openRow.contentWidth,
    stopRow.contentWidth
  )

  visible: hud.menuOpen && hud.confirmation === ""
  z: 4
  width: Math.max(Commons.Style.space(220), Math.ceil(maxRowWidth) + Commons.Style.space(12)) + contentLeftInset + contentRightInset
  height: menuCol.implicitHeight + contentTopInset + contentBottomInset
  anchors { right: parent.right; rightMargin: hud.barAt("right") + Commons.Style.gapsOut }
  y: Math.max(hud.barAt("top") + Commons.Style.gapsOut, parent.height - hud.barAt("bottom") - height - Commons.Style.space(128))
  radius: Commons.Style.cornerRadius
  color: Commons.Color.popups.background
  fillGradient: Commons.Color.popups.backgroundGradient
  texture: Commons.Border.texture("popups")
  shadowSection: "popups"
  borderSpec: Commons.Border.surfaceSpec("popups", "border", Commons.Color.popups.border, Commons.Style.normalBorderWidth)
  padding: Commons.Style.spacing.sm
  LayoutMirroring.enabled: Commons.I18n.rightToLeft
  LayoutMirroring.childrenInherit: true

  Column {
    id: menuCol
    x: menu.contentLeftInset
    y: menu.contentTopInset
    width: menu.width - menu.contentLeftInset - menu.contentRightInset
    spacing: Commons.Style.space(2)

    PopupMenuRow {
      id: subtitlesRow
      text: Commons.I18n.t("voice.subtitles")
      checked: hud.configSubtitles
      onTriggered: {
        var next = !hud.configSubtitles
        hud.configSubtitles = next
        Quickshell.execDetached(["omarchy-voice", "subtitles", next ? "on" : "off"])
        hud.menuOpen = false
      }
    }

    PopupMenuRow {
      id: muteRow
      text: Commons.I18n.t("voice.mute")
      checked: hud.muted
      onTriggered: {
        var next = !hud.muted
        hud.configMuted = next
        hud.stateMuted = next
        Quickshell.execDetached(["omarchy-voice", "mute", next ? "on" : "off"])
        hud.menuOpen = false
      }
    }

    PopupMenuRow {
      id: historyRow
      text: Commons.I18n.t("voice.history")
      checked: hud.historyOpen
      onTriggered: hud.toggleHistory()
    }

    PopupMenuRow {
      id: matchRow
      visible: hud.voiceMatch !== ""
      text: Commons.I18n.t("voice.voiceMatch")
      checked: hud.voiceMatch === "ready" && hud.speakers.enabled && hud.speakers.list.some(speaker => speaker.enabled)
      onTriggered: hud.toggleSpeakers()
    }

    Rectangle {
      width: parent.width
      height: Math.max(1, Commons.Style.spacing.hairline)
      color: Commons.Util.alpha(Commons.Color.popups.border, 0.5)
    }

    PopupMenuRow {
      id: openRow
      text: Commons.I18n.t("voice.openTerminal")
      onTriggered: {
        hud.closePopups()
        Quickshell.execDetached(["omarchy-voice", "open"])
      }
    }

    PopupMenuRow {
      id: stopRow
      text: Commons.I18n.t("voice.stop")
      onTriggered: {
        hud.closePopups()
        Quickshell.execDetached(["omarchy-voice", "stop"])
      }
    }
  }
}
