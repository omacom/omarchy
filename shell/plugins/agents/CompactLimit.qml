import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// One line per limit window: title, meter, percentage, and reset. A
// model-scoped allowance on the same clock ("Fable" on Weekly) is a marker
// on this row's meter, named in the row's tooltip.
Item {
  id: compact
  required property var panel
  property var window: null
  // The agent's note, shown in the time-left slot when there's none.
  property var note: null
  // The age of numbers kept past a failed check is shown only on hover.
  property bool stale: false
  property real fetchedAt: 0
  readonly property var scoped: window && window.scoped ? window.scoped : []
  readonly property bool alarming: window && window.percent >= 0.9
  readonly property real resetMs: panel.resetMsFor(window)
  implicitHeight: Math.max(compactTitle.implicitHeight, compactValue.implicitHeight)

  HoverHandler { id: compactHover }

  PanelToolTip {
    visible: compactHover.hovered && !!compact.window
    text: {
      var lines = []
      if (compact.window) {
        var windowName = compact.panel.windowDisplayTitle(compact.window.title)
        var used = Commons.I18n.formatNumber(Math.round(compact.window.percent * 100))
        lines.push(compact.resetMs > 0
          ? Commons.I18n.t("agents.windowUsedResets").arg(windowName).arg(used).arg(compact.panel.formatDuration(compact.resetMs))
          : Commons.I18n.t("agents.windowUsed").arg(windowName).arg(used))
      }
      if (compact.stale)
        lines.push(compact.fetchedAt > 0 && compact.panel.nowMs - compact.fetchedAt > 60000
          ? Commons.I18n.t("agents.lastUpdatedAgo").arg(compact.panel.formatDuration(compact.panel.nowMs - compact.fetchedAt))
          : compact.fetchedAt > 0 ? Commons.I18n.t("agents.lastUpdatedJustNow") : Commons.I18n.t("agents.lastUpdatedUnknown"))
      for (var i = 0; i < compact.scoped.length; i++)
        lines.push(compact.panel.scopedAllowanceText(compact.scoped[i], compact.window ? compact.window.title : ""))
      return lines.join("\n")
    }
  }

  Text {
    id: compactTitle
    textFormat: Text.PlainText
    width: parent.width * compact.panel.labelColumnRatio
    anchors.verticalCenter: parent.verticalCenter
    text: compact.window ? compact.panel.windowDisplayTitle(compact.window.title) : ""
    color: compact.panel.foreground
    font.family: compact.panel.fontFamily
    font.pixelSize: Style.font.bodySmall
    elide: Text.ElideRight
  }

  Meter {
    panel: compact.panel
    anchors.left: compactTitle.right
    anchors.right: compactValue.left
    anchors.rightMargin: Style.space(20)
    anchors.verticalCenter: parent.verticalCenter
    value: compact.window ? compact.window.percent : -1
    alarming: compact.alarming
    markers: compact.scoped
  }

  // Sized to the widest time left ("19h 40m"), so every meter ends in the
  // same place.
  TextMetrics {
    id: compactValueMetrics
    font.family: compact.panel.fontFamily
    font.pixelSize: Style.font.bodySmall
    text: "00h 00m"
  }

  // How long until the window resets. The meter says how full it is; the
  // exact percentage is in the row's tooltip.
  Text {
    id: compactValue
    width: Math.ceil(compactValueMetrics.advanceWidth)
    anchors.right: parent.right
    anchors.verticalCenter: parent.verticalCenter
    textFormat: Text.PlainText
    horizontalAlignment: Text.AlignRight
    text: compact.resetMs > 0 ? compact.panel.formatDuration(compact.resetMs) : ""
    color: compact.panel.dim
    font.family: compact.panel.fontFamily
    font.pixelSize: Style.font.bodySmall
  }

  UsageNote {
    panel: compact.panel
    anchors.right: parent.right
    anchors.verticalCenter: parent.verticalCenter
    visible: !!compact.note && compact.resetMs <= 0 && message !== ""
    record: compact.note
  }
}
