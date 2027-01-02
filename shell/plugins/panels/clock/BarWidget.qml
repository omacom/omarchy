import QtQuick
import Quickshell.Io
import Quickshell.Networking
import qs.Commons
import qs.Ui
import "Model.js" as Model

// Date/time label for the bar, and the host for the calendar popup.
//
// Left click reveals the calendar — asking "what is the date?" is what a
// click on a clock means — right click walks the common label formats, and
// middle click opens the timezone picker.
BarWidget {
  id: root
  moduleName: "omarchy.clock"

  readonly property var analogFaces: ["outline", "silhouette", "mundaine-outline", "mundaine-solid", "beadwork", "wanderer", "pinhole"]
  readonly property string configuredFace: setting("face", "outline")
  readonly property string face: analogFaces.includes(configuredFace) ? configuredFace : "outline"
  readonly property bool analog: setting("mode", "digital") === "analog"

  property date displayDate: clock.date

  readonly property string configuredFormat: vertical
    ? setting("verticalFormat", "HH\n—\nmm")
    : setting("format", "dddd HH:mm")
  readonly property string configuredAltFormat: vertical
    ? setting("verticalFormatAlt", "dd\nMMM\n'W'ww\n''yy")
    : setting("formatAlt", "d MMMM 'W'ww yyyy")

  readonly property var formatRing: Model.clockFormatRing(configuredFormat, configuredAltFormat, Model.clockFormats(vertical))

  // What the bar shows is what shell.json stores, so a cycled format is the
  // format from then on rather than something that reverts on restart.
  readonly property string activeFormat: configuredFormat

  // A seconds label needs the clock to tick sixty times as often, and a
  // repaint a second is a price only the formats that print seconds pay.
  readonly property bool showsSeconds: !analog && Model.clockNeedsSeconds(activeFormat)
  readonly property string displayText: formatted(displayDate)
  readonly property var verticalLines: displayText.split("\n")

  function refresh() {
    displayDate = new Date()
    if (panelLoader.item && panelLoader.item.refresh) panelLoader.item.refresh()
  }

  // The timer stops during suspend, so after a wake the label kept the time
  // from before it for up to a minute. Resyncing re-reads the time and arms
  // its next tick from now, and onDateChanged below puts the result on the
  // label. Unlike refresh() this leaves a month the user is browsing in the
  // calendar where it is.
  function resync() {
    clock.resync()
    if (panelLoader.item && panelLoader.item.resync) panelLoader.item.resync()
  }

  function cycleFormat() {
    if (analog) {
      saveSetting("face", analogFaces[(analogFaces.indexOf(face) + 1) % analogFaces.length])
      return
    }

    var current = String(configuredFormat)
    var next = Model.nextClockFormat(formatRing, current)
    if (next === "" || next === current) return

    saveSetting(vertical ? "verticalFormat" : "format", next)
  }

  function saveSetting(name, value) {
    var entry = { id: root.moduleName }
    for (var key in root.settings) if (key !== "id") entry[key] = root.settings[key]
    entry[name] = value

    // Applied locally first so the label changes on the click itself; the
    // shell.json write comes back through the bar as the same value.
    root.settings = entry
    if (root.bar && root.bar.shell && typeof root.bar.shell.updateEntryInline === "function")
      root.bar.shell.updateEntryInline(root.moduleName, entry)
  }

  // Day and month names follow the Omarchy language, not the system locale,
  // which only catches up at the next login.
  readonly property var formatLocale: Qt.locale(I18n.formatLocale)

  // The ISO week goes in as a literal, so its digits are localized here the
  // way Qt localizes the rest of the format.
  function formatted(date) {
    var week = Model.isoWeekLiteral(date.getFullYear(), date.getMonth(), date.getDate())
    week = week.split("").map(function(digit) { return I18n.formatNumber(digit) }).join("")
    return date.toLocaleString(root.formatLocale, activeFormat.replace(/ww/g, week))
  }

  // ---- Calendar popup. Shape contract for shell.summon/hide/toggle
  //      routing: Bar.findPanelWidget requires open/close/opened on the
  //      bar-widget root.
  readonly property bool opened: panelLoader.item ? panelLoader.item.opened === true : false

  function open() {
    if (panelLoader.item) panelLoader.item.open()
  }

  function close() {
    if (panelLoader.item) panelLoader.item.close()
  }

  function togglePanel() {
    if (panelLoader.item) panelLoader.item.toggle()
  }

  function toggleWeekStart() {
    if (panelLoader.item) panelLoader.item.toggleWeekStart()
  }

  // The clock fills more slot than it paints a mark for, at both
  // orientations: horizontally it is a text label in a padded slot, so the
  // dot takes the label width; vertically it is a stack of icon-sized lines,
  // so the dot takes one line — the same mark every icon widget gets, rather
  // than a rule running the height of the whole stack.
  readonly property real openPanelIndicatorWidth: !analog && button.item ? button.item.labelWidth : 0
  readonly property real openPanelIndicatorHeight: analog ? 0 : Math.max(Style.space(10), Math.round(Style.bar.iconSlot * 0.55))

  // Forwarded so this widget can stand in for the panel as the bar's popout
  // identity: Bar.requestPopout prefers closeForPopoutSwitch over close, and
  // KeyboardPanel reads popoutSwitchClosing back off its owner.
  readonly property bool popoutSwitchClosing: panelLoader.item ? panelLoader.item.popoutSwitchClosing === true : false

  function closeForPopoutSwitch() {
    if (panelLoader.item) panelLoader.item.closeForPopoutSwitch()
  }

  function injectPanel() {
    var target = panelLoader.item
    if (!target) return
    if ("bar" in target) target.bar = root.bar
    if ("settings" in target) target.settings = root.settings
    if ("anchorItem" in target) target.anchorItem = button
    if ("hostWidget" in target) target.hostWidget = root
  }

  implicitWidth: button.item ? button.item.implicitWidth : 0
  implicitHeight: button.item ? button.item.implicitHeight : 0

  onBarChanged: injectPanel()
  onSettingsChanged: injectPanel()

  WallClock {
    id: clock
    step: root.showsSeconds ? 1000 : 60000
    onDateChanged: root.displayDate = date
  }

  Loader {
    id: panelLoader
    active: true
    source: Qt.resolvedUrl("Panel.qml")
    visible: false
    onLoaded: {
      root.injectPanel()
      Qt.callLater(root.injectPanel)
    }
  }

  // Check once after the network settles, including a wake that kept its
  // connection. Only the clock that owns IPC checks on multi-monitor setups.
  readonly property string onlineDevices: Networking.connectivity === NetworkConnectivity.Full
    ? Networking.devices.values.filter(device => device.connected).map(device => device.name).join(",")
    : ""
  onOnlineDevicesChanged: timezoneDelay.restart()

  Timer {
    id: timezoneDelay
    interval: 5000
    running: true
    onTriggered: if (clockIpc.enabled && root.onlineDevices) timezoneCheck.running = true
  }

  Process {
    id: timezoneCheck
    command: ["omarchy-network-suggest-timezone"]
  }

  ShellIpc {
    id: clockIpc
    target: "omarchy.clock"

    function refresh(): void {
      ClockSync.resync()
      root.broadcast("refresh")
    }
    function resync(): void {
      ClockSync.resync()
      timezoneDelay.restart()
    }
    function cycleFormat(): void { root.cycleFormat() }
    function toggleWeekStart(): void { root.toggleWeekStart() }
    function open(): void { root.open() }
    function close(): void { root.close() }
    function show(): void { root.open() }
    function hide(): void { root.close() }
    function toggle(): void { root.togglePanel() }
  }

  function press(b) {
    if (b === Qt.RightButton) cycleFormat()
    else if (b === Qt.MiddleButton) { if (bar) bar.run("omarchy-menu-timezone") }
    else togglePanel()
  }

  Loader {
    id: button
    anchors.fill: parent
    sourceComponent: root.analog ? analogButton : textButton
  }

  Component {
    id: analogButton

    BarIconButton {
      id: icon
      bar: root.bar
      slotSize: Style.bar.statusSlot
      tooltipText: root.displayDate.toLocaleTimeString(root.formatLocale,
        /AP|ap/.test(root.configuredFormat) ? "h:mm AP" : /H/.test(root.configuredFormat) ? "HH:mm" : Locale.ShortFormat)
      onTooltipTextChanged: if (tooltipHovered && bar) bar.showTooltip(icon, tooltipText)
      Accessible.role: Accessible.Button
      Accessible.name: I18n.t("clock.accessibleTime", "Clock, %1").arg(tooltipText)
      Accessible.description: I18n.t("clock.toggleFormat")
      iconComponent: AnalogFace {
        face: root.face
        time: root.displayDate
        ink: icon.foreground
      }
      onPressed: b => root.press(b)
    }
  }

  Component {
    id: textButton

    WidgetButton {
      id: digitalButton
      bar: root.bar
      text: root.vertical ? "" : root.displayText
      labelVisible: !root.vertical
      hasVisualContent: root.vertical ? root.verticalLines.length > 0 : text !== ""
      fixedHeight: root.vertical ? root.verticalLines.length * Style.bar.iconSlot : -1
      horizontalMargin: 8.75
      verticalPadding: 8.75
      tooltipText: I18n.t("clock.toggleFormat")
      // The clock is text to read, not an icon to press, so a click never
      // shrinks it; the format it cycles to, or the panel it opens, is feedback.
      pressFeedbackButtons: Qt.NoButton

      onPressed: b => root.press(b)

      Column {
        visible: root.vertical
        anchors.fill: parent

        Repeater {
          model: root.verticalLines

          OpticalGlyph {
            required property string modelData
            width: digitalButton.width
            height: Style.bar.iconSlot
            text: modelData
            fontFamily: digitalButton.fontFamily
            fontSize: modelData.length > 3
              ? digitalButton.fontSize * 0.9
              : digitalButton.fontSize
            color: digitalButton.foreground
          }
        }
      }
    }
  }
}
