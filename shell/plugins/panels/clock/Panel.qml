import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "Model.js" as Model
import "Calendars.js" as Calendars

// The clock's calendar popup: a month grid with ISO week numbers, built to
// sit beside the weather panel — same hero-over-detail composition, same
// spacing scale, same small-caps labels.
//
// The grid is a read-out rather than a picker: today is the only marked
// day, and the only thing that moves is which month is on screen —
// chevrons, the scroll wheel, and the arrow keys all step it.
//
// BarWidget.qml owns the bar label and hands this panel the button to
// anchor against.
Panel {
  id: root
  moduleName: "omarchy.clock"
  ipcTarget: "omarchy.clock"
  manageIpc: false

  property var anchorItem: null

  // The bar tracks the widget mounted in its slot — BarWidget.qml — not this
  // nested panel. Everything the bar identifies a panel by has to be that
  // widget: the popout coordinator (and with it the open-panel dot under the
  // pill) compares against `slot.activeItem`, and switchPanelFrom looks the
  // slot up the same way.
  property var hostWidget: null
  readonly property var barIdentity: hostWidget || root

  // ---- Today. The wall clock keeps this honest across midnight so the
  //      highlight rolls over without the panel being reopened.
  property date today: new Date()
  readonly property string todayKey: Model.keyForDate(today)

  // ---- Calendars. The primary one lays out the grid and names the month;
  //      the secondary one, if any, sits small under each day. Both come
  //      from shell.json, and the panel writes them back when clicked.
  readonly property string primaryCalendar: Calendars.normalizedId(setting("primaryCalendar", "gregorian"), "gregorian", false)
  readonly property string secondaryCalendar: {
    var id = Calendars.normalizedId(setting("secondaryCalendar", "none"), "none", true)
    return id === primaryCalendar ? "none" : id
  }
  readonly property var calendarOptions: Calendars.normalizedOptions(setting("hijriMethod", "umalqura"), setting("hijriAdjust", 0))
  readonly property int todayDays: Calendars.daysForLocalDate(today)
  readonly property var todayPrimary: Calendars.fromDays(primaryCalendar, todayDays, calendarOptions)
  readonly property var todaySecondary: secondaryCalendar === "none" ? null : Calendars.fromDays(secondaryCalendar, todayDays, calendarOptions)

  // The month on screen, held as a day inside it (today, or the middle of a
  // month stepped to). Stepping moves this and nothing else: the grid is a
  // read-out, not a picker, so there is no per-day cursor to keep in sync.
  // Switching the primary calendar keeps the same stretch of time on screen.
  property int viewDays: Calendars.daysForLocalDate(new Date())
  // A wheel notch steps one month, and a touchpad adds up its smaller deltas
  // until they make a notch's worth.
  property real wheelAccumulator: 0

  readonly property var viewDate: Calendars.fromDays(primaryCalendar, viewDays, calendarOptions)
  readonly property int viewYear: viewDate.year
  readonly property int viewMonth: viewDate.month
  readonly property bool viewingCurrentMonth: viewYear === todayPrimary.year && viewMonth === todayPrimary.month

  // Pinned to today, not to the month being browsed — stepping through the
  // calendar does not change how much of the year is gone. Measured in the
  // primary calendar's own year.
  readonly property int yearStartDays: Calendars.yearStart(primaryCalendar, todayPrimary.year, calendarOptions)
  readonly property int yearLengthDays: Calendars.yearStart(primaryCalendar, todayPrimary.year + 1, calendarOptions) - yearStartDays
  readonly property real yearDone: yearLengthDays > 0 ? Math.max(0, Math.min(1, (todayDays - yearStartDays) / yearLengthDays)) : 0
  readonly property int yearDonePercent: Math.round(yearDone * 100)

  // Memento mori, for anyone who goes looking: double-tapping the year bar
  // asks for a birth year and a life expectancy, and a second bar tracks one
  // against the other. A birth year rather than an age, so it keeps counting
  // on its own. Without one the bar stays hidden.
  readonly property int birthYear: Model.parseBirthYear(setting("birthYear", 0), today.getFullYear())
  readonly property int age: Model.ageFromBirthYear(birthYear, today.getFullYear())
  readonly property int lifeExpectancy: Model.parseLifeExpectancy(setting("lifeExpectancy", 0))
  readonly property real lifeDone: Model.lifeProgress(age, lifeExpectancy)
  readonly property int lifeDonePercent: Model.lifeProgressPercent(age, lifeExpectancy)
  property bool editingLife: false

  // Unset falls through to the locale's own first day, so a fresh install
  // starts out matching the rest of the desktop rather than a hardcoded
  // convention. Clicking the grid's "W" heading writes the choice back to
  // shell.json.
  readonly property int weekStart: Model.normalizedWeekStart(setting("weekStartDay", null), labelLocale.firstDayOfWeek)
  // Names and the default week start follow the Omarchy language rather than
  // the system locale, which only catches up at the next login.
  readonly property var labelLocale: Qt.locale(Commons.I18n.formatLocale)
  // Qt's MMMM is the genitive form ("октября"), right beside a day but not
  // in a month heading, so the title takes the standalone name ("октябрь")
  // and lets each language order it against the year.
  readonly property string monthYearLabel: Commons.I18n.t("clock.monthYear")
    .arg(monthName(primaryCalendar, viewYear, viewMonth))
    .arg(Commons.I18n.formatNumber(viewYear))
  // The secondary calendar's months that the month on screen runs across.
  readonly property string secondaryRangeLabel: {
    if (secondaryCalendar === "none") return ""
    var first = Calendars.monthStart(primaryCalendar, viewYear, viewMonth, calendarOptions)
    var last = first + Calendars.monthLength(primaryCalendar, viewYear, viewMonth, calendarOptions) - 1
    var a = Calendars.fromDays(secondaryCalendar, first, calendarOptions)
    var b = Calendars.fromDays(secondaryCalendar, last, calendarOptions)
    if (a.year === b.year && a.month === b.month)
      return Commons.I18n.t("clock.monthYear").arg(monthName(secondaryCalendar, a.year, a.month)).arg(Commons.I18n.formatNumber(a.year))
    if (a.year === b.year)
      return Commons.I18n.t("clock.calendarMonthRange")
        .arg(monthName(secondaryCalendar, a.year, a.month))
        .arg(monthName(secondaryCalendar, b.year, b.month))
        .arg(Commons.I18n.formatNumber(a.year))
    return Commons.I18n.t("clock.calendarMonthRangeYears")
      .arg(monthName(secondaryCalendar, a.year, a.month)).arg(Commons.I18n.formatNumber(a.year))
      .arg(monthName(secondaryCalendar, b.year, b.month)).arg(Commons.I18n.formatNumber(b.year))
  }
  readonly property string nextSecondaryCalendar: Calendars.nextSecondary(secondaryCalendar, primaryCalendar)
  readonly property string nextWeekStartLabel: labelLocale.dayName(Model.toggledWeekStart(weekStart), Locale.LongFormat)
  readonly property var weekdays: Model.weekdayOrder(weekStart)
  readonly property var weeks: Calendars.monthGrid(primaryCalendar, viewYear, viewMonth, weekStart, todayDays, secondaryCalendar, calendarOptions)

  // Month names for the calendars the locale does not name, in each
  // calendar's own month order. Hebrew is keyed by month, since a leap year
  // slots Adar I in ahead of the rest.
  readonly property var hijriMonthNames: [
    Commons.I18n.t("clock.hijri.muharram"),
    Commons.I18n.t("clock.hijri.safar"),
    Commons.I18n.t("clock.hijri.rabiAlAwwal"),
    Commons.I18n.t("clock.hijri.rabiAlThani"),
    Commons.I18n.t("clock.hijri.jumadaAlUla"),
    Commons.I18n.t("clock.hijri.jumadaAlThani"),
    Commons.I18n.t("clock.hijri.rajab"),
    Commons.I18n.t("clock.hijri.shaban"),
    Commons.I18n.t("clock.hijri.ramadan"),
    Commons.I18n.t("clock.hijri.shawwal"),
    Commons.I18n.t("clock.hijri.dhuAlQidah"),
    Commons.I18n.t("clock.hijri.dhuAlHijjah")
  ]
  readonly property var persianMonthNames: [
    Commons.I18n.t("clock.persian.farvardin"),
    Commons.I18n.t("clock.persian.ordibehesht"),
    Commons.I18n.t("clock.persian.khordad"),
    Commons.I18n.t("clock.persian.tir"),
    Commons.I18n.t("clock.persian.mordad"),
    Commons.I18n.t("clock.persian.shahrivar"),
    Commons.I18n.t("clock.persian.mehr"),
    Commons.I18n.t("clock.persian.aban"),
    Commons.I18n.t("clock.persian.azar"),
    Commons.I18n.t("clock.persian.dey"),
    Commons.I18n.t("clock.persian.bahman"),
    Commons.I18n.t("clock.persian.esfand")
  ]
  readonly property var hebrewMonthNames: ({
    tishri: Commons.I18n.t("clock.hebrew.tishri"),
    heshvan: Commons.I18n.t("clock.hebrew.heshvan"),
    kislev: Commons.I18n.t("clock.hebrew.kislev"),
    tevet: Commons.I18n.t("clock.hebrew.tevet"),
    shevat: Commons.I18n.t("clock.hebrew.shevat"),
    adar: Commons.I18n.t("clock.hebrew.adar"),
    adar1: Commons.I18n.t("clock.hebrew.adar1"),
    adar2: Commons.I18n.t("clock.hebrew.adar2"),
    nisan: Commons.I18n.t("clock.hebrew.nisan"),
    iyar: Commons.I18n.t("clock.hebrew.iyar"),
    sivan: Commons.I18n.t("clock.hebrew.sivan"),
    tamuz: Commons.I18n.t("clock.hebrew.tamuz"),
    av: Commons.I18n.t("clock.hebrew.av"),
    elul: Commons.I18n.t("clock.hebrew.elul")
  })

  function calendarName(id) {
    switch (id) {
    case "hijri": return Commons.I18n.t("clock.calendar.hijri")
    case "persian": return Commons.I18n.t("clock.calendar.persian")
    case "hebrew": return Commons.I18n.t("clock.calendar.hebrew")
    default: return Commons.I18n.t("clock.calendar.gregorian")
    }
  }

  function monthName(id, year, month) {
    switch (id) {
    case "hijri": return hijriMonthNames[month - 1]
    case "persian": return persianMonthNames[month - 1]
    case "hebrew": return hebrewMonthNames[Calendars.hebrewMonthKey(year, month)]
    default: return labelLocale.standaloneMonthName(month - 1, Locale.LongFormat)
    }
  }

  // "December 7", "27 Jumada II".
  function dayMonth(id, date) {
    if (id === "gregorian")
      return new Date(date.year, date.month - 1, date.day, 12).toLocaleDateString(labelLocale, Commons.I18n.t("clock.dayMonthFormat"))
    return Commons.I18n.t("clock.calendarDayMonth").arg(Commons.I18n.formatNumber(date.day)).arg(monthName(id, date.year, date.month))
  }

  // "December 7, 2026", "27 Jumada II 1448 AH".
  function fullDate(id, date) {
    if (!date) return ""
    if (id === "gregorian")
      return Commons.I18n.t("clock.date.gregorian").arg(dayMonth(id, date)).arg(Commons.I18n.formatNumber(date.year))
    var pattern = id === "hijri" ? Commons.I18n.t("clock.date.hijri")
      : id === "persian" ? Commons.I18n.t("clock.date.persian")
      : Commons.I18n.t("clock.date.hebrew")
    return pattern
      .arg(Commons.I18n.formatNumber(date.day))
      .arg(monthName(id, date.year, date.month))
      .arg(Commons.I18n.formatNumber(date.year))
  }


  // Guarded so the widget renders before the bar is injected (the bar-widget
  // contract instantiates it bare).
  readonly property color contentForeground: bar ? bar.foreground : Commons.Color.foreground
  readonly property string contentFontFamily: bar ? bar.fontFamily : Style.font.family

  readonly property int cellWidth: Style.space(52)
  // Taller with a second calendar, for the small day number under each one.
  readonly property int cellHeight: secondaryCalendar === "none" ? Style.space(34) : Style.space(40)

  // Per-calendar colors (gregorianColor, hijriColor, persianColor,
  // hebrewColor, monthStartColor in shell.json): a theme role, which follows
  // theme changes, or a hex color. Unset or unreadable values keep the
  // theme's look.
  function configuredColor(key, fallback) {
    var text = String(setting(key, "")).replace(/^\s+|\s+$/g, "")
    if (text === "") return fallback
    var role = text.toLowerCase()
    if (role === "foreground") return root.contentForeground
    if (role === "accent") return Commons.Color.accent
    if (role === "urgent") return Commons.Color.urgent
    if (role === "warning") return Commons.Color.warning
    if (role === "muted") return Commons.Color.muted
    if (/^#([0-9a-f]{3}|[0-9a-f]{6}|[0-9a-f]{8})$/i.test(text)) return Commons.Color.flatColor(text, fallback)
    return fallback
  }

  readonly property color primaryInk: configuredColor(primaryCalendar + "Color", contentForeground)
  readonly property bool secondaryTinted: secondaryCalendar !== "none" && configuredColor(secondaryCalendar + "Color", null) !== null
  readonly property color secondaryInk: secondaryTinted
    ? configuredColor(secondaryCalendar + "Color", contentForeground)
    : Qt.darker(contentForeground, 1.3)
  readonly property color monthStartInk: configuredColor("monthStartColor", Style.selectedStateColor(contentForeground, Commons.Color.accent))
  readonly property int cellSpacing: Style.space(2)
  readonly property int weekColumnWidth: Style.space(32)
  readonly property int gutterWidth: Style.space(14)

  function open() {
    refresh()
    root.controller.show()
  }

  function close() {
    // Dismissing the panel mid-edit would otherwise leave the inputs up,
    // waiting behind a closed popup for the next time it opens.
    if (root.editingLife) root.cancelEditingLife()
    root.controller.hide()
  }

  function toggle() {
    if (root.opened) root.close()
    else root.open()
  }

  function switchPanel(direction) {
    if (root.bar && typeof root.bar.switchPanelFrom === "function")
      return root.bar.switchPanelFrom(root.barIdentity, direction)
    return false
  }

  function refresh() {
    root.today = new Date()
    root.goToToday()
  }

  // The same catch-up for the calendar's own clock, which is how today moves
  // after a sleep that crossed midnight. Its onDateChanged keeps a browsed
  // month, where refresh() would send it back to today.
  function resync() {
    clock.resync()
  }

  function goToToday() {
    root.viewDays = root.todayDays
  }

  function moveMonth(delta) {
    var next = Calendars.addMonths(primaryCalendar, viewYear, viewMonth, delta)
    root.viewDays = Calendars.monthStart(primaryCalendar, next.year, next.month, calendarOptions) + 14
  }

  // The same named month a year on, which for Hebrew is not always the same
  // month number.
  function moveYear(delta) {
    var year = viewYear + delta
    var month = Calendars.sameMonthInYear(primaryCalendar, viewYear, viewMonth, year)
    root.viewDays = Calendars.monthStart(primaryCalendar, year, month, calendarOptions) + 14
  }

  function swapCalendars() {
    if (secondaryCalendar === "none") return
    persistSettings({ primaryCalendar: secondaryCalendar, secondaryCalendar: primaryCalendar })
  }

  function cycleSecondaryCalendar() {
    persistSettings({ secondaryCalendar: nextSecondaryCalendar })
  }

  // Applied locally first so the panel redraws on the click itself; the
  // shell.json write comes back through the bar as the same value. With no
  // writable entry (the widget is not in the layout) it stays a session-only
  // preference rather than doing nothing. The host widget builds its own
  // entry when the label format is cycled, so it has to be kept in step or
  // it would write this key straight back out from a stale copy.
  function persistSettings(values) {
    var entry = { id: root.moduleName }
    for (var existing in root.settings) if (existing !== "id") entry[existing] = root.settings[existing]
    for (var key in values) entry[key] = values[key]

    root.settings = entry
    if (root.hostWidget && "settings" in root.hostWidget) root.hostWidget.settings = entry
    if (root.bar && root.bar.shell && typeof root.bar.shell.updateEntryInline === "function")
      root.bar.shell.updateEntryInline(root.moduleName, entry)
  }

  function setWeekStart(day) {
    var next = Model.normalizedWeekStart(day, root.weekStart)
    if (next === root.weekStart) return
    persistSettings({ weekStartDay: Model.weekStartSettingName(next) })
  }

  function startEditingLife() {
    root.editingLife = true
    Qt.callLater(function() {
      var content = panel.loadedContent
      if (!content) return
      var bornField = content.bornField
      var expectancyField = content.expectancyField
      bornField.text = root.birthYear > 0 ? String(root.birthYear) : ""
      expectancyField.text = String(root.lifeExpectancy)
      bornField.selectAll()
      bornField.forceActiveFocus()
    })
  }

  function cancelEditingLife() {
    root.editingLife = false
    Qt.callLater(function() { if (panel.loadedContent) panel.loadedContent.forceActiveFocus() })
  }

  // Shared by both fields: Tab hops to the other one, Enter commits the pair,
  // Escape drops the lot.
  function handleLifeKey(event, other) {
    if (event.key === Qt.Key_Escape) {
      root.cancelEditingLife()
      event.accepted = true
    } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
      root.commitLife()
      event.accepted = true
    } else if (event.key === Qt.Key_Tab || event.key === Qt.Key_Backtab) {
      other.selectAll()
      other.forceActiveFocus()
      event.accepted = true
    }
  }

  // Double-tapping the life bar puts it away again. The expectancy stays in
  // the config so setting a birth year again brings your own number back
  // rather than the default.
  function clearLife() {
    if (root.birthYear <= 0) return
    persistSettings({ birthYear: 0 })
  }

  function commitLife() {
    var content = panel.loadedContent
    if (!content) return
    var bornField = content.bornField
    var expectancyField = content.expectancyField
    var born = Model.parseBirthYear(bornField.text, today.getFullYear())
    var span = Model.parseLifeExpectancy(expectancyField.text)
    if (born !== root.birthYear || span !== root.lifeExpectancy)
      persistSettings({ birthYear: born, lifeExpectancy: span })
    cancelEditingLife()
  }

  function toggleWeekStart() {
    setWeekStart(Model.toggledWeekStart(root.weekStart))
  }

  // English short day names, matching the rest of the interface.
  function weekdayLabel(weekday) {
    return String(labelLocale.dayName(weekday, Locale.ShortFormat)).toUpperCase()
  }

  WallClock {
    id: clock
    onDateChanged: {
      if (Model.keyForDate(clock.date) === String(root.todayKey)) return
      var followToday = root.viewingCurrentMonth
      root.today = clock.date
      if (followToday) root.goToToday()
    }
  }

  KeyboardPanel {
    id: panel
    anchorItem: root.anchorItem
    owner: root.barIdentity
    bar: root.bar
    open: root.opened
    // Anchor under the widget rather than the middle of the bar, so the
    // popup follows wherever the widget is placed.
    centerOnBar: false
    focusTarget: panel.loadedContent
    contentWidth: panel.fittedContentWidth(Style.space(560))
    contentHeight: panel.fittedContentHeight(panel.loadedContentHeight)

    content: PanelKeyCatcher {
      id: keyCatcher
      property alias bornField: bornField
      property alias expectancyField: expectancyField
      implicitHeight: calendarColumn.implicitHeight
      anchors.fill: parent
      blocked: root.editingLife
      onMoveRequested: function(dx, dy) {
        if (dx !== 0) root.moveMonth(dx)
        if (dy !== 0) root.moveYear(dy)
      }
      onActivateRequested: root.goToToday()
      onCloseRequested: root.close()
      onTabRequested: function(direction) { root.switchPanel(direction) }
      onTextKey: function(t) {
        if (t === "[") root.moveMonth(-1)
        else if (t === "]") root.moveMonth(1)
        else if (t === "{") root.moveYear(-1)
        else if (t === "}") root.moveYear(1)
        else if (t === "t" || t === "T") root.goToToday()
        else if (t === "w" || t === "W") root.toggleWeekStart()
        else if (t === "s" || t === "S") root.swapCalendars()
        else if (t === "c" || t === "C") root.cycleSecondaryCalendar()
      }

      Flickable {
        id: calendarScroll
        anchors.fill: parent
        contentWidth: calendarColumn.width
        contentHeight: calendarColumn.implicitHeight
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        interactive: contentHeight > height || contentWidth > width

        Column {
          id: calendarColumn
          // Never narrower than the grid. The popup width is capped to what
          // the screen allows, and a fixed seven-column grid would otherwise
          // lose its last days off the edge instead of scrolling.
          width: Math.max(calendarScroll.width, gridColumn.width)
          spacing: Style.space(8)

          // ---- Hero: today, centered. Once the view has stepped back
          //      it is also the way home — clicking the date you are
          //      looking for beats hunting for a reset button.
          Item {
            width: parent.width
            height: heroRow.height + (secondaryHero.visible ? secondaryHero.height + Style.space(4) : 0)

            // Today in the secondary calendar. Clicking it makes that the
            // main calendar, so the two trade places.
            Text {
              id: secondaryHero
              visible: root.todaySecondary !== null
              textFormat: Text.PlainText
              anchors.horizontalCenter: parent.horizontalCenter
              anchors.top: heroRow.bottom
              anchors.topMargin: Style.space(4)
              text: root.fullDate(root.secondaryCalendar, root.todaySecondary)
              color: secondaryHeroMouse.containsMouse
                ? Style.hoverStateColor(root.secondaryInk, Commons.Color.accent)
                : root.secondaryInk
              font.family: root.contentFontFamily
              font.pixelSize: Style.font.subtitle
              font.letterSpacing: 1

              MouseArea {
                id: secondaryHeroMouse
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: root.swapCalendars()

                PanelToolTip {
                  visible: secondaryHeroMouse.containsMouse
                  text: Commons.I18n.t("clock.swapCalendars").arg(root.calendarName(root.secondaryCalendar))
                  fontFamily: root.contentFontFamily
                }
              }
            }

            Row {
              id: heroRow
              anchors.horizontalCenter: parent.horizontalCenter
              spacing: Style.space(22)

              Text {
                // Baseline-aligned, not center-aligned: "July 26" carries a
                // descender, so centering the two boxes leaves the icon
                // sitting visibly low against the digits.
                id: heroIcon
                anchors.baseline: heroDate.baseline
                text: "󰃭"
                color: heroMouse.containsMouse
                  ? Style.hoverStateColor(root.primaryInk, Commons.Color.accent)
                  : root.primaryInk
                font.family: root.contentFontFamily
                // Decorative, and deliberately outside the Style.font.*
                // scale. Sized so the glyph reads at the cap height of the
                // date beside it rather than towering over it.
                font.pixelSize: 48
              }

              Text {
                id: heroDate
                textFormat: Text.PlainText
                anchors.verticalCenter: parent.verticalCenter
                text: root.dayMonth(root.primaryCalendar, root.todayPrimary)
                color: heroMouse.containsMouse
                  ? Style.hoverStateColor(root.primaryInk, Commons.Color.accent)
                  : root.primaryInk
                font.family: root.contentFontFamily
                font.pixelSize: 52
                font.bold: true
                // Long month names ("29 Dhu al-Qi'dah") shrink to fit the
                // panel rather than pushing it wider.
                width: Math.min(implicitWidth, heroRow.parent.width - heroIcon.width - heroRow.spacing)
                fontSizeMode: Text.HorizontalFit
                minimumPixelSize: 24
              }
            }

            MouseArea {
              id: heroMouse
              x: heroRow.x
              y: heroRow.y
              width: heroRow.width
              height: heroRow.height
              enabled: !root.viewingCurrentMonth
              hoverEnabled: enabled
              cursorShape: Qt.PointingHandCursor
              onClicked: root.goToToday()

              PanelToolTip {
                visible: heroMouse.containsMouse
                text: Commons.I18n.t("clock.backToToday")
                fontFamily: root.contentFontFamily
              }
            }
          }

          // ---- Year progress, doubling as the rule under the hero:
          //      a plain hairline said nothing, and whole days done
          //      over days in the year says the same thing louder.
          Item {
            width: parent.width
            height: yearBlock.y + yearBlock.height

            Item {
              id: yearBlock
              y: Style.space(6)
              anchors.horizontalCenter: parent.horizontalCenter
              width: gridColumn.width
              height: Math.max(yearLabel.implicitHeight, Style.space(10))

              TapHandler {
                enabled: !root.editingLife
                onDoubleTapped: root.startEditingLife()
              }

              Row {
                visible: root.editingLife
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter
                spacing: Style.space(10)

                Text {
                  anchors.verticalCenter: parent.verticalCenter
                  text: Commons.I18n.t("clock.born")
                  textFormat: Text.PlainText
                  color: Qt.darker(root.contentForeground, 1.5)
                  font.family: root.contentFontFamily
                  font.pixelSize: Style.font.bodySmall
                  font.letterSpacing: 1
                }

                TextField {
                  id: bornField
                  width: Style.space(70)
                  anchors.verticalCenter: parent.verticalCenter
                  placeholderText: Commons.I18n.t("clock.year")
                  foreground: root.contentForeground
                  font.family: root.contentFontFamily
                  inputMethodHints: Qt.ImhDigitsOnly

                  Keys.onPressed: function(event) { root.handleLifeKey(event, expectancyField) }
                }

                Text {
                  anchors.verticalCenter: parent.verticalCenter
                  anchors.verticalCenterOffset: 0
                  leftPadding: Style.space(6)
                  text: Commons.I18n.t("clock.liveTo")
                  textFormat: Text.PlainText
                  color: Qt.darker(root.contentForeground, 1.5)
                  font.family: root.contentFontFamily
                  font.pixelSize: Style.font.bodySmall
                  font.letterSpacing: 1
                }

                TextField {
                  id: expectancyField
                  width: Style.space(60)
                  anchors.verticalCenter: parent.verticalCenter
                  placeholderText: "90"
                  foreground: root.contentForeground
                  font.family: root.contentFontFamily
                  inputMethodHints: Qt.ImhDigitsOnly

                  Keys.onPressed: function(event) { root.handleLifeKey(event, bornField) }
                }
              }

              Text {
                id: yearLabel
                textFormat: Text.PlainText
                visible: !root.editingLife
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                text: Commons.I18n.formatNumber(root.todayPrimary.year)
                color: Qt.darker(root.contentForeground, 1.5)
                font.family: root.contentFontFamily
                font.pixelSize: Style.font.bodySmall
                font.letterSpacing: 1
              }

              Text {
                id: yearPercent
                textFormat: Text.PlainText
                visible: !root.editingLife
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                text: Commons.I18n.formatNumber(root.yearDonePercent) + "%"
                color: root.contentForeground
                font.family: root.contentFontFamily
                font.pixelSize: Style.font.bodySmall
              }

              Rectangle {
                id: yearTrack
                visible: !root.editingLife
                anchors.left: yearLabel.right
                anchors.right: yearPercent.left
                anchors.leftMargin: Style.space(12)
                anchors.rightMargin: Style.space(12)
                anchors.verticalCenter: parent.verticalCenter
                height: Style.space(6)
                radius: Style.cornerRadius > 0 ? height / 2 : 0
                color: Qt.rgba(root.contentForeground.r, root.contentForeground.g, root.contentForeground.b, 0.12)

                Rectangle {
                  width: Math.round(parent.width * root.yearDone)
                  height: parent.height
                  radius: parent.radius
                  color: Style.selectedStateColor(root.contentForeground, Commons.Color.accent)

                  Behavior on width { NumberAnimation { duration: Style.duration(160); easing.type: Easing.OutCubic } }
                }
              }
            }
          }

          // ---- Memento mori. Only here once someone has gone looking and
          //      given an age; the same rail as the year above it, measured
          //      against a nominal lifetime.
          Item {
            visible: root.birthYear > 0
            width: parent.width
            height: visible ? lifeBlock.height : 0

            Item {
              id: lifeBlock
              anchors.horizontalCenter: parent.horizontalCenter
              width: gridColumn.width
              height: Math.max(lifeLabel.implicitHeight, Style.space(10))

              Text {
                id: lifeLabel
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                text: Commons.I18n.t("clock.life")
                textFormat: Text.PlainText
                color: Qt.darker(root.contentForeground, 1.5)
                font.family: root.contentFontFamily
                font.pixelSize: Style.font.bodySmall
                font.letterSpacing: 1
              }

              Text {
                id: lifePercent
                textFormat: Text.PlainText
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                text: Commons.I18n.formatNumber(root.lifeDonePercent) + "%"
                color: root.contentForeground
                font.family: root.contentFontFamily
                font.pixelSize: Style.font.bodySmall
              }

              Rectangle {
                anchors.left: lifeLabel.right
                anchors.right: lifePercent.left
                anchors.leftMargin: Style.space(12)
                anchors.rightMargin: Style.space(12)
                anchors.verticalCenter: parent.verticalCenter
                height: Style.space(6)
                radius: Style.cornerRadius > 0 ? height / 2 : 0
                color: Qt.rgba(root.contentForeground.r, root.contentForeground.g, root.contentForeground.b, 0.12)

                Rectangle {
                  width: Math.round(parent.width * root.lifeDone)
                  height: parent.height
                  radius: parent.radius
                  color: Style.selectedStateColor(root.contentForeground, Commons.Color.accent)

                  Behavior on width { NumberAnimation { duration: Style.duration(160); easing.type: Easing.OutCubic } }
                }
              }

              TapHandler {
                onDoubleTapped: root.clearLife()
              }

              MouseArea {
                id: lifeMouse
                anchors.fill: parent
                hoverEnabled: true
                acceptedButtons: Qt.NoButton

                PanelToolTip {
                  visible: lifeMouse.containsMouse
                  text: "Memento Mori"
                  fontFamily: root.contentFontFamily
                }
              }
            }
          }

          // ---- Month grid: week numbers down a gutter on the left, then
          //      the seven day columns. Always six rows, so the popup is
          //      exactly as tall in February as it is in August.
          Item {
            width: parent.width
            height: gridColumn.y + gridColumn.height

            WheelHandler {
              onWheel: function(event) {
                var wheel = Util.wheelSteps(root.wheelAccumulator, event.angleDelta.y)
                root.wheelAccumulator = wheel.remainder
                if (wheel.steps !== 0) root.moveMonth(-wheel.steps)
              }
            }

            Column {
              id: gridColumn
              // The meter above is a solid rule; the grid needs room to
              // read as its own block rather than hanging off it.
              y: Style.space(18)
              anchors.horizontalCenter: parent.horizontalCenter
              spacing: Style.space(3)

              Row {
                id: headerRow
                spacing: root.cellSpacing

                // The week-number heading doubles as the week-start toggle.
                // It is the one control in the panel whose meaning is not
                // self-evident, so it carries a tooltip naming the day the
                // click will switch to.
                Rectangle {
                  width: root.weekColumnWidth
                  height: Style.space(16)
                  radius: Style.cornerRadius
                  color: weekStartMouse.containsMouse
                    ? Style.hoverFillFor(root.contentForeground, Commons.Color.accent)
                    : "transparent"

                  Text {
                    anchors.centerIn: parent
                    textFormat: Text.PlainText
                    text: Commons.I18n.t("clock.weekShort")
                    color: weekStartMouse.containsMouse
                      ? Style.hoverStateColor(root.contentForeground, Commons.Color.accent)
                      : Qt.darker(root.contentForeground, 1.9)
                    font.family: root.contentFontFamily
                    font.pixelSize: Style.font.caption
                    font.letterSpacing: 1
                    font.bold: true
                  }

                  MouseArea {
                    id: weekStartMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.toggleWeekStart()
                  }

                  PanelToolTip {
                    visible: weekStartMouse.containsMouse
                    text: Commons.I18n.t("clock.startWeeksOn").arg(root.nextWeekStartLabel)
                    fontFamily: root.contentFontFamily
                  }
                }

                Item {
                  width: root.gutterWidth
                  height: Style.space(16)
                }

                Repeater {
                  model: root.weekdays

                  Text {
                    textFormat: Text.PlainText
                    required property var modelData
                    width: root.cellWidth
                    height: Style.space(16)
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    text: root.weekdayLabel(modelData)
                    color: Qt.darker(root.contentForeground, 1.5)
                    font.family: root.contentFontFamily
                    font.pixelSize: Style.font.caption
                    font.letterSpacing: 1
                    font.bold: true
                  }
                }
              }

              Repeater {
                model: root.weeks

                Row {
                  required property var modelData
                  spacing: root.cellSpacing

                  Text {
                    textFormat: Text.PlainText
                    width: root.weekColumnWidth
                    height: root.cellHeight
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    text: Commons.I18n.formatNumber(modelData.week)
                    color: Qt.darker(root.contentForeground, 1.9)
                    font.family: root.contentFontFamily
                    font.pixelSize: Style.font.caption
                  }

                  Item {
                    width: root.gutterWidth
                    height: root.cellHeight
                  }

                  Repeater {
                    model: modelData.days

                    Rectangle {
                      required property var modelData

                      width: root.cellWidth
                      height: root.cellHeight
                      radius: Style.cornerRadius
                      // Today is outlined, not filled: a lit-up block shouts
                      // over a grid this quiet.
                      color: "transparent"
                      border.width: modelData.today ? Style.spacing.hairline : 0
                      border.color: Style.normalBorderFor(root.contentForeground, Commons.Color.accent)

                      Text {
                        textFormat: Text.PlainText
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.verticalCenterOffset: modelData.secondary ? -Style.space(6) : 0
                        text: Commons.I18n.formatNumber(modelData.day)
                        color: modelData.inMonth
                          ? (modelData.weekend ? Qt.darker(root.primaryInk, 1.45) : root.primaryInk)
                          : Qt.darker(root.primaryInk, 2.2)
                        font.family: root.contentFontFamily
                        font.pixelSize: Style.font.body
                        font.bold: modelData.today
                      }

                      // The day in the secondary calendar. The first of each
                      // of its months stands out, so the boundary reads at a
                      // glance.
                      Text {
                        readonly property bool monthStart: modelData.secondary !== null && modelData.secondary.day === 1
                        visible: modelData.secondary !== null
                        textFormat: Text.PlainText
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.verticalCenterOffset: Style.space(9)
                        text: modelData.secondary ? Commons.I18n.formatNumber(modelData.secondary.day) : ""
                        color: monthStart
                          ? root.monthStartInk
                          : root.secondaryTinted
                            ? (modelData.inMonth ? root.secondaryInk : Qt.darker(root.secondaryInk, 2.0))
                            : Qt.darker(root.contentForeground, modelData.inMonth ? 1.8 : 2.6)
                        font.family: root.contentFontFamily
                        font.pixelSize: Style.font.caption
                        font.bold: monthStart
                      }
                    }
                  }
                }
              }
            }

            // Hairline down the week-number gutter, drawn only beside the
            // day rows so it does not cut through the header band. Placed
            // by x, so it follows the rows to the right edge when mirrored.
            Rectangle {
              readonly property real gutterOffset: root.weekColumnWidth + root.cellSpacing + Math.round((root.gutterWidth - width) / 2)
              x: LayoutMirroring.enabled
                ? gridColumn.x + gridColumn.width - gutterOffset - width
                : gridColumn.x + gutterOffset
              y: gridColumn.y + headerRow.height + gridColumn.spacing
              width: Style.spacing.hairline
              height: gridColumn.height - headerRow.height - gridColumn.spacing
              color: root.contentForeground
              opacity: 0.1
            }
          }

          // ---- Month stepping, spanning the grid it drives. The chevrons
          //      sit on the grid's outer bounds, the same edges the year
          //      rail above uses, so the row reads as the panel's other
          //      full-width rail instead of a cluster floating in space.
          //      The label is centered and fixed-width, so it holds still
          //      from "MAY" to "SEPTEMBER".
          Item {
            width: parent.width
            height: monthNav.height

            Item {
              id: monthNav
              anchors.horizontalCenter: parent.horizontalCenter
              width: gridColumn.width
              height: monthLabels.implicitHeight + Style.space(10)

              Column {
                id: monthLabels
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter
                // Clear of the chevrons on both sides, whatever the month,
                // so they hold still between a "MAY 2026" and a
                // "DHU AL-HIJJAH 1448".
                width: parent.width - Style.space(64)
                spacing: Style.space(2)

                Text {
                  id: monthLabel
                  textFormat: Text.PlainText
                  width: parent.width
                  horizontalAlignment: Text.AlignHCenter
                  elide: Text.ElideRight
                  text: root.monthYearLabel.toUpperCase()
                  color: Qt.darker(root.primaryInk, 1.4)
                  font.family: root.contentFontFamily
                  font.pixelSize: Style.font.body
                  font.letterSpacing: 1
                }

                // The secondary calendar's months across this one. Clicking
                // it steps to the next secondary calendar, and from the last
                // to none.
                Text {
                  id: secondaryMonthLabel
                  visible: root.secondaryCalendar !== "none"
                  textFormat: Text.PlainText
                  anchors.horizontalCenter: parent.horizontalCenter
                  width: Math.min(implicitWidth, parent.width)
                  horizontalAlignment: Text.AlignHCenter
                  elide: Text.ElideRight
                  text: root.secondaryRangeLabel.toUpperCase()
                  color: secondaryMonthMouse.containsMouse
                    ? Style.hoverStateColor(root.secondaryInk, Commons.Color.accent)
                    : root.secondaryTinted ? root.secondaryInk : Qt.darker(root.contentForeground, 1.8)
                  font.family: root.contentFontFamily
                  font.pixelSize: Style.font.caption
                  font.letterSpacing: 1

                  MouseArea {
                    id: secondaryMonthMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.cycleSecondaryCalendar()

                    PanelToolTip {
                      visible: secondaryMonthMouse.containsMouse
                      text: root.nextSecondaryCalendar === "none"
                        ? Commons.I18n.t("clock.hideSecondCalendar")
                        : Commons.I18n.t("clock.showSecondCalendar").arg(root.calendarName(root.nextSecondaryCalendar))
                      fontFamily: root.contentFontFamily
                    }
                  }
                }
              }

              PanelActionButton {
                // Pulled out by the button's own padding so the glyph, not
                // its hit box, lines up with the "2026" on the year rail.
                anchors.left: parent.left
                anchors.leftMargin: -Style.space(8)
                anchors.verticalCenter: parent.verticalCenter
                // Previous points back along the reading direction.
                iconText: Commons.I18n.rightToLeft ? "󰅂" : "󰅁"
                tooltipText: Commons.I18n.t("clock.previousMonth")
                foreground: root.contentForeground
                fontFamily: root.contentFontFamily
                onClicked: root.moveMonth(-1)
              }

              PanelActionButton {
                anchors.right: parent.right
                anchors.rightMargin: -Style.space(8)
                anchors.verticalCenter: parent.verticalCenter
                iconText: Commons.I18n.rightToLeft ? "󰅁" : "󰅂"
                tooltipText: Commons.I18n.t("clock.nextMonth")
                foreground: root.contentForeground
                fontFamily: root.contentFontFamily
                onClicked: root.moveMonth(1)
              }
            }
          }
        }
      }
    }
  }
}
