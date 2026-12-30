import QtQuick
import Quickshell
import qs.Commons
import qs.Commons as Commons
import "PanelSurface"

// Layer-shell popup attached to a bar widget icon, designed for
// click-driven AND keyboard-driven panels (e.g. SUPER+CTRL+W summon).
//
// Drawn on a shared per-output layer-shell surface (PanelSurface) with a brief
// WlrKeyboardFocus.Exclusive prime followed by OnDemand rather than a
// PopupWindow (xdg-popup). The prime acquires focus both when the surface maps
// and when a closed panel reopens while the surface stays mapped.
//
// The panel has no window of its own: its card is parented onto PanelSurface's
// window for its output, shared by every panel and bar tooltip (see
// PanelSurface.qml). `visible` mirrors whether the card is drawn on screen
// (open or fading out) so panels relying on panel.visible / onVisibleChanged
// keep working without allocating a PanelWindow per panel per monitor.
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
// Outside-click dismissal: PanelSurface's single per-output backdrop MouseArea
// catches clicks outside the card, with PanelSurface's input region leaving
// out the bar strip so clicks on the bar reach bar widgets directly.
QtObject {
  id: root

  required property Item anchorItem
  required property QtObject bar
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
    enabled: root.heightLive && !root.morphing
    NumberAnimation {
      duration: Style.duration(200)
      easing.type: Easing.Bezier
      easing.bezierCurve: Style.easeOut
    }
  }

  property var borderSpec: Border.surfaceSpec("popups", "border", Commons.Color.popups.border, Math.max(1, Style.space(2)))
  property bool centerOnBar: false
  property bool open: false
  property int gap: Style.gapsOut  // distance between bar edge and panel

  // A panel waiting on something that may open a window of its own, such as
  // a password manager asking to approve a key: the panel stays on show but
  // steps aside, so that window can take the keyboard and the pointer. Only
  // the card takes clicks, a click elsewhere doesn't close the panel, and
  // the keyboard comes back to the panel when it stops waiting.
  property bool yielding: false
  onYieldingChanged: {
    if (yielding || !open) return
    takeKeyboard()
    Qt.callLater(takeKeyboard)
  }

  // Item that should take keyboard focus once the panel maps. Typically a
  // PanelKeyCatcher inside the panel content. Layer-shell grants focus to the
  // surface during the Exclusive prime, but Qt still needs an active-focus
  // target inside the surface for Keys.onPressed handlers to fire. Schedule
  // the focus through Qt.callLater so it runs after child items have completed
  // layout, and also grant focus immediately so early Escape never misses.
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
  property bool syncContentRequested: false
  readonly property Item loadedContent: contentLoader.item
  readonly property real loadedContentHeight: contentLoader.item ? contentLoader.item.implicitHeight : 0

  // Build the content synchronously without opening the panel, for callers
  // that need to reach it immediately.
  function ensureContent() {
    if (content) {
      syncContentRequested = true
      contentRequested = true
    }
    return contentLoader.item
  }

  readonly property var coordinatorKey: owner || root
  readonly property var anchorWindow: anchorItem ? anchorItem.QsWindow.window : null
  readonly property var screen: anchorWindow ? anchorWindow.screen : null
  readonly property string barPos: bar ? bar.position : "top"

  function close() {
    if (owner && "close" in owner) owner.close()
    else root.open = false
  }

  // --- screen + lifetime ---------------------------------------------------

  // Actively playing an open/close or morph transition.
  readonly property bool animating: showRestarting || showRun.running || showPending || morphing
  // Drawn on screen: open, still fading out, or morphing.
  readonly property bool inUse: open || stage.opacity > 0 || animating
  // Public visibility contract matching the former per-panel PanelWindow.
  readonly property bool visible: inUse
  // True once no panel is fading or morphing on any shared surface.
  readonly property bool surfaceIdle: !PanelSurface.anyAnimating
  // The output's PanelSurface, from the first open on; the card stays on it
  // between opens. Until then it waits in cardHome, for content built early.
  property bool placed: false
  property real stackZ: 0
  readonly property Item surfaceLayer: placed && screen ? PanelSurface.layers[screen.name] || null : null
  // The card, for the surface's input region while this panel yields.
  readonly property Item cardItem: card
  readonly property var surfaceWindow: placed && screen ? PanelSurface.windows[screen.name] || null : null
  Component.onCompleted: PanelSurface.track(root)
  Component.onDestruction: PanelSurface.forget(root)

  // Panels on an output share one window, and with it one focused item. The
  // panel opening takes it, and a closed panel that takes it back (a field
  // handing focus to its card as the panel closes) passes it on to the panel
  // open there, or a hidden card would keep getting the keys.
  function takeKeyboard() {
    if (!open || yielding) return
    if (focusTarget) focusTarget.forceActiveFocus()
    else contentLoader.forceActiveFocus()
  }

  function yieldKeyboard() {
    var holder = surfaceWindow ? surfaceWindow.openPanel : null
    if (!open && contentLoader.activeFocus && holder && holder !== root) holder.takeKeyboard()
  }

  // The strip the bar occupies on this panel's output, which PanelSurface
  // subtracts from its input mask while a panel is open; none while hidden.
  readonly property real barStripSize: bar && bar.barHidden !== true ? barThickness : 0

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
  readonly property real width: screenW
  readonly property real height: screenH
  readonly property real availableCardWidth: screenW > 0
    ? Math.max(120, screenW - ((barPos === "left" || barPos === "right") ? barThickness + gap + margin : margin * 2))
    : 0
  readonly property real availableCardHeight: screenH > 0
    ? Math.max(120, screenH - ((barPos === "top" || barPos === "bottom") ? barThickness + gap + margin : margin * 2))
    : 0
  readonly property real verticalContentInset: padding * 2 + Border.top(borderSpec) + Border.bottom(borderSpec)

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
  readonly property string sectionAlign: {
    const _ = [open, bar ? bar.layoutConfig : null, anchorWatcher.transform]
    return bar && typeof bar.popoutAlignOf === "function" ? bar.popoutAlignOf(coordinatorKey) : ""
  }
  readonly property point cardOrigin: {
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

  // --- popout coordination & switching ------------------------------------

  function sameSectionCard() {
    if (!bar || !bar.activePopout || bar.activePopout === coordinatorKey) return null
    if (typeof bar.popoutCardFor !== "function" || !screen) return null
    var last = bar.popoutCardFor(coordinatorKey)
    return last && last.screen === screen.name ? last : null
  }

  // Coordinate on `open`, not `visible`. `visible` lags into the fade-out
  // animation, which made ownership transfer to a sibling popup race.
  onOpenChanged: {
    heightLive = false
    if (open) {
      hoverWarmTimer.stop()
      heightSettle.restart()
      if (content) contentRequested = true
      // If another panel on this output is mid-morph, snapshot its live
      // on-screen rect before raising this panel so rapid A -> B -> C switches
      // continue smoothly instead of snapping from B's resting rect.
      var outgoing = screen ? PanelSurface.openPanelFor(screen.name) : null
      if (outgoing && outgoing !== root && typeof outgoing.publishCurrentCard === "function") {
        outgoing.publishCurrentCard()
      }
      placed = true
      stackZ = PanelSurface.raise(root)
      takeKeyboard()
      Qt.callLater(takeKeyboard)
      var fromCard = sameSectionCard()
      var morphedIn = fromCard ? morphFromCard(fromCard) : false
      if (!morphedIn) resetMorph()
      showCard(true, morphedIn)
      if (bar) {
        bar.requestPopout(coordinatorKey)
        publishCard()
      }
    } else {
      heightSettle.stop()
      if (bar && bar.activePopout === coordinatorKey) bar.releasePopout(coordinatorKey)
      // When another panel in the same section is already morphing from our
      // card on the shared surface, hide immediately so a wider outgoing card
      // never ghosts underneath the shrinking morph card.
      var incoming = screen ? PanelSurface.openPanelFor(screen.name) : null
      var handedOff = !!incoming && incoming !== root && incoming.morphing
      if (handedOff) resetMorph()
      showCard(false, handedOff)
    }
  }

  // One card, not two: a panel taking over from another in the same section of
  // the bar starts its card where the last one stood, at its size, and morphs
  // it into its own place while the new content fades in. Each panel tells the
  // bar where its card is, at the height it's drawn, so a switch while it's
  // still growing or morphing starts from what's on screen. Across sections
  // the new panel opens fresh.
  readonly property rect cardTarget: Qt.rect(cardOrigin.x, cardOrigin.y, contentWidth, drawnHeight)
  property bool retargetPending: false
  onCardTargetChanged: {
    publishCard()
    if (morphing && !retargetPending) {
      retargetPending = true
      Qt.callLater(applyRetargetMorph)
    }
  }

  function easeOutAt(t) {
    if (t <= 0) return 0
    if (t >= 1) return 1
    var c = Style.easeOut
    function bez(a, b, u) { return 3 * a * u * (1 - u) * (1 - u) + 3 * b * u * u * (1 - u) + u * u * u }
    var lo = 0, hi = 1, u = t
    for (var i = 0; i < 20; i++) {
      u = (lo + hi) / 2
      if (bez(c[0], c[2], u) < t) lo = u
      else hi = u
    }
    return bez(c[1], c[3], u)
  }

  function currentCardRect() {
    if (!morphing) return cardTarget
    var elapsed = Date.now() - morphStarted
    var p = easeOutAt(morphRun.length > 0 ? elapsed / morphRun.length : 1)
    var f = morphSource, b = morphBase
    return Qt.rect(
      f.x + (b.x - f.x) * p,
      f.y + (b.y - f.y) * p,
      f.width + (b.width - f.width) * p,
      f.height + (b.height - f.height) * p
    )
  }

  function containsLiveCardPoint(sx, sy) {
    var r = currentCardRect()
    return sx >= r.x && sx <= r.x + r.width && sy >= r.y && sy <= r.y + r.height
  }

  function publishCurrentCard() {
    if (!open || !bar || !screen || typeof bar.notePopoutCard !== "function") return
    var r = currentCardRect()
    bar.notePopoutCard({ screen: screen.name, x: r.x, y: r.y, width: r.width, height: r.height })
  }

  function publishCard() {
    if (!open || !bar || !screen || typeof bar.notePopoutCard !== "function") return
    bar.notePopoutCard({ screen: screen.name, x: cardTarget.x, y: cardTarget.y,
                         width: cardTarget.width, height: cardTarget.height })
  }

  // All card motion runs on Qt Quick Animators (QSGRenderThread), so any plugin
  // work on the GUI thread as a panel opens (building content, spawning
  // processes, painting a Canvas) never stalls the animation.
  //
  // MorphCard draws the morphing face, border, gradient, texture, bevel,
  // squircle corners, and outer shadow in a single GPU SDF pass driven by one
  // UniformAnimator; content clips cleanly to the same moving box on the
  // render thread with two compact clip items sized to max(from, to).
  property bool morphActive: false
  property bool morphRestarting: false
  readonly property bool morphing: morphActive || morphRun.running
  property rect morphBase: Qt.rect(0, 0, 0, 0)
  property rect morphSource: Qt.rect(0, 0, 0, 0)
  property real morphStarted: 0
  readonly property real clipSpanW: Math.max(morphSource.width, morphBase.width, contentWidth, 1)
  readonly property real clipSpanH: Math.max(morphSource.height, morphBase.height, drawnHeight, 1)

  function resetMorph() {
    morphRestarting = true
    morphRun.stop()
    morphRestarting = false
    morphActive = false
    contentNear.x = 0
    contentNear.y = 0
    contentFar.x = 0
    contentFar.y = 0
    contentShift.x = 0
    contentShift.y = 0
    contentHolder.opacity = 1
  }

  function morphFromCard(last) {
    var duration = Style.duration(220)
    if (duration <= 0 || stage.parent === cardHome || !morphFace.supported) {
      resetMorph()
      return false
    }
    return startMorph(Qt.rect(last.x, last.y, last.width, last.height), duration, 0)
  }

  function startMorph(from, duration, contentFrom) {
    morphRestarting = true
    morphRun.stop()
    morphRestarting = false
    if (duration <= 0 || stage.parent === cardHome || !morphFace.supported) {
      resetMorph()
      return false
    }
    morphBase = cardTarget
    morphSource = from
    morphStarted = Date.now()
    var fx = from.x - cardOrigin.x
    var fy = from.y - cardOrigin.y
    var dw = contentWidth - from.width
    var dh = drawnHeight - from.height
    contentNear.x = fx
    contentNear.y = fy
    contentFar.x = -dw
    contentFar.y = -dh
    contentShift.x = dw
    contentShift.y = dh
    contentHolder.opacity = contentFrom
    morphClipX.from = fx
    morphClipY.from = fy
    morphFarX.from = -dw
    morphFarY.from = -dh
    morphContentX.from = dw
    morphContentY.from = dh
    morphFade.from = contentFrom
    morphFace.progress = 0
    morphRun.length = duration
    morphActive = true
    morphRun.restart()
    return true
  }

  function applyRetargetMorph() {
    retargetPending = false
    if (!morphing) return
    var b = morphBase
    if (b.x === cardTarget.x && b.y === cardTarget.y && b.width === cardTarget.width && b.height === cardTarget.height) return
    var length = morphRun.length
    var elapsed = Date.now() - morphStarted
    // Freshly loaded content settles its implicitHeight across the first frame
    // or two; keep the original morphSource so we don't snap toward an empty
    // placeholder height.
    if (elapsed <= 16) {
      startMorph(morphSource, length, morphFade.from)
      return
    }
    var t = length > 0 ? elapsed / length : 1
    var now = currentCardRect()
    var shown = easeOutAt(t * 1.6)
    var left = Math.max(Style.duration(80), length - elapsed)
    startMorph(now, left, morphFade.from + (1 - morphFade.from) * shown)
  }

  // Open and close run on the render thread (Animators) so plugin work on the
  // GUI thread cannot stall the fade/scale entrance or exit. Track live
  // progress so interrupting an open/close mid-flight continues smoothly from
  // the current opacity and scale without jumping.
  property bool showPending: false
  property bool showRestarting: false
  property real showFrom: 0
  property real showTo: 0
  property real showStarted: 0
  property int showDuration: 0

  function liveStageOpacity() {
    if (!showRun.running || showDuration <= 0) return stage.opacity
    var elapsed = Date.now() - showStarted
    return showFrom + (showTo - showFrom) * easeOutAt(elapsed / showDuration)
  }

  function showCard(wantOpen, immediate) {
    var to = wantOpen ? 1 : 0
    var from = liveStageOpacity()
    showRestarting = true
    showRun.stop()
    showPending = false
    var duration = Style.duration(wantOpen ? 180 : 120)
    if (immediate || duration <= 0 || Math.abs(to - from) < 0.001) {
      showRestarting = false
      stage.opacity = to
      stage.scale = 0.97 + 0.03 * to
      return
    }
    showFrom = from
    showTo = to
    showDuration = duration
    showStarted = Date.now()
    showFade.from = from
    showFade.to = to
    showGrow.from = 0.97 + 0.03 * from
    showGrow.to = 0.97 + 0.03 * to
    showFade.duration = duration
    showGrow.duration = duration
    if (wantOpen) {
      placed = true
      PanelSurface.wanted = true
    }
    // An Animator runs in the window its target lives in when started; defer
    // until PanelSurface has mapped its layer on the very first open.
    if (stage.parent === cardHome) showPending = true
    else showRun.restart()
    showRestarting = false
  }

  onSurfaceLayerChanged: if (showPending && surfaceLayer) {
    showRestarting = true
    showPending = false
    showStarted = Date.now()
    showRun.restart()
    showRestarting = false
  }

  // --- owned internal items & helpers -------------------------------------

  property list<QtObject> _internals: [
    Timer {
      id: heightSettle
      interval: 60
      onTriggered: root.heightLive = root.open
    },

    Timer {
      id: hoverWarmTimer
      interval: 25
      onTriggered: if (root.content && !root.contentRequested) root.contentRequested = true
    },

    // Track every layout change between the bar's contentItem and the
    // anchor item. `transform` updates whenever any item in that chain
    // moves/resizes, which is what makes the position binding reactive —
    // mapToItem on its own is a one-shot.
    TransformWatcher {
      id: anchorWatcher
      a: root.anchorWindow ? root.anchorWindow.contentItem : null
      b: root.anchorItem
    },

    Item {
      id: cardHome

      // Pre-warm the shared surface as soon as the pointer reaches any bar icon.
      // Debounce lazy content incubation by 25ms and incubate asynchronously so
      // sweeping across icons never blocks the GUI thread or drops frames.
      HoverHandler {
        parent: root.anchorItem
        onHoveredChanged: {
          if (hovered) {
            PanelSurface.wanted = true
            if (root.content && !root.contentRequested && !root.open) hoverWarmTimer.restart()
          } else {
            hoverWarmTimer.stop()
          }
        }
      }

      // Fades and scales as one on the render thread, about the grow origin: a
      // zero-size item there scales about itself, and the card hangs off it.
      // Hidden when not in use so closed cards never intercept clicks or keep
      // scene-graph hit-testing active; kept visible while parked in the
      // unmapped cardHome so callers inspecting ensureContent() before first
      // open still see child items as visible.
      Item {
        id: stage
        parent: root.surfaceLayer || cardHome
        visible: root.inUse || stage.parent === cardHome
        z: root.stackZ
        x: root.cardOrigin.x + root.growOrigin.x
        y: root.cardOrigin.y + root.growOrigin.y
        width: 0
        height: 0
        opacity: 0
        scale: 0.97

        // Animators run in the window of the item they're declared in, not
        // their target's, so they live here, on the surface, rather than on
        // the panel.
        ParallelAnimation {
          id: morphRun
          property int length: Style.duration(220)
          onStopped: if (!root.morphRestarting) root.resetMorph()

          UniformAnimator { target: morphFace; uniform: "progress"; from: 0; to: 1; duration: morphRun.length; easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
          XAnimator { id: morphClipX; target: contentNear; to: 0; duration: morphRun.length; easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
          YAnimator { id: morphClipY; target: contentNear; to: 0; duration: morphRun.length; easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
          XAnimator { id: morphFarX; target: contentFar; to: 0; duration: morphRun.length; easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
          YAnimator { id: morphFarY; target: contentFar; to: 0; duration: morphRun.length; easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
          XAnimator { id: morphContentX; target: contentShift; to: 0; duration: morphRun.length; easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
          YAnimator { id: morphContentY; target: contentShift; to: 0; duration: morphRun.length; easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
          // The new content fades in, done by the time the card has mostly landed.
          OpacityAnimator { id: morphFade; target: contentHolder; to: 1; duration: Math.round(morphRun.length / 1.6); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
        }

        ParallelAnimation {
          id: showRun
          OpacityAnimator { id: showFade; target: stage; easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
          ScaleAnimator { id: showGrow; target: stage; easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
        }

        MorphCard {
          id: morphFace
          visible: root.morphing
          sourceRect: root.morphSource
          targetRect: root.morphBase
          stageX: stage.x
          stageY: stage.y
          fillColor: face.color
          fillGradient: face.fillGradient
          borderSpec: root.borderSpec
          texture: face.texture
          shadowSpec: cardShadow.spec
          radius: face.radius
          roundingPower: face.roundingPower
        }

        // A sibling keeps the shadow outside the card's growth clip at rest while
        // matching its fade and scale animation. Hidden during morph (MorphCard
        // draws the shadow analytically with zero FBO churn).
        Loader {
          id: cardShadow
          anchors.fill: card
          visible: !root.morphing
          readonly property var spec: Shadow.surfaceSpec("popups")
          active: spec.enabled
          sourceComponent: SurfaceShadow {
            spec: cardShadow.spec
            radius: face.radius
            roundingPower: face.roundingPower
          }
        }

        Item {
          id: card
          x: -root.growOrigin.x
          y: -root.growOrigin.y
          width: root.contentWidth
          height: root.drawnHeight
          // The content keeps its own size and the card crops it while it grows.
          clip: !root.morphing && root.drawnHeight < root.contentHeight - 0.5

          BorderSurface {
            id: face
            anchors.fill: parent
            visible: !root.morphing
            color: Commons.Color.popups.background
            fillGradient: Commons.Color.popups.backgroundGradient
            borderSpec: root.borderSpec
            texture: Border.texture("popups")
            padding: root.padding
            radius: Style.cornerRadius
          }

          // Swallow clicks on the card so they don't bubble to PanelSurface's
          // dismissal backdrop. Disabled once closed so a fading card never blocks.
          MouseArea {
            anchors.fill: parent
            enabled: root.open
            acceptedButtons: Qt.AllButtons
            onPressed: function(mouse) {
              if (!root.morphing || !root.surfaceLayer) return
              var pt = card.mapToItem(root.surfaceLayer, mouse.x, mouse.y)
              if (!root.containsLiveCardPoint(pt.x, pt.y)) root.close()
            }
          }

          // During a morph, content rides with the morphing card's top-left corner
          // and is cropped to its bounds on QSGRenderThread via two compact clips.
          Item {
            id: contentNear
            width: root.clipSpanW
            height: root.clipSpanH
            clip: root.morphing

            Item {
              id: contentFar

              Item {
                x: card.width - root.clipSpanW
                y: card.height - root.clipSpanH
                width: root.clipSpanW
                height: root.clipSpanH
                clip: root.morphing

                Item {
                  id: contentShift

                  Item {
                    x: root.clipSpanW - card.width
                    y: root.clipSpanH - card.height
                    width: card.width
                    height: card.height

                    Item {
                      id: contentHolder
                      anchors.top: parent.top
                      anchors.left: parent.left
                      width: root.contentWidth - face.contentLeftInset - face.contentRightInset
                      height: root.contentHeight - face.contentTopInset - face.contentBottomInset
                      // Right-to-left languages read the card mirrored; the card itself
                      // stays where the bar puts it.
                      LayoutMirroring.enabled: Commons.I18n.rightToLeft
                      LayoutMirroring.childrenInherit: true
                      anchors.topMargin: face.contentTopInset
                      anchors.leftMargin: face.contentLeftInset

                      Loader {
                        id: contentLoader
                        anchors.fill: parent
                        focus: true
                        asynchronous: !root.open && !root.syncContentRequested
                        active: !!root.content && (root.open || root.contentRequested)
                        onActiveFocusChanged: if (activeFocus && !root.open) Qt.callLater(root.yieldKeyboard)
                        Keys.onEscapePressed: if (root.open) root.close()
                        sourceComponent: root.content
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  ]
}
