// Per-output WlrLayershell surface hosting the notification deck, pointer
// hover hit-testing, keyboard focus capture, and Toast repeater.
//
// Keep idle layers mapped at 1x1 so remapping never disturbs focus or a
// scrolling layout's viewport, while avoiding an empty full-height Glassy
// blur strip every frame (using 1x1 instead of BackgroundEffect.blurRegion
// keeps Hyprland layer rules such as a user's `blur = false` authoritative).
// While any toast is live (including dismissal), hold a constant width and
// full height so visible card buffers are never rescaled. An idle layer over
// a fullscreen window unmaps to allow direct scanout.

import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.Commons

import "Layout.js" as Layout

PanelWindow {
  id: surface

  required property var host
  required property var toastsModel
  required property var modelData

  screen: modelData
  readonly property bool showingNotifications: host.showsOn(String(modelData.name))
  readonly property var margins: host.marginsFor(String(modelData.name))
  readonly property int maxCardWidth: Math.min(host.maxNotificationWidth,
      Math.max(host.notificationWidth, Math.round(screen.width * 0.6)))
  readonly property bool stepAside: host.fullscreenOn(String(modelData.name))
  readonly property bool hasSomethingToShow: showingNotifications && toastsModel.count > 0
  visible: !stepAside || hasSomethingToShow
  color: "transparent"

  WlrLayershell.namespace: "omarchy-notifications"
  // Below the boot cover, which is also an overlay, until it has gone.
  WlrLayershell.layer: host.shell && host.shell.bootIntro && host.shell.bootIntro.startupPending
    ? WlrLayer.Top : WlrLayer.Overlay
  readonly property bool takesKeyboard: host.keyboardMode && host.targetDisplayName === String(modelData.name)
  WlrLayershell.keyboardFocus: takesKeyboard ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
  exclusionMode: ExclusionMode.Ignore

  // Collapse idle layers to 1x1 (fully transparent) so Glassy blur never
  // processes an empty strip; hold constant width and full height while
  // any toast remains in `toasts`, including during dismissal.
  anchors { top: true; bottom: surface.hasSomethingToShow; right: !surface.host.onLeft; left: surface.host.onLeft }
  implicitWidth: surface.hasSomethingToShow ? clipper.width + Style.space(10) : 1
  implicitHeight: surface.hasSomethingToShow ? 0 : 1

  mask: Region { item: surface.showingNotifications ? deck : null }

  Item {
    focus: surface.takesKeyboard
    Keys.onPressed: function(event) {
      event.accepted = surface.host.keyboardPressed(event.key, event.text)
    }
  }

  Item {
    id: clipper
    visible: surface.showingNotifications
    x: surface.host.onLeft ? 0 : parent.width - width
    y: surface.host.atBottom ? parent.height - height - surface.margins.bottom + shadowSpec.bottom : surface.margins.top - shadowSpec.top
    // Reserve blur space without moving the visible cards or their input
    // mask. Shadows still clip at physical screen edges.
    readonly property var shadowSpec: Shadow.surfaceSpec("notifications")
    // Room for the arrival's scale animation, and the gap from the edge.
    readonly property int motionInset: Style.spacing.sm
    width: surface.maxCardWidth + motionInset + (surface.host.onLeft ? surface.margins.left + shadowSpec.right : surface.margins.right + shadowSpec.left)
    height: deck.y + deck.height + (surface.host.atBottom ? 0 : motionInset) + shadowSpec.bottom
    clip: true

    Item {
      id: deck
      x: surface.host.onLeft ? surface.margins.left : parent.width - width - surface.margins.right
      y: clipper.shadowSpec.top
      width: surface.host.layout.width
      height: surface.host.deckHeight

      // One hover region over the whole deck, so crossing between cards does
      // not flicker it shut. It accepts no buttons; clicks reach the cards.
      MouseArea {
        id: hoverArea
        z: 5000
        // Match the input mask exactly. Hit testing uses deck coordinates.
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.NoButton
        propagateComposedEvents: true
        cursorShape: containsMouse && !surface.host.keyboardMode && surface.host.hoverKey !== "" ? Qt.PointingHandCursor : Qt.ArrowCursor

        // The cards cannot see hover under this region, so they are told.
        function hoverAt(x, y) {
          surface.host.hoverX = x
          surface.host.hoverY = y
          var places = surface.host.placements
          var found = ""
          for (var key in places) {
            var pl = places[key]
            if (pl.hidden || pl.leaving) continue
            var h = pl.height || Style.space(58)
            var w = pl.width || surface.host.notificationWidth
            var left = surface.host.onLeft ? 0 : deck.width - w
            if (x >= left && x <= left + w && y >= pl.y && y <= pl.y + h) { found = key; break }
          }
          surface.host.hoverKey = found
        }

        // Cards move under a still pointer after a dismissal: re-hit-test
        // once settled, or a second click invokes a stale card.
        Connections {
          target: surface.host
          function onSettled() {
            Qt.callLater(function() {
              if (hoverArea.containsMouse)
                hoverArea.hoverAt(hoverArea.mouseX, hoverArea.mouseY)
            })
          }
        }

        onContainsMouseChanged: {
          surface.host.pointerIn = containsMouse
          if (containsMouse) {
            surface.host.pointerEntered(undefined)
            hoverAt(mouseX, mouseY)
          } else {
            surface.host.hoverKey = ""
            surface.host.pointerLeft()
          }
        }
        onPositionChanged: function(mouse) {
          hoverAt(mouse.x, mouse.y)

          // Which deck you are over decides which opens.
          var decks = surface.host.layout.decks
          for (var i = 0; i < decks.length; i++) {
            var first = decks[i].rows[0]
            var place = surface.host.layout.placements[first.key]
            if (!place) continue
            var top = place.y
            var bottom = top + (surface.host.heights[first.key] || Style.space(58))
            var across = place.width || surface.host.notificationWidth
            var left = surface.host.onLeft ? 0 : deck.width - across
            if (mouse.x >= left - Style.space(6) && mouse.x <= left + across + Style.space(6) && mouse.y >= top - Style.space(6) && mouse.y <= bottom + Style.space(6)) {
              // Opening another deck would hide the keyboard's card.
              if (surface.host.keyboardMode && decks[i].key !== surface.host.openDeck) surface.host.stopKeyboard()
              surface.host.pointerEntered(decks[i].key)
              return
            }
          }
        }
      }

      Repeater {
        model: surface.toastsModel

        Toast {
          id: toastCard
          required property var model
          row: model
          scene: surface.host
          // Positioned explicitly rather than anchored right: Toast mirrors
          // its own subtree in RTL locales, which would flip anchors.right.
          x: surface.host.onLeft ? 0 : deck.width - width
          baseWidth: surface.host.notificationWidth
          maxWidth: surface.maxCardWidth
          place: surface.host.placements[model.key]
                 || ({ y: 0, scale: 1, opacity: 0, z: 1, front: false, hidden: true })
          hovered: surface.host.keyboardMode ? surface.host.keyboardKey === model.key : surface.host.hoverKey === model.key
          showActions: surface.host.showActions(place.front, expanded, hovered)
          selected: surface.host.keyboardMode && surface.host.keyboardKey === model.key
          actions: surface.host.actionsOf(model.key, surface.host.refsRevision)
          hoverX: surface.host.hoverX
          hoverY: surface.host.hoverY
          // A click is the mouse taking over: it ends keyboard mode, which
          // would otherwise keep the keyboard from the app it opened.
          onActionInvoked: function(identifier) { surface.host.stopKeyboard(); surface.host.invokeAction(model.key, identifier) }
          onExecInvoked: function(index) { surface.host.stopKeyboard(); surface.host.runExecAction(model.key, index) }
          onCodeCopied: function(code) { surface.host.stopKeyboard(); surface.host.copyCode(code, model.key) }
          onLinkOpened: surface.host.stopKeyboard()
          now: surface.host.nowTick
          expanded: surface.host.expanded
                    && surface.host.openDeck === Layout.groupKeyFor(model)
          // Hover opens the body only when there is nothing else to open.
          sole: surface.toastsModel.count === 1
          paused: surface.host.expanded

          drawnWidth: surface.host.at(model.key, "width") || targetWidth
          drawnHeight: surface.host.at(model.key, "height")
          // A hidden output collapses child visibility; its measurements
          // must not overwrite the visible deck's sizes.
          onTargetWidthChanged: if (surface.showingNotifications) surface.host.queueSize(model.key, targetWidth, targetHeight)
          onTargetHeightChanged: if (surface.showingNotifications) surface.host.queueSize(model.key, targetWidth, targetHeight)
          Component.onCompleted: if (surface.showingNotifications) surface.host.queueSize(model.key, targetWidth, targetHeight)

          // Re-report this display's clamped size when the deck moves here
          // (e.g. after unplugging a wider display).
          Connections {
            target: surface
            function onShowingNotificationsChanged() {
              if (surface.showingNotifications)
                surface.host.queueSize(toastCard.model.key, toastCard.targetWidth, toastCard.targetHeight)
            }
          }

          onExpired: surface.host.closeToast(model.key, "expired")
          onActivated: { surface.host.stopKeyboard(); surface.host.activate(model.key) }
          onDismissed: { surface.host.stopKeyboard(); surface.host.closeToast(model.key, "dismissed") }
        }
      }
    }
  }
}
