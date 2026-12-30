import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons

// Layer-shell popup attached to a bar widget icon, designed for
// click-driven AND keyboard-driven panels (e.g. SUPER+CTRL+W summon).
//
// Built on PanelWindow with a brief WlrKeyboardFocus.Exclusive prime followed
// by OnDemand rather than PopupWindow (xdg-popup). The prime acquires focus
// both when the surface maps and when it reopens while still mapped for its
// fade-out. xdg-popups don't get that — they only receive keys after a
// click/hover routes focus through their parent surface — so keyboard-summoned
// popups fell flat without it.
//
// Exclusive would also grant map-time focus, but it makes Hyprland route
// *every* pointer event to the exclusive surface no matter which output
// the cursor is over, which leaves clicks on any other monitor unable to
// reach the dismissal surfaces below.
//
// API is a subset of Common.PopupCard: anchorItem, owner, bar, open,
// padding, margin, contentWidth/Height, centerOnBar, default contentItem.
// Missing on purpose (for now): triggerMode ("hover"), containsMouse.
//
// Positioning: full-screen layer-shell with the card placed inside at
// `cardOrigin`. We use the bar strip's thickness for the perpendicular
// axis (away-from-bar) because mapToItem on the anchor returns
// bar-content-relative coords with internal layout offsets baked in
// (e.g. ~13px from the bar's vertical centering of its widget row). The
// parallel axis (along-the-bar) uses the anchor's content x/y since the
// bar window spans the full screen on that axis.
//
// Outside-click dismissal: an overlay MouseArea catches clicks, with the
// QsWindow.mask subtracting the bar strip so clicks on the bar still
// reach the bar widgets (activePopout coordinator hands off to another
// popup if the user clicks a different bar icon).
PanelWindow {
  id: root

  property Item anchorItem: null
  property QtObject bar: null
  property var owner: null
  property int margin: Style.gapsOut
  property int padding: Style.spacing.popupPadding
  property int contentWidth: Style.space(280)
  property int contentHeight: Style.space(200)

  // The card's height on screen. Content that arrives after the panel is up
  // (a Wi-Fi scan, Bluetooth devices turning up) grows the card toward it
  // rather than snapping it taller, cropping the new rows as it goes. Just
  // after opening it snaps, while freshly built content first measures itself.
  property real drawnHeight: contentHeight
  property bool heightLive: false
  Behavior on drawnHeight {
    enabled: root.heightLive && root.morph >= 1
    NumberAnimation {
      duration: Style.duration(200)
      easing.type: Easing.Bezier
      easing.bezierCurve: Style.easeOut
    }
  }

  Timer {
    id: heightSettle
    interval: 60
    onTriggered: root.heightLive = root.open
  }
  property var borderSpec: Border.surfaceSpec("popups", "border", Commons.Color.popups.border, Math.max(1, Style.space(2)))
  property bool centerOnBar: false
  property bool open: false
  property int gap: Style.gapsOut  // distance between bar edge and panel
  property bool popoutSwitching: false
  property bool popoutSwitchClosing: false
  property bool focusPrimed: false

  // Presentation adapts to this panel's own screen (not the globally focused
  // monitor), so focusing a compact display never turns an open desktop
  // popover on another monitor into a bottom sheet or parks closed desktop
  // popovers. Unanchored standalone panels always present as sheets.
  readonly property bool _screenIsCompact: screen ? Style.isCompactScreen(screen) : Style.isCompact
  property string presentation: (_screenIsCompact || !anchorItem || !bar) ? "sheet" : "popover"
  readonly property bool isSheet: presentation === "sheet"
  property string sheetEdge: "bottom"  // "bottom" | "top"
  property real sheetMaxHeightRatio: 0.85
  // Keep compact surfaces parked (mapped with a 0x0 input mask) while closed
  // to avoid repeated EGL surface recreation on mobile GPUs.
  property bool parkWhenClosed: _screenIsCompact
  property real dragOffset: 0

  // A panel waiting on something that may open a window of its own, such as
  // a password manager asking to approve a key: the panel stays on show but
  // steps aside, so that window can take the keyboard and the pointer. Only
  // the card takes clicks, a click elsewhere doesn't close the panel, and
  // the keyboard comes back to the panel when it stops waiting.
  property bool yielding: false
  onYieldingChanged: {
    if (yielding || !open) return
    focusPrimed = false
    beginFocusPrime()
    if (focusTarget) Qt.callLater(function() {
      if (root.open && !root.yielding && root.focusTarget) root.focusTarget.forceActiveFocus()
    })
  }

  // Item that should take keyboard focus once the panel maps. Typically a
  // PanelKeyCatcher inside the panel content. Layer-shell grants focus to the
  // surface during the Exclusive prime, but Qt still needs an active-focus
  // target inside the surface for Keys.onPressed handlers to fire. Schedule
  // the focus through Qt.callLater so it runs after the surface is fully
  // mapped and child items have completed layout.
  property Item focusTarget: null

  default property alias contentItem: contentHolder.children

  // Lazy content. A panel that sets `content` to a Component gets it built
  // the first time the panel opens instead of at shell startup, which is
  // where most of a bar's memory and load time went: every panel's tree was
  // built on every monitor whether or not it was ever opened. The content
  // stays loaded after that first open, so reopening is instant and any
  // state the content holds (scroll position, an edit in progress) survives
  // a close. Root-level panel code reaches into it through `loadedContent`,
  // which is null until then, so anything that must run while the panel is
  // closed (timers, data, IPC) belongs outside the content. Panels that
  // declare children directly keep the old eager behaviour.
  property Component content: null
  property bool contentRequested: false
  readonly property Item loadedContent: contentLoader.item
  readonly property real loadedContentHeight: contentLoader.item ? contentLoader.item.implicitHeight : 0

  // Build the content without opening the panel, for callers that need to
  // reach it first.
  function ensureContent() {
    if (content) contentRequested = true
    return contentLoader.item
  }

  readonly property var coordinatorKey: owner || root
  readonly property var anchorWindow: anchorItem ? anchorItem.QsWindow.window : null
  readonly property string barPos: bar ? bar.position : "top"

  function close() {
    if (owner && "close" in owner) owner.close()
    else root.open = false
  }

  function beginFocusPrime() {
    if (open && backingWindowVisible) focusPrimeTimer.restart()
  }

  // --- screen + lifetime ---------------------------------------------------

  // Standalone sheets latch the focused screen while active (open or fading
  // out) so moving focus with CTRL+ALT+TAB or cursor motion never jumps an
  // open sheet across monitors or swaps its dismissal windows underneath it.
  property var _pinnedStandaloneScreen: null
  Component.onCompleted: {
    if (open && !anchorWindow) {
      _pinnedStandaloneScreen = Style.focusedScreen(Quickshell.screens, Hyprland.focusedMonitor)
    }
  }
  function _isLiveScreen(candidate) {
    if (!candidate || !Quickshell.screens) return false
    for (var i = 0; i < Quickshell.screens.length; i++) {
      if (Quickshell.screens[i] === candidate) return true
    }
    return false
  }

  // True while the panel is open, fading out, or handing off to another popout.
  // Unlike `visible`, this drops to false when a parked compact sheet finishes
  // closing so panels can release resources (e.g. Wi-Fi scanning) reliably.
  readonly property bool surfaceActive: open || card.opacity > 0 || popoutSwitching
  onSurfaceActiveChanged: {
    if (!surfaceActive && !open) {
      _pinnedStandaloneScreen = null
    }
    // Once a standalone sheet finishes closing (e.g. dismissed via outside
    // click, swipe, or Escape), clear shell.openPanelIds so the panel loader
    // tears down and embedded services (Dropbox, Tailscale, etc.) stop polling.
    // Defer so sibling onSurfaceActiveChanged slots (e.g. releaseScanner) run
    // before the loader destroys the panel instance.
    if (!surfaceActive && !open && !bar && owner) {
      var sh = owner.effectiveShell || owner.shell
      var id = owner.moduleName || owner.pluginId || ""
      if (sh && id !== "" && typeof sh.hide === "function") {
        Qt.callLater(function() {
          if (root && !root.open && !root.surfaceActive) sh.hide(id)
        })
      }
    }
  }
  screen: anchorWindow ? anchorWindow.screen
    : (_pinnedStandaloneScreen && _isLiveScreen(_pinnedStandaloneScreen)
        ? _pinnedStandaloneScreen
        : Style.focusedScreen(Quickshell.screens, Hyprland.focusedMonitor))
  visible: surfaceActive || (parkWhenClosed && screen !== null)
  color: "transparent"
  exclusionMode: ExclusionMode.Ignore

  WlrLayershell.namespace: "omarchy-keyboard-panel"
  WlrLayershell.layer: WlrLayer.Overlay
  // Keyboard focus follows `open` (NOT `visible`). The window remains
  // mapped during the fade-out so the opacity animation has something to
  // animate, but keyboard/click ownership must release the moment the
  // logical close fires — otherwise the user is locked out until it ends.
  //
  // Prime with Exclusive on every open, then settle on OnDemand. Hyprland
  // focuses OnDemand when a surface first maps, but not when an already-mapped
  // fade-out surface changes from None back to OnDemand. Exclusive also takes
  // focus when the previously focused application has constrained the pointer.
  // The brief prime covers both cases; OnDemand then releases compositor-wide
  // pointer hit-testing so clicks can reach the dismissal windows below.
  WlrLayershell.keyboardFocus: open && !yielding
    ? (focusPrimed ? WlrKeyboardFocus.OnDemand : WlrKeyboardFocus.Exclusive)
    : WlrKeyboardFocus.None

  onBackingWindowVisibleChanged: beginFocusPrime()

  // Full-screen layer-shell. The visible card is positioned inside via
  // `cardOrigin`. The `mask` below makes the bar area click-through (so
  // the user can click another bar icon while the panel is open and the
  // activePopout coordinator swaps to that popup); everywhere else, the
  // overlay catches the click and dismisses via the MouseArea below.
  anchors {
    top: true
    bottom: true
    left: true
    right: true
  }

  // Clickable region is the whole screen. Clicks in the bar strip are
  // forwarded to registered bar buttons so switching between panel icons
  // works in one click even when the overlay surface is above the bar.
  // Yielding, only the card is: the rest reaches the windows beneath.
  readonly property real _barStripSize: bar ? barThickness + gap : 0
  mask: Region {
    item: root.yielding && root.surfaceActive ? card : null
    width: root.surfaceActive ? root.screenW : 0
    height: root.surfaceActive ? root.screenH : 0
  }

  // Track every layout change between the bar's contentItem and the
  // anchor item. `transform` updates whenever any item in that chain
  // moves/resizes, which is what makes the position binding below
  // actually reactive — mapToItem on its own is a one-shot.
  TransformWatcher {
    id: anchorWatcher
    a: anchorWindow ? anchorWindow.contentItem : null
    b: anchorItem
  }

  // Anchor item's position within the bar's content surface. For a
  // full-width top bar, the content x maps directly to screen x; the y
  // returned here has the bar's internal padding baked in (e.g. ~13px
  // from vertical centering of the widget row), which is why `cardOrigin`
  // below uses `barThickness` for the perpendicular axis instead of this y.
  readonly property point anchorScreenPos: {
    const _ = anchorWatcher.transform  // reactive dependency
    if (!anchorItem || !anchorWindow) return Qt.point(0, 0)
    return anchorItem.mapToItem(anchorWindow.contentItem, 0, 0)
  }
  readonly property real anchorW: anchorItem ? anchorItem.width : 0
  readonly property real anchorH: anchorItem ? anchorItem.height : 0
  readonly property real screenW: screen ? screen.width : 0
  readonly property real screenH: screen ? screen.height : 0
  readonly property real availableCardWidth: screenW > 0
    ? (isSheet
        ? Math.max(120, screenW)
        : Math.max(120, screenW - ((barPos === "left" || barPos === "right") ? barThickness + gap + margin : margin * 2)))
    : 0
  readonly property real availableCardHeight: screenH > 0
    ? (isSheet
        ? Math.max(120, Math.round(screenH * sheetMaxHeightRatio))
        : Math.max(120, screenH - ((barPos === "top" || barPos === "bottom") ? barThickness + gap + margin : margin * 2)))
    : 0
  readonly property real sheetHandleInset: isSheet ? Style.space(22) : 0
  readonly property real verticalContentInset: padding * 2 + sheetHandleInset + Border.top(borderSpec) + Border.bottom(borderSpec)
  readonly property real effectiveCardWidth: isSheet && screenW > 0 ? screenW : contentWidth
  readonly property real effectiveCardHeight: isSheet && availableCardHeight > 0
    ? Math.min(drawnHeight, availableCardHeight)
    : drawnHeight

  function fittedContentWidth(width, cap) {
    var desired = Math.max(1, Number(width) || 1)
    var maxWidth = root.availableCardWidth > 0 ? root.availableCardWidth : desired
    if (cap !== undefined && Number(cap) > 0) maxWidth = Math.min(maxWidth, Number(cap))
    return Math.round(Math.min(desired, maxWidth))
  }

  function fittedContentHeight(implicitHeight, cap) {
    var desired = Math.max(root.verticalContentInset, (Number(implicitHeight) || 0) + root.verticalContentInset)
    var maxHeight = root.availableCardHeight > 0 ? root.availableCardHeight : desired
    if (cap !== undefined && Number(cap) > 0) maxHeight = Math.min(maxHeight, Number(cap))
    return Math.round(Math.min(desired, maxHeight))
  }

  function cappedContentHeight(height) {
    var desired = Math.max(root.padding * 2, Number(height) || root.padding * 2)
    var maxHeight = root.availableCardHeight > 0 ? root.availableCardHeight : desired
    return Math.round(Math.min(desired, maxHeight))
  }

  // Desired top-left of the card in screen coordinates. For the
  // perpendicular axis (away-from-bar) we anchor to the bar strip's edge
  // directly — not the anchor item's y/x — because mapToItem(barContent)
  // returns coordinates in the bar's content space, which can be offset
  // from the strip's screen-anchored corner by internal layout (centering
  // wrappers, padding). The bar window's size trails the strip while it
  // settles into a new edge or thickness; the strip itself hugs the bar's
  // anchored screen edge at the bar's thickness for this screen
  // (notch floor included), so `barThickness` gives the strip's inner edge
  // regardless of how the bar's internal widgets are positioned. For the
  // parallel axis (along the bar) the anchor item's reported position is
  // still consistent with the bar content origin, so it's accurate for
  // centering the card under the icon.
  readonly property real barThickness: !bar ? 0
    : (typeof bar.barSizeFor === "function" && screen ? bar.barSizeFor(screen.name) : bar.barSize)
  // Bar window dimensions, only for mapping overlay coordinates into
  // bar-window content coordinates in barPoint() below.
  readonly property real barW: anchorWindow ? anchorWindow.width : screenW
  readonly property real barH: anchorWindow ? anchorWindow.height : 0
  readonly property string sectionAlign: {
    const _ = [open, bar ? bar.layoutConfig : null, anchorWatcher.transform]
    return bar && typeof bar.popoutAlignOf === "function" ? bar.popoutAlignOf(coordinatorKey) : ""
  }
  readonly property point cardOrigin: {
    if (isSheet) {
      var sy = sheetEdge === "top" ? 0 : Math.max(0, screenH - effectiveCardHeight)
      return Qt.point(0, Math.round(sy))
    }
    if (!anchorItem || !bar) return Qt.point(margin, margin)
    var x = 0, y = 0
    if (centerOnBar && (barPos === "top" || barPos === "bottom")) {
      x = screenW / 2 - contentWidth / 2
      y = barPos === "bottom" ? screenH - barThickness - drawnHeight - gap : barThickness + gap
    } else if (centerOnBar) {
      x = barPos === "left" ? barThickness + gap : screenW - barThickness - contentWidth - gap
      y = screenH / 2 - drawnHeight / 2
    } else if (barPos === "left" || barPos === "right") {
      x = barPos === "left" ? barThickness + gap : screenW - barThickness - contentWidth - gap
      y = sectionAlign === "start" ? margin
        : (sectionAlign === "end" ? screenH - drawnHeight - margin
          : anchorScreenPos.y + anchorH / 2 - drawnHeight / 2)
    } else { // "top" (default) or "bottom"
      x = sectionAlign === "start" ? margin
        : (sectionAlign === "end" ? screenW - contentWidth - margin
          : anchorScreenPos.x + anchorW / 2 - contentWidth / 2)
      y = barPos === "bottom" ? screenH - barThickness - drawnHeight - gap : barThickness + gap
    }
    x = Math.max(margin, Math.min(x, screenW - contentWidth - margin))
    y = Math.max(margin, Math.min(y, screenH - drawnHeight - margin))
    return Qt.point(Math.round(x), Math.round(y))
  }

  // Where the card grows from, in its own coordinates: the point on its
  // bar-facing edge nearest the icon it hangs from.
  readonly property point growOrigin: {
    var x = Math.max(0, Math.min(anchorScreenPos.x + anchorW / 2 - cardOrigin.x, contentWidth))
    var y = Math.max(0, Math.min(anchorScreenPos.y + anchorH / 2 - cardOrigin.y, drawnHeight))
    if (barPos === "bottom") return Qt.point(x, drawnHeight)
    if (barPos === "left") return Qt.point(0, y)
    if (barPos === "right") return Qt.point(contentWidth, y)
    return Qt.point(x, 0)
  }


  // --- popout coordination (same-bar single-popout model) -----------------

  // Coordinate on `open`, not `visible`. `visible` lags into the fade-out
  // animation, which made ownership transfer to a sibling popup race.
  onOpenChanged: {
    dragOffset = 0
    heightLive = false
    if (open) {
      if (!anchorWindow) {
        _pinnedStandaloneScreen = Style.focusedScreen(Quickshell.screens, Hyprland.focusedMonitor)
      }
      heightSettle.restart()
      if (content) contentRequested = true
      focusPrimed = false
      beginFocusPrime()
      if (focusTarget) Qt.callLater(function() {
        if (root.open && root.focusTarget) root.focusTarget.forceActiveFocus()
      })
    } else {
      focusPrimeTimer.stop()
      focusPrimed = false
    }
    if (!bar) return
    if (open) {
      popoutSwitchClosing = false
      popoutSwitching = bar.activePopout && bar.activePopout !== coordinatorKey
      if (popoutSwitching) morphFromLastCard()
      bar.requestPopout(coordinatorKey)
      publishCard()
      if (popoutSwitching) popoutSwitchTimer.restart()
    } else {
      popoutSwitchClosing = !!(owner && owner.popoutSwitchClosing)
      popoutSwitching = false
      if (bar.activePopout === coordinatorKey) bar.releasePopout(coordinatorKey)
      if (popoutSwitchClosing) closeSwitchTimer.restart()
    }
  }

  Timer {
    id: focusPrimeTimer
    // Leave enough time for multiple Qt/Wayland commit cycles after the
    // backing window becomes visible while keeping the compositor-wide
    // Exclusive phase imperceptibly short. This interval is covered by the
    // immediate hide/re-summon acceptance case.
    interval: 75
    onTriggered: if (root.open) root.focusPrimed = true
  }

  Timer {
    id: popoutSwitchTimer
    // Outlasts the morph, so the card stays shown until it has landed.
    interval: 250
    onTriggered: root.popoutSwitching = false
  }

  // --- switching between panels --------------------------------------------

  // One card, not two: a panel taking over from another in the same section of
  // the bar starts its card where the last one stood, at its size, and morphs
  // it into its own place while the new content fades in. Each panel tells the
  // bar where its card is, at the height it's drawn, so a switch while it's
  // still growing starts from what's on screen. Across sections the new panel
  // opens fresh.
  readonly property rect cardTarget: Qt.rect(cardOrigin.x, cardOrigin.y, contentWidth, drawnHeight)
  onCardTargetChanged: publishCard()

  function publishCard() {
    if (!open || !bar || !screen || typeof bar.notePopoutCard !== "function") return
    bar.notePopoutCard({ screen: screen.name, x: cardTarget.x, y: cardTarget.y,
                         width: cardTarget.width, height: cardTarget.height })
  }

  // Already true as `open` flips, before onOpenChanged marks the switch, so
  // the card never starts growing in on top of the morph. Only a takeover in
  // the same section morphs; across sections the card grows in as usual.
  readonly property bool takingOver: !!bar && !!bar.activePopout && bar.activePopout !== coordinatorKey
    && typeof bar.popoutCardFor === "function" && !!bar.popoutCardFor(coordinatorKey)

  property rect morphFrom: Qt.rect(0, 0, 0, 0)
  property real morph: 1

  function morphFromLastCard() {
    var last = bar && typeof bar.popoutCardFor === "function" ? bar.popoutCardFor(coordinatorKey) : null
    if (!last || !screen || last.screen !== screen.name) return
    morphFrom = Qt.rect(last.x, last.y, last.width, last.height)
    morphRun.restart()
  }

  NumberAnimation {
    id: morphRun
    target: root; property: "morph"; from: 0; to: 1
    duration: Style.duration(220)
    easing.type: Easing.Bezier
    easing.bezierCurve: Style.easeOut
  }

  function morphed(from, to) {
    return morph >= 1 ? to : from + (to - from) * morph
  }

  Timer {
    id: closeSwitchTimer
    interval: 1
    onTriggered: root.popoutSwitchClosing = false
  }

  // --- outside-click dismissal --------------------------------------------

  // Dimming backdrop shown behind edge-anchored compact sheets.
  Rectangle {
    id: sheetScrim
    anchors.fill: parent
    color: "#000000"
    opacity: root.isSheet && root.open ? 0.45 : 0
    visible: opacity > 0

    Behavior on opacity {
      NumberAnimation { duration: Style.duration(root.open ? 180 : 120); easing.type: Easing.OutCubic }
    }
  }

  // Catches clicks anywhere in the clickable region (i.e. everywhere on
  // screen except the bar strip, which is masked out). The card has its
  // own MouseArea below so clicks on it don't bubble up here. Disabled
  // during the fade-out so the dying overlay doesn't swallow clicks that
  // were meant for the apps behind it.
  MouseArea {
    id: dismissArea
    anchors.fill: parent
    enabled: root.open
    acceptedButtons: Qt.AllButtons
    hoverEnabled: true
    property bool hoveringBar: false
    cursorShape: hoveringBar ? Qt.PointingHandCursor : Qt.ArrowCursor

    function inBarRegion(px, py) {
      if (!root.bar || root.isSheet) return false
      if (root.barPos === "bottom") return py >= root.screenH - root._barStripSize
      if (root.barPos === "left") return px <= root._barStripSize
      if (root.barPos === "right") return px >= root.screenW - root._barStripSize
      return py <= root._barStripSize
    }

    function barPoint(px, py) {
      if (root.barPos === "bottom") return Qt.point(px, py - (root.screenH - root.barH))
      if (root.barPos === "right") return Qt.point(px - (root.screenW - root.barW), py)
      return Qt.point(px, py)
    }

    function pressTargetAt(px, py) {
      if (!root.anchorWindow || !root.anchorWindow.contentItem || !root.bar || !root.bar.clickTargets) return null
      var p = barPoint(px, py)
      var targets = root.bar.clickTargets
      for (var i = targets.length - 1; i >= 0; i--) {
        var target = targets[i]
        if (!target || !target.triggerPress || target.visible === false || target.opacity === 0 || !target.mapToItem) continue
        if (root.bar.targetBelongsToWindow && !root.bar.targetBelongsToWindow(target, root.anchorWindow)) continue
        if (Util.itemContainsPoint(target, root.anchorWindow.contentItem, p.x, p.y)) return target
      }
      return null
    }

    function forwardBarClick(px, py, button) {
      if (button !== Qt.LeftButton && button !== Qt.RightButton && button !== Qt.MiddleButton) return false
      var target = pressTargetAt(px, py)
      if (!target) return false
      target.triggerPress(button)
      return true
    }

    // This overlay takes presses on the bar strip too, so the bar button under
    // the pointer never sees itself held; it's told, for its press feedback,
    // the way the bar's own press handler tells it.
    property var heldTarget: null
    function hold(target, button) {
      if (heldTarget && heldTarget !== target && "heldButtons" in heldTarget) heldTarget.heldButtons = Qt.NoButton
      heldTarget = target && "heldButtons" in target ? target : null
      if (heldTarget) heldTarget.heldButtons = button
    }

    // Every button still down, so a second button pressed or let go mid-hold
    // leaves the first one's feedback alone.
    onPressed: function(mouse) {
      hold(root.focusPrimed && inBarRegion(mouse.x, mouse.y) ? pressTargetAt(mouse.x, mouse.y) : null, mouse.buttons)
    }
    onReleased: function(mouse) { hold(mouse.buttons ? heldTarget : null, mouse.buttons) }
    onCanceled: hold(null)
    onEnabledChanged: if (!enabled) hold(null)

    onPositionChanged: function(mouse) { hoveringBar = inBarRegion(mouse.x, mouse.y) }
    onExited: hoveringBar = false
    onClicked: function(mouse) {
      // While Exclusive is priming, Hyprland may route a click from another
      // output here with translated coordinates. Never interpret that as a
      // click on this output's bar.
      if (root.focusPrimed && inBarRegion(mouse.x, mouse.y) && forwardBarClick(mouse.x, mouse.y, mouse.button)) return
      root.close()
    }
  }

  // The panel surface only spans the anchor's screen, and the compositor
  // hit-tests pointer input per output, so `dismissArea` above can never see
  // a click on another monitor. Give every other output a transparent twin
  // whose only job is to catch that click. They exist only while the panel is
  // logically open (not during the fade-out, matching `dismissArea.enabled`).
  //
  // Keyboard focus is None: these must catch the pointer without taking focus
  // from the panel when the cursor merely crosses onto their output.
  Variants {
    model: root.open && !root.yielding ? Quickshell.screens : []

    delegate: Component {
      PanelWindow {
        required property var modelData

        screen: modelData
        // Compare by output name: the anchor screen must be known before any
        // twin maps, or a twin would cover the panel's own output.
        visible: root.open && !!root.screen && modelData.name !== root.screen.name
        color: "transparent"
        exclusionMode: ExclusionMode.Ignore

        WlrLayershell.namespace: "omarchy-keyboard-panel-dismiss"
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

        anchors {
          top: true
          bottom: true
          left: true
          right: true
        }

        MouseArea {
          anchors.fill: parent
          acceptedButtons: Qt.AllButtons
          onPressed: root.close()
        }
      }
    }
  }

  // --- card ----------------------------------------------------------------

  // A sibling keeps the shadow outside the card's morph/growth clip while
  // matching its fade and scale animation.
  Loader {
    id: cardShadow
    anchors.fill: card
    opacity: card.opacity
    transform: Scale {
      origin.x: cardScale.origin.x
      origin.y: cardScale.origin.y
      xScale: cardScale.xScale
      yScale: cardScale.yScale
    }
    readonly property var spec: Shadow.surfaceSpec("popups")
    active: spec.enabled
    sourceComponent: SurfaceShadow {
      spec: cardShadow.spec
      radius: card.radius
      roundingPower: card.roundingPower
    }
  }

  BorderSurface {
    id: card
    x: root.isSheet ? root.cardOrigin.x : root.morphed(root.morphFrom.x, root.cardOrigin.x)
    y: (root.isSheet ? root.cardOrigin.y : root.morphed(root.morphFrom.y, root.cardOrigin.y)) + (root.isSheet ? root.dragOffset : 0)
    width: root.isSheet ? root.effectiveCardWidth : root.morphed(root.morphFrom.width, root.effectiveCardWidth)
    height: root.isSheet ? root.effectiveCardHeight : root.morphed(root.morphFrom.height, root.effectiveCardHeight)
    // While it morphs or grows, the content keeps its own size and the card
    // crops it.
    clip: root.morph < 1 || root.drawnHeight < root.contentHeight - 0.5 || root.isSheet
    color: Commons.Color.popups.background
    fillGradient: Commons.Color.popups.backgroundGradient
    borderSpec: root.borderSpec
    texture: Border.texture("popups")
    padding: root.padding
    radius: Style.cornerRadius

    Behavior on y {
      enabled: root.isSheet && !sheetDragArea.pressed
      NumberAnimation { duration: Style.duration(160); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
    }

    // The card fades in as it grows out of the bar from just under full size,
    // toward the icon it hangs from, and goes in two thirds of the time. On a
    // switch within a section of the bar it doesn't: the card morphs over from
    // the last one.
    property real shown: root.open || root.popoutSwitching ? 1 : 0
    Behavior on shown {
      id: showing
      // The card giving way on a switch still fades out, briefly over the one
      // taking its place, so there's no empty frame while that one maps.
      enabled: !root.takingOver && !(root.popoutSwitching && root.morph < 1)
      NumberAnimation {
        duration: Style.duration(showing.targetValue > 0 ? 180 : 120)
        easing.type: Easing.Bezier
        easing.bezierCurve: Style.easeOut
      }
    }
    opacity: shown
    transform: Scale {
      id: cardScale
      origin.x: root.growOrigin.x
      origin.y: root.growOrigin.y
      xScale: root.isSheet ? 1 : (0.97 + 0.03 * card.shown)
      yScale: root.isSheet ? 1 : (0.97 + 0.03 * card.shown)
    }

    // Swallow clicks on the card so they don't bubble to the dismissal
    // MouseArea behind us.
    MouseArea {
      anchors.fill: parent
      acceptedButtons: Qt.AllButtons
    }

    // Compact sheet grab handle: swipe toward the anchored edge to dismiss
    // without competing with ScrollViews inside contentHolder.
    Item {
      id: sheetHandle
      visible: root.isSheet
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.top: root.sheetEdge === "top" ? undefined : parent.top
      anchors.bottom: root.sheetEdge === "top" ? parent.bottom : undefined
      anchors.topMargin: root.sheetEdge === "top" ? 0 : card.borderTop
      anchors.bottomMargin: root.sheetEdge === "top" ? card.borderBottom : 0
      height: root.sheetHandleInset
      z: 2

      Rectangle {
        anchors.centerIn: parent
        width: Style.space(36)
        height: Style.space(4)
        radius: height / 2
        color: Util.alpha(Commons.Color.popups.text, 0.35)
      }

      MouseArea {
        id: sheetDragArea
        anchors.fill: parent
        enabled: root.isSheet && root.open
        property real pressY: 0
        onPressed: function(mouse) { pressY = mapToItem(null, 0, mouse.y).y }
        onPositionChanged: function(mouse) {
          if (!pressed) return
          var dy = mapToItem(null, 0, mouse.y).y - pressY
          root.dragOffset = root.sheetEdge === "top" ? Math.min(0, dy) : Math.max(0, dy)
        }
        onReleased: {
          var threshold = Math.min(Style.space(72), Math.max(Style.space(40), card.height * 0.25))
          if (Math.abs(root.dragOffset) >= threshold) root.close()
          root.dragOffset = 0
        }
        onCanceled: root.dragOffset = 0
      }
    }

    Item {
      id: contentHolder
      anchors.top: parent.top
      anchors.left: parent.left
      width: root.effectiveCardWidth - card.contentLeftInset - card.contentRightInset
      height: (root.isSheet ? root.effectiveCardHeight : root.contentHeight)
        - card.contentTopInset - card.contentBottomInset - root.sheetHandleInset
      // Right-to-left languages read the card mirrored; the card itself
      // stays where the bar puts it.
      LayoutMirroring.enabled: Commons.I18n.rightToLeft
      LayoutMirroring.childrenInherit: true
      anchors.topMargin: card.contentTopInset + (root.isSheet && root.sheetEdge !== "top" ? root.sheetHandleInset : 0)
      anchors.leftMargin: card.contentLeftInset
      // Fades in with the morph, done by the time the card has mostly landed.
      opacity: Math.min(1, root.morph * 1.6)

      Loader {
        id: contentLoader
        anchors.fill: parent
        focus: true
        active: !!root.content && (root.open || root.contentRequested)
        sourceComponent: root.content
      }

    }
  }
}
