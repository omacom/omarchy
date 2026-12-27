import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Left click toggles Stay Awake until turned off. Right click opens a menu
// that keeps the machine awake for a while, or until a time of day, and the
// bar shows the time left while one runs.
BarIndicator {
  id: root

  readonly property var idleService: bar?.shell?.firstPartyServiceFor("omarchy.idle")
  readonly property var presetMinutes: [15, 30, 60, 120, 240]
  readonly property int customStepMinutes: 15

  readonly property real stayAwakeUntil: idleService && idleService.stayAwakeUntil > 0 ? idleService.stayAwakeUntil : 0
  readonly property bool timed: active && stayAwakeUntil > 0
  property real nowMs: Date.now()
  readonly property int minutesLeft: timed ? Math.max(0, Math.ceil((stayAwakeUntil * 1000 - nowMs) / 60000)) : 0
  property bool menuOpen: false
  // What the menu shows. It follows Stay Awake only while the menu is open,
  // so a choice made in it doesn't change the menu as it fades out.
  property bool menuActive: false
  property bool menuTimed: false
  property string menuStatus: ""
  property real customEndMs: 0
  readonly property var timeLocale: Qt.locale(I18n.formatLocale)

  active: idleService ? idleService.stayAwake : false
  // A mug without a saucer, which drew a line under the cup.
  activeText: ""
  inactiveText: ""
  activeTooltipText: timed ? I18n.t("bar.stayAwakeTimedTooltip").arg(untilText(stayAwakeUntil * 1000)) : I18n.t("bar.allowIdleLock")
  inactiveTooltipText: I18n.t("bar.stayAwake")
  // The time left sits beside the cup on a horizontal bar; a vertical one
  // has no room for it.
  labelText: timed && !vertical ? leftText(minutesLeft) : ""
  fixedWidth: vertical ? -1 : Style.bar.statusSlot + labelExtent

  // Counted from when the end time was set, not from when the bar was built.
  onStayAwakeUntilChanged: nowMs = Date.now()

  function toggle() {
    if (root.idleService) root.idleService.setIdleEnabled(root.active)
  }

  function close() { root.menuOpen = false }

  function openMenu() {
    root.nowMs = Date.now()
    var step = root.customStepMinutes * 60000
    var base = root.timed && root.stayAwakeUntil * 1000 > root.nowMs ? root.stayAwakeUntil * 1000 : root.nowMs + 2 * 3600000
    root.customEndMs = Math.ceil(base / step) * step
    root.menuOpen = true
  }

  // Never into the past, nor more than a day out.
  function stepCustomEnd(direction) {
    var next = root.customEndMs + (direction < 0 ? -1 : 1) * root.customStepMinutes * 60000
    var now = Date.now()
    if (next > now && next <= now + 24 * 3600000) root.customEndMs = next
  }

  // Each choice closes the menu first, so what it shows stays put while it
  // fades out.
  function stayAwakeFor(minutes) {
    root.close()
    if (root.idleService && typeof root.idleService.stayAwakeFor === "function") root.idleService.stayAwakeFor(minutes)
  }

  function stayAwakeUntilEnd() {
    root.close()
    if (root.idleService && typeof root.idleService.stayAwakeUntilTime === "function")
      root.idleService.stayAwakeUntilTime(Math.floor(root.customEndMs / 1000))
  }

  function stayAwakeUntilOff() {
    root.close()
    if (root.idleService) root.idleService.setIdleEnabled(false)
  }

  function turnOff() {
    root.close()
    if (root.idleService) root.idleService.setIdleEnabled(true)
  }

  function leftText(minutes) {
    if (minutes < 60) return I18n.t("bar.stayAwakeMinutesLeft").arg(I18n.formatNumber(minutes))
    var hours = Math.floor(minutes / 60)
    var rest = minutes % 60
    if (rest === 0) return I18n.t("bar.stayAwakeHoursLeft").arg(I18n.formatNumber(hours))
    return I18n.t("bar.stayAwakeHoursMinutesLeft").arg(I18n.formatNumber(hours)).arg((rest < 10 ? I18n.formatNumber(0) : "") + I18n.formatNumber(rest))
  }

  function presetText(minutes) {
    if (minutes < 60) return I18n.tn("bar.stayAwakeForMinutes", minutes).arg(I18n.formatNumber(minutes))
    return I18n.tn("bar.stayAwakeForHours", minutes / 60).arg(I18n.formatNumber(minutes / 60))
  }

  // Qt puts a narrow no-break space before AM/PM, which the bar font lacks;
  // the fallback font's taller line would lift the text off its row.
  function clockText(ms) {
    return new Date(ms).toLocaleTimeString(root.timeLocale, Locale.ShortFormat).replace(/\u202f/g, " ")
  }

  function untilText(ms) {
    var end = new Date(ms)
    var today = new Date(root.nowMs)
    var sameDay = end.getFullYear() === today.getFullYear() && end.getMonth() === today.getMonth() && end.getDate() === today.getDate()
    return (sameDay ? I18n.t("bar.stayAwakeUntil") : I18n.t("bar.stayAwakeUntilTomorrow")).arg(root.clockText(ms))
  }

  onPressed: function(button) {
    if (button === Qt.RightButton || button === Qt.MiddleButton) {
      if (root.menuOpen) root.close()
      else root.openMenu()
    } else {
      root.toggle()
    }
  }

  // Keeps the time left current, only while there is one to show.
  Binding {
    target: root
    property: "menuActive"
    value: root.active
    when: root.menuOpen
    restoreMode: Binding.RestoreNone
  }

  Binding {
    target: root
    property: "menuTimed"
    value: root.timed
    when: root.menuOpen
    restoreMode: Binding.RestoreNone
  }

  Binding {
    target: root
    property: "menuStatus"
    value: root.timed ? I18n.t("bar.stayAwakeTimed").arg(root.untilText(root.stayAwakeUntil * 1000)).arg(root.leftText(root.minutesLeft))
      : (root.active ? I18n.t("bar.stayAwakeOn") : I18n.t("bar.stayAwakeOff"))
    when: root.menuOpen
    restoreMode: Binding.RestoreNone
  }

  Timer {
    interval: 15000
    repeat: true
    running: root.timed || root.menuOpen
    onTriggered: root.nowMs = Date.now()
  }

  PopupCard {
    id: menu
    anchorItem: root
    bar: root.bar
    owner: root
    open: root.menuOpen
    // Wide enough for the status line, and for the custom end time beside its
    // buttons, which a long time ("Until Tomorrow 11:45 PM") or a longer
    // language would otherwise run into.
    contentWidth: menu.fittedContentWidth(Math.max(Style.space(250), statusText.implicitWidth, customRow.contentWidth + stepper.width + Style.space(8)))
    contentHeight: menu.fittedContentHeight(menuColumn.implicitHeight)

    Column {
      id: menuColumn
      width: parent.width

      Text {
        width: parent.width
        leftPadding: Style.spacing.controlPaddingX
        rightPadding: Style.spacing.controlPaddingX
        wrapMode: Text.Wrap
        textFormat: Text.PlainText
        text: I18n.t("bar.stayAwake")
        color: Commons.Color.popups.text
        font.family: Style.font.family
        font.pixelSize: Style.font.subtitle
        font.bold: true
      }

      Text {
        id: statusText
        width: parent.width
        leftPadding: Style.spacing.controlPaddingX
        rightPadding: Style.spacing.controlPaddingX
        bottomPadding: Style.space(6)
        wrapMode: Text.Wrap
        textFormat: Text.PlainText
        text: root.menuStatus
        color: Commons.Color.popups.text
        opacity: 0.7
        font.family: Style.font.family
        font.pixelSize: Style.font.body
      }

      Repeater {
        model: root.presetMinutes

        PopupMenuRow {
          required property int modelData
          text: root.presetText(modelData)
          onTriggered: root.stayAwakeFor(modelData)
        }
      }

      // A time of day, moved a quarter hour at a time by the buttons or the
      // wheel; clicking the time starts it.
      PopupMenuRow {
        id: customRow
        text: root.untilText(root.customEndMs)
        onTriggered: root.stayAwakeUntilEnd()

        WheelHandler {
          onWheel: function(event) { root.stepCustomEnd(event.angleDelta.y > 0 ? 1 : -1) }
        }

        Row {
          id: stepper
          anchors.right: parent.right
          anchors.rightMargin: Style.space(4)
          anchors.verticalCenter: parent.verticalCenter
          spacing: Style.space(2)

          Button {
            text: "−"
            tooltipText: I18n.t("bar.stayAwakeEarlier")
            onClicked: root.stepCustomEnd(-1)
          }

          Button {
            text: "+"
            tooltipText: I18n.t("bar.stayAwakeLater")
            onClicked: root.stepCustomEnd(1)
          }
        }
      }

      PopupMenuRow {
        text: I18n.t("bar.stayAwakeUntilOff")
        checked: root.menuActive && !root.menuTimed
        onTriggered: root.stayAwakeUntilOff()
      }

      PopupMenuRow {
        visible: root.menuActive
        text: I18n.t("bar.stayAwakeTurnOff")
        onTriggered: root.turnOff()
      }
    }
  }
}
