import Quickshell

// OverlayWindow needs a layer-shell compositor; the panel only uses these two.
FloatingWindow {
  property bool shown: false
  property int shownLayer: 0
  property int shownKeyboardFocus: 0
  readonly property bool contentRevealed: shown && backingWindowVisible
  visible: shown
  implicitWidth: 1280
  implicitHeight: 800
}
