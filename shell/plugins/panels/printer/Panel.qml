import QtQuick
import QtQuick.Controls
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "Model.js" as Model

// Printer status, supply levels, and the print queue. The state comes from
// this plugin's service, shared by every monitor's widget. The hero always
// shows one printer; when several are set up, pressing it opens a compact
// switcher right underneath.
Panel {
  id: root

  moduleName: "omarchy.printer"
  ipcTarget: "omarchy.printer"

  // Not named `service`: the shell assigns that name on loaded entry points.
  readonly property var printService: bar && bar.shell ? bar.shell.firstPartyServiceFor("omarchy.printer") : null
  readonly property Item panelFlick: panel.loadedContent ? panel.loadedContent.panelFlick : null

  readonly property color foreground: bar ? bar.foreground : Commons.Color.foreground
  readonly property color urgent: bar ? bar.urgent : Commons.Color.urgent
  readonly property color dim: Qt.darker(foreground, 1.4)
  readonly property string fontFamily: bar ? bar.fontFamily : Style.font.family
  readonly property bool darkPanel: {
    var bg = Commons.Color.background
    return (0.2126 * bg.r + 0.7152 * bg.g + 0.0722 * bg.b) < 0.5
  }

  // nf-md: printer, printer-off, printer-outline, file, clock, close, play,
  // cog, star-outline, chevron-down, chevron-up.
  readonly property string glyphPrinter: "\u{f042a}"
  readonly property string glyphOff: "\u{f0e5d}"
  readonly property string glyphPaused: "\u{f1786}"
  readonly property string glyphFile: "\u{f0219}"
  readonly property string glyphClock: "\u{f0150}"
  readonly property string glyphClose: "\u{f0156}"
  readonly property string glyphPlay: "\u{f040a}"
  readonly property string glyphCog: "\u{f0493}"
  readonly property string glyphStar: "\u{f04d2}"
  readonly property string glyphChevDown: "\u{f0140}"
  readonly property string glyphChevUp: "\u{f0143}"

  // On the bar only while a printer is set up, as the power widget is only
  // with a battery.
  readonly property bool present: !!printService && printService.present
  readonly property bool panelAvailable: present

  visible: panelAvailable
  implicitWidth: present ? button.implicitWidth : 0
  implicitHeight: present ? button.implicitHeight : 0
  onPresentChanged: if (!present) close()
  onPrintServiceChanged: if (printService) printService.attach(root)
  Component.onDestruction: if (printService) printService.detach(root)

  // ---------- Data ----------
  readonly property var status: printService ? printService.status : Model.emptyStatus()
  readonly property var printers: status.printers
  readonly property var jobs: status.jobs

  property string picked: ""
  property bool switcherOpen: false
  readonly property var printer: Model.openPrinter(printers, jobs, picked, String(setting("printer", "")), status["default"])
  readonly property var printerJobs: Model.jobsOf(jobs, printer)
  readonly property var myJobIds: Model.myJobIds(printerJobs)
  readonly property var barState: Model.barState(printers)
  readonly property bool printerAttention: Model.needsAttention(printer)
  readonly property bool showMakeDefault: printers.length > 1 && !!printer && printer.name !== status["default"]
  readonly property bool canTestPrinter: Model.canTestPage(printer)

  function glyphFor(state) {
    return state === "offline" || state === "off" ? glyphOff : state === "paused" ? glyphPaused : glyphPrinter
  }

  function saveSetting(key, value) {
    if (!bar || !bar.shell || typeof bar.shell.updateEntryInline !== "function") return
    var entry = { id: moduleName }
    for (var k in settings) if (k !== "id") entry[k] = settings[k]
    entry[key] = value
    bar.shell.updateEntryInline(moduleName, entry)
  }

  function toggleSwitcher() {
    if (printers.length <= 1) return
    switcherOpen = !switcherOpen
    anchorCursor(switcherOpen && printer ? "pick:" + printer.name : "switcher")
  }

  function pick(name, fromPointer) {
    picked = name
    switcherOpen = false
    saveSetting("printer", name)
    anchorCursor("switcher")
    if (fromPointer) cursorActive = false
  }

  function supplyBarColor(marker) {
    if (Model.isLow(marker)) return root.urgent
    if (marker.key === "black") return root.foreground
    if (marker.key === "cyan") return root.darkPanel ? "#2fd4e6" : "#0097a7"
    if (marker.key === "magenta") return root.darkPanel ? "#e048b8" : "#c2185b"
    if (marker.key === "yellow") return root.darkPanel ? "#e5d33d" : "#c99a00"
    if (marker.color) {
      var c = Qt.color(marker.color)
      var luma = 0.2126 * c.r + 0.7152 * c.g + 0.0722 * c.b
      return (root.darkPanel ? luma < 0.25 : luma > 0.82) ? root.foreground : c
    }
    return Commons.Color.accent
  }

  // ---------- Actions ----------
  // CUPS pauses a printer after a failed job; pkexec prompts over the desktop,
  // so the panel gets out of its way first.
  function resume() {
    if (!printService || !printer) return
    var target = printer
    close()
    printService.resume(target)
  }

  property bool testSent: false
  Timer { id: testNotice; interval: 3000; onTriggered: root.testSent = false }

  function printTestPage() {
    if (!printService || !printer || testSent || !canTestPrinter) return
    if (!printService.printTestPage(printer)) return
    testSent = true
    testNotice.restart()
  }

  function openSettings() {
    if (!printService) return
    printService.openSettings()
    close()
  }

  function searchSupply(index) {
    if (!printService || !printer) return
    if (printService.searchSupply(printer, printer.markers[index])) close()
  }

  // ---------- Keyboard cursor ----------
  property bool cursorActive: false
  property int cursorIndex: 0
  property string cursorKey: ""
  readonly property var focusItems: Model.focusItems(printers, printer, jobs, status["default"], switcherOpen)
  readonly property string cursorItem: cursorActive ? cursorKey : ""

  onFocusItemsChanged: {
    var at = focusItems.indexOf(cursorKey)
    cursorIndex = at >= 0 ? at : Math.max(0, Math.min(cursorIndex, focusItems.length - 1))
    cursorKey = focusItems.length ? focusItems[cursorIndex] : ""
  }

  function hasCursor(key) { return cursorItem === key }

  function anchorCursor(key) {
    var at = focusItems.indexOf(key)
    if (at < 0) return
    cursorIndex = at
    cursorKey = key
  }

  function pointAt(key) {
    var at = focusItems.indexOf(key)
    if (at < 0) return
    cursorActive = true
    cursorIndex = at
    cursorKey = key
  }

  function moveCursor(dx, dy) {
    if (!focusItems.length) return
    if (cursorActive) cursorIndex = Model.moveCursor(focusItems, cursorIndex, dx, dy)
    cursorActive = true
    cursorKey = focusItems[cursorIndex]
  }

  function activate(key) {
    if (key === "switcher") toggleSwitcher()
    else if (key.indexOf("pick:") === 0) pick(key.substring(5))
    else if (key.indexOf("job:") === 0 && printService) printService.cancelJobs([key.substring(4)])
    else if (key === "cancelAll" && printService) printService.cancelJobs(myJobIds)
    else if (key === "resume") resume()
    else if (key === "default" && printService && printer) printService.makeDefault(printer)
    else if (key === "test") printTestPage()
    else if (key === "settings") openSettings()
    else if (key.indexOf("supply:") === 0) searchSupply(parseInt(key.substring(7), 10))
  }

  function reveal(item) {
    if (!panelFlick || !item) return
    Qt.callLater(function() {
      if (!panelFlick || !item) return
      var margin = Style.space(6)
      var top = item.mapToItem(panelFlick.contentItem, 0, 0).y
      var bottom = top + item.height
      var maxY = Math.max(0, panelFlick.contentHeight - panelFlick.height)
      if (top < panelFlick.contentY + margin) panelFlick.contentY = Math.max(0, top - margin)
      else if (bottom > panelFlick.contentY + panelFlick.height - margin) panelFlick.contentY = Math.min(maxY, bottom + margin - panelFlick.height)
    })
  }

  onOpenedChanged: {
    cursorActive = false
    switcherOpen = false
    picked = ""
    if (!opened) return
    picked = printer ? printer.name : ""
    cursorIndex = 0
    cursorKey = focusItems.length ? focusItems[0] : ""
    if (panelFlick) panelFlick.contentY = 0
    Qt.callLater(function() { if (panel.loadedContent) panel.loadedContent.forceActiveFocus() })
  }

  onPrintersChanged: if (printers.length <= 1) switcherOpen = false

  // ---------- Bar icon ----------
  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.glyphFor(root.barState.icon)
    active: root.barState.active
    dimmed: root.barState.dimmed
    tooltipText: Model.tooltip(root.printers, root.jobs, Commons.I18n.t, Commons.I18n.tn, Commons.I18n.formatNumber)
    onPressed: function(b) {
      if (b === Qt.RightButton) root.openSettings()
      else root.toggle()
    }
  }

  BorderSurface {
    id: badge
    readonly property string count: Model.barBadge(root.jobs, Commons.I18n.formatNumber)
    readonly property real size: Math.max(11, Math.round(button.visualIconSize * 0.9))
    readonly property color paper: root.bar ? root.bar.background : Commons.Color.background

    visible: count !== ""
    x: Math.round((button.width + button.visualIconSize) / 2 - size * 0.45)
    y: Math.round((button.height - button.visualIconSize) / 2 - size * 0.38)
    width: size
    height: size
    radius: size / 2
    color: root.barForeground
    borderSpec: Border.flat(paper, 1)

    Text {
      anchors.centerIn: parent
      textFormat: Text.PlainText
      text: badge.count
      color: badge.paper
      font.family: root.fontFamily
      font.pixelSize: Math.round(parent.height * 0.82)
      font.bold: true
    }
  }

  // ---------- Pieces ----------
  component ActionButton: Button {
    property string cursorKey: ""
    hasCursor: root.hasCursor(cursorKey)
    foreground: root.foreground
    fontFamily: root.fontFamily
    bordered: true
    onHovered: function(on) { if (on && cursorKey !== "") root.pointAt(cursorKey) }
    onHasCursorChanged: if (hasCursor) root.reveal(this)
  }

  // Supplies, queue and actions of the shown printer.
  Component {
    id: details

    Column {
      width: parent ? parent.width : 0
      spacing: Style.space(12)

      // ---------- Supplies ----------
      PanelSeparator { visible: supplies.visible; foreground: root.foreground }

      Column {
        id: supplies
        readonly property int count: root.printer ? root.printer.markers.length : 0
        visible: count > 0
        width: parent.width
        spacing: Style.space(4)

        Item {
          width: parent.width
          implicitHeight: Math.max(suppliesHeader.implicitHeight, suppliesAge.implicitHeight)

          PanelSectionHeader {
            id: suppliesHeader
            text: Model.suppliesTitle(root.printer ? root.printer.markers : [], Commons.I18n.t)
            foreground: root.foreground
            fontFamily: root.fontFamily
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
          }

          Text {
            id: suppliesAge
            visible: !!root.printer && root.printer.status === "offline"
            textFormat: Text.PlainText
            text: Commons.I18n.t("printer.cached")
            color: root.dim
            opacity: 0.75
            font.family: root.fontFamily
            font.pixelSize: Style.font.caption
            anchors.right: parent.right
            anchors.rightMargin: Style.space(6)
            anchors.verticalCenter: parent.verticalCenter
          }
        }

        Column {
          width: parent.width
          spacing: Style.space(1)

          Repeater {
            model: supplies.count

            CursorSurface {
              id: supply
              required property int index
              readonly property var m: root.printer ? root.printer.markers[index] || ({}) : ({})
              readonly property bool low: Model.isLow(m)
              readonly property bool tricolor: !low && m.key === "tricolor"
              readonly property real fraction: Math.max(0, Math.min(1, (Number(m.level) || 0) / 100))

              width: parent.width
              implicitHeight: Style.space(22)
              foreground: root.foreground
              hasCursor: root.hasCursor("supply:" + index)
              onHasCursorChanged: if (hasCursor) root.reveal(supply)

              Text {
                id: supplyLabel
                width: Style.space(82)
                anchors.left: parent.left
                anchors.leftMargin: Style.space(6)
                anchors.verticalCenter: parent.verticalCenter
                elide: Text.ElideRight
                textFormat: Text.PlainText
                text: Model.supplyName(supply.m, Commons.I18n.t)
                color: supply.low ? root.urgent : root.dim
                font.family: root.fontFamily
                font.pixelSize: Style.font.bodySmall
              }

              Rectangle {
                id: barTrack
                anchors.left: supplyLabel.right
                anchors.leftMargin: Style.space(8)
                anchors.right: supplyPercent.left
                anchors.rightMargin: Style.space(10)
                anchors.verticalCenter: parent.verticalCenter
                height: Style.space(7)
                radius: height / 2
                color: Qt.rgba(root.foreground.r, root.foreground.g, root.foreground.b, 0.12)

                Item {
                  visible: supply.m.level > 0
                  anchors.left: parent.left
                  anchors.verticalCenter: parent.verticalCenter
                  height: parent.height
                  width: Math.max(parent.height, parent.width * supply.fraction)

                  Behavior on width {
                    NumberAnimation { duration: Style.duration(220); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
                  }

                  Rectangle {
                    visible: !supply.tricolor
                    anchors.fill: parent
                    radius: barTrack.radius
                    color: root.supplyBarColor(supply.m)
                  }

                  Rectangle {
                    visible: supply.tricolor
                    anchors.fill: parent
                    radius: barTrack.radius
                    gradient: Gradient {
                      orientation: Gradient.Horizontal
                      GradientStop { position: 0.0; color: root.darkPanel ? "#2fd4e6" : "#0097a7" }
                      GradientStop { position: 0.33; color: root.darkPanel ? "#2fd4e6" : "#0097a7" }
                      GradientStop { position: 0.34; color: root.darkPanel ? "#e048b8" : "#c2185b" }
                      GradientStop { position: 0.66; color: root.darkPanel ? "#e048b8" : "#c2185b" }
                      GradientStop { position: 0.67; color: root.darkPanel ? "#e5d33d" : "#c99a00" }
                      GradientStop { position: 1.0; color: root.darkPanel ? "#e5d33d" : "#c99a00" }
                    }
                  }
                }
              }

              Text {
                id: supplyPercent
                width: Style.space(38)
                anchors.right: parent.right
                anchors.rightMargin: Style.space(6)
                anchors.verticalCenter: parent.verticalCenter
                horizontalAlignment: Text.AlignRight
                textFormat: Text.PlainText
                text: supply.m.level >= 0 ? Commons.I18n.t("printer.percent").arg(Commons.I18n.formatNumber(supply.m.level)) : "—"
                color: supply.low ? root.urgent : root.foreground
                font.family: root.fontFamily
                font.pixelSize: Style.font.bodySmall
                font.bold: supply.low
              }

              MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onEntered: root.pointAt("supply:" + supply.index)
                onClicked: root.searchSupply(supply.index)
              }
            }
          }
        }
      }

      // ---------- Queue ----------
      PanelSeparator { visible: queue.visible; foreground: root.foreground }

      Column {
        id: queue
        readonly property real cancelSlot: Math.round(Math.max(Style.space(22), Style.font.icon + Style.spacing.sm * 2)) | 1
        visible: root.printerJobs.length > 0
        width: parent.width
        spacing: Style.space(4)

        Item {
          width: parent.width
          implicitHeight: Math.max(queueHeader.implicitHeight, queueCount.implicitHeight)

          PanelSectionHeader {
            id: queueHeader
            text: Commons.I18n.t("printer.queue")
            foreground: root.foreground
            fontFamily: root.fontFamily
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
          }

          Text {
            id: queueCount
            width: root.myJobIds.length > 0 ? queue.cancelSlot : implicitWidth
            horizontalAlignment: root.myJobIds.length > 0 ? Text.AlignHCenter : Text.AlignRight
            textFormat: Text.PlainText
            text: Commons.I18n.formatNumber(root.printerJobs.length)
            color: root.dim
            font.family: root.fontFamily
            font.pixelSize: Style.font.caption
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
          }
        }

        Column {
          width: parent.width
          spacing: Style.space(2)

          Repeater {
            model: root.printerJobs.length

            Item {
              id: job
              required property int index
              readonly property var j: root.printerJobs[index] || ({})

              width: parent.width
              implicitHeight: Math.max(Style.space(24), cancelButton.implicitHeight)

              Text {
                id: jobIcon
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                textFormat: Text.PlainText
                text: job.j.state === "printing" ? root.glyphPrinter : root.glyphClock
                color: job.j.state === "printing" ? root.foreground : root.dim
                font.family: root.fontFamily
                font.pixelSize: Style.font.body
              }

              Text {
                anchors.left: jobIcon.right
                anchors.leftMargin: Style.space(8)
                anchors.right: jobState.left
                anchors.rightMargin: Style.space(8)
                anchors.verticalCenter: parent.verticalCenter
                elide: Text.ElideRight
                textFormat: Text.PlainText
                text: Model.jobName(job.j, Commons.I18n.t)
                color: root.foreground
                font.family: root.fontFamily
                font.pixelSize: Style.font.bodySmall
              }

              Text {
                id: jobState
                anchors.right: cancelButton.visible ? cancelButton.left : parent.right
                anchors.rightMargin: cancelButton.visible ? Style.space(6) : 0
                anchors.verticalCenter: parent.verticalCenter
                textFormat: Text.PlainText
                text: Model.jobStateText(job.j, Commons.I18n.t, Commons.I18n.formatNumber)
                color: root.dim
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption
              }

              PanelActionButton {
                id: cancelButton
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                size: queue.cancelSlot
                visible: job.j.mine === true
                iconText: root.glyphClose
                hasCursor: root.hasCursor("job:" + job.j.id)
                tooltipText: Commons.I18n.t("printer.cancel")
                foreground: root.foreground
                hoverColor: root.urgent
                fontFamily: root.fontFamily
                onHovered: function(on) { if (on) root.pointAt("job:" + job.j.id) }
                onClicked: if (root.printService) root.printService.cancelJobs([job.j.id])
                onHasCursorChanged: if (hasCursor) root.reveal(this)
              }
            }
          }
        }

        ActionButton {
          visible: root.myJobIds.length > 1
          width: parent.width
          cursorKey: "cancelAll"
          text: Commons.I18n.t("printer.cancelAll")
          onClicked: if (root.printService) root.printService.cancelJobs(root.myJobIds)
        }
      }

      // ---------- Actions ----------
      PanelSeparator { visible: !!root.printer; foreground: root.foreground }

      Column {
        visible: !!root.printer
        width: parent.width
        spacing: Style.space(8)

        ActionButton {
          visible: Model.canResume(root.printer)
          width: parent.width
          cursorKey: "resume"
          iconText: root.glyphPlay
          text: Commons.I18n.t("printer.resume")
          onClicked: root.resume()
        }

        Row {
          width: parent.width
          spacing: Style.space(8)

          ActionButton {
            visible: root.showMakeDefault
            width: (parent.width - parent.spacing) / 2
            cursorKey: "default"
            iconText: root.glyphStar
            text: Commons.I18n.t("printer.makeDefault")
            onClicked: if (root.printService && root.printer) root.printService.makeDefault(root.printer)
          }

          ActionButton {
            width: root.showMakeDefault ? (parent.width - parent.spacing) / 2 : parent.width
            cursorKey: "test"
            enabled: root.canTestPrinter && !root.testSent
            opacity: enabled ? 1.0 : 0.45
            iconText: root.glyphFile
            text: Commons.I18n.t("printer.testPage")
            onClicked: root.printTestPage()
          }
        }
      }
    }
  }

  // ---------- Panel ----------
  KeyboardPanel {
    id: panel
    anchorItem: button
    owner: root
    bar: root.bar
    open: root.opened
    focusTarget: panel.loadedContent
    contentWidth: panel.fittedContentWidth(Style.space(380))
    contentHeight: panel.fittedContentHeight(panel.loadedContentHeight, Style.space(640))

    content: PanelKeyCatcher {
      id: keyCatcher
      property alias panelFlick: panelFlick
      implicitHeight: column.implicitHeight
      anchors.fill: parent
      onCloseRequested: root.switcherOpen ? root.toggleSwitcher() : root.close()
      onTabRequested: function(direction) { root.switchPanel(direction) }
      onMoveRequested: function(dx, dy) { root.moveCursor(dx, dy) }
      onActivateRequested: if (root.cursorItem !== "") root.activate(root.cursorItem)
      onDeleteRequested: if (root.cursorItem.indexOf("job:") === 0) root.activate(root.cursorItem)
      onTextKey: function(t) { if ((t === "r" || t === "R") && root.printService) root.printService.refresh() }

      Flickable {
        id: panelFlick
        anchors.fill: parent
        contentWidth: width
        contentHeight: column.implicitHeight
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        flickableDirection: Flickable.VerticalFlick
        interactive: contentHeight > height
        ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

        Column {
          id: column
          width: panelFlick.width
          spacing: Style.space(12)

          // ---------- Header ----------
          Item {
            id: header
            readonly property bool multi: root.printers.length > 1
            readonly property bool heroDimmed: !!root.printer && (root.printer.status === "offline" || root.printer.status === "sleeping") && !root.printerAttention
            readonly property string heroGlyph: root.printer ? root.glyphFor(root.printer.status) : root.glyphFor(root.barState.icon)
            readonly property string heroMetaText: root.testSent && !root.switcherOpen
              ? Commons.I18n.t("printer.testPageSent")
              : Model.heroMeta(root.status, root.printer, root.switcherOpen, Commons.I18n.t, Commons.I18n.tn, Commons.I18n.formatNumber)

            width: parent.width
            implicitHeight: Math.max(heroSwitch.implicitHeight, settingsButton.implicitHeight)

            CursorSurface {
              id: heroSwitch
              anchors.left: parent.left
              anchors.right: settingsButton.left
              anchors.rightMargin: Style.space(10)
              anchors.verticalCenter: parent.verticalCenter
              implicitHeight: Math.max(heroIcon.implicitHeight, heroLabels.implicitHeight, settingsButton.implicitHeight) + (header.multi ? Style.space(4) : 0)
              foreground: root.foreground
              hasCursor: header.multi && root.hasCursor("switcher")
              onHasCursorChanged: if (hasCursor) root.reveal(heroSwitch)

              Text {
                id: heroIcon
                anchors.left: parent.left
                anchors.leftMargin: header.multi ? Style.space(4) : 0
                anchors.verticalCenter: parent.verticalCenter
                textFormat: Text.PlainText
                text: header.heroGlyph
                color: root.printerAttention ? root.urgent : root.foreground
                opacity: header.heroDimmed ? 0.55 : 1.0
                font.family: root.fontFamily
                font.pixelSize: Style.font.display
              }

              Column {
                id: heroLabels
                anchors.left: heroIcon.right
                anchors.leftMargin: Style.heroTitleInset(heroIcon.width)
                anchors.right: parent.right
                anchors.rightMargin: header.multi ? Style.space(6) : 0
                anchors.verticalCenter: parent.verticalCenter
                spacing: Style.space(2)

                Row {
                  width: parent.width
                  spacing: Style.space(6)

                  Text {
                    id: heroTitleText
                    textFormat: Text.PlainText
                    text: Model.heroTitle(root.printers, root.printer, Commons.I18n.t)
                    width: Math.min(implicitWidth, Math.max(0, parent.width - (heroChevron.visible ? heroChevron.implicitWidth + parent.spacing : 0)))
                    color: root.foreground
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.title
                    font.bold: true
                    elide: Text.ElideRight
                  }

                  Text {
                    id: heroChevron
                    visible: header.multi
                    anchors.verticalCenter: heroTitleText.verticalCenter
                    textFormat: Text.PlainText
                    text: root.switcherOpen ? root.glyphChevUp : root.glyphChevDown
                    color: root.dim
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.body
                  }
                }

                Text {
                  textFormat: Text.PlainText
                  width: parent.width
                  text: header.heroMetaText.toUpperCase()
                  visible: text !== ""
                  color: root.printerAttention && !root.switcherOpen ? root.urgent : root.dim
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.caption
                  font.bold: true
                  font.letterSpacing: 1.2
                  elide: Text.ElideRight
                }
              }

              MouseArea {
                id: heroMouse
                anchors.fill: parent
                enabled: header.multi
                hoverEnabled: header.multi
                cursorShape: header.multi ? Qt.PointingHandCursor : Qt.ArrowCursor
                onEntered: root.pointAt("switcher")
                onClicked: root.toggleSwitcher()
              }

              PanelToolTip {
                visible: heroMouse.containsMouse && header.multi && !root.switcherOpen
                text: Commons.I18n.t("printer.switchPrinter")
                fontFamily: root.fontFamily
              }
            }

            HeroButton {
              id: settingsButton
              anchors.right: parent.right
              anchors.verticalCenter: parent.verticalCenter
              glyph: root.glyphCog
              tooltip: Commons.I18n.t("printer.settings")
              fontFamily: root.fontFamily
              hasCursor: root.hasCursor("settings")
              onHovered: root.pointAt("settings")
              onClicked: root.openSettings()
              onHasCursorChanged: if (hasCursor) root.reveal(settingsButton)
            }
          }

          // ---------- Printer switcher ----------
          Column {
            visible: root.printers.length > 1 && root.switcherOpen
            width: parent.width
            spacing: Style.space(2)

            Repeater {
              model: root.printers.length > 1 && root.switcherOpen ? root.printers.length : 0

              CursorSurface {
                id: entry
                required property int index
                readonly property var p: root.printers[index] || ({})
                readonly property bool attention: Model.needsAttention(p)
                readonly property bool isCurrent: !!root.printer && p.name === root.printer.name
                readonly property bool isOffline: p.status === "offline"

                width: parent.width
                implicitHeight: Style.space(30)
                foreground: root.foreground
                current: isCurrent
                hasCursor: root.hasCursor("pick:" + p.name)
                onHasCursorChanged: if (hasCursor) root.reveal(entry)

                Item {
                  anchors.fill: parent
                  anchors.leftMargin: Style.space(10)
                  anchors.rightMargin: Style.space(10)

                  Text {
                    id: entryIcon
                    anchors.left: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                    textFormat: Text.PlainText
                    text: root.glyphFor(entry.p.status)
                    color: entry.attention ? root.urgent : (entry.isOffline ? root.dim : root.foreground)
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.icon
                  }

                  Text {
                    anchors.left: entryIcon.right
                    anchors.leftMargin: Style.space(10)
                    anchors.right: entrySummary.left
                    anchors.rightMargin: Style.space(10)
                    anchors.verticalCenter: parent.verticalCenter
                    elide: Text.ElideRight
                    textFormat: Text.PlainText
                    text: Model.label(entry.p, root.printers)
                    color: entry.isCurrent ? root.foreground : root.dim
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.bodySmall
                    font.bold: entry.isCurrent
                  }

                  Text {
                    id: entrySummary
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    textFormat: Text.PlainText
                    text: Model.summary(entry.p, Model.jobsOf(root.jobs, entry.p).length, entry.p.name === root.status["default"],
                      Commons.I18n.t, Commons.I18n.tn, Commons.I18n.formatNumber)
                    color: entry.attention ? root.urgent : root.dim
                    opacity: entry.attention ? 1.0 : 0.8
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.caption
                  }
                }

                MouseArea {
                  anchors.fill: parent
                  hoverEnabled: true
                  cursorShape: Qt.PointingHandCursor
                  onEntered: root.pointAt("pick:" + entry.p.name)
                  onClicked: root.pick(entry.p.name, true)
                }
              }
            }
          }

          Loader {
            active: !!root.printer
            visible: active
            width: parent.width
            sourceComponent: details
          }
        }
      }
    }
  }
}
