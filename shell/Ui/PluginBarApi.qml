import QtQuick
import qs.Commons

// Bar surface exposed to an installed third-party widget. Scalar presentation
// state is mirrored by Bar.qml and operations are delegated through scoped
// callbacks. The facade avoids direct host-Bar injection; it cannot isolate a
// visual child from the parent hierarchy of the QML scene that renders it.
QtObject {
  id: api

  required property string pluginId
  required property string moduleName
  property var shell: null

  property color foreground: "transparent"
  property color barForeground: "transparent"
  property color background: "transparent"
  property color urgent: "transparent"
  property string fontFamily: ""
  property string position: "top"
  property bool vertical: false
  property bool barHidden: false
  property bool sessionLocked: false
  // The configured size. A notch floor can make a top bar thicker on one
  // screen; barSizes holds each screen's thickness by screen name.
  property int barSize: 0
  property var barSizes: ({})
  property bool transparent: false
  property bool foregroundAnimationEnabled: true
  property bool traySectionDragActive: false
  property bool traySectionPopoutOpen: false
  property var activePopout: null
  property var clickTargets: []
  property var layoutConfig: ({})
  readonly property var foreignPopoutMarker: ({ foreign: true })

  property var _showTooltip: null
  property var _hideTooltip: null
  property var _registerClickTarget: null
  property var _unregisterClickTarget: null
  property var _requestPopout: null
  property var _releasePopout: null
  property var _notePopoutCard: null
  property var _popoutCardFor: null
  property var _popoutAlignOf: null
  property var _switchPanelFrom: null
  property var _targetBelongsToWindow: null
  property var _moduleWidgets: null
  property var _run: null

  // The bar's thickness on the screen with this name, to clear the bar by;
  // barSize for a screen the bar reports none for. KeyboardPanel and
  // PopupCard hang their cards from this, so without it a third-party
  // widget's panel opens over the notch floor instead of below it.
  //
  // A bar cloned before barSizes existed never fills it, yet still loads this
  // file, so a screen it has no size for is answered by shell.bar, which the
  // shell fills from the active bar itself.
  function barSizeFor(screenName) {
    var state = shell ? shell.bar : null
    var known = state && typeof state.barSizeFor === "function" ? Number(state.barSizeFor(screenName)) : 0
    return BarSizes.sizeFor(barSizes, screenName, known > 0 ? known : barSize)
  }

  function showTooltip(target, text) {
    if (_showTooltip) _showTooltip(target, String(text || ""))
  }

  function hideTooltip(target) {
    if (_hideTooltip) _hideTooltip(target)
  }

  function registerClickTarget(target) {
    if (_registerClickTarget) _registerClickTarget(target)
  }

  function unregisterClickTarget(target) {
    if (_unregisterClickTarget) _unregisterClickTarget(target)
  }

  function requestPopout(owner) {
    if (_requestPopout) _requestPopout(owner)
  }

  function releasePopout(owner) {
    if (_releasePopout) _releasePopout(owner)
  }

  function notePopoutCard(card) {
    if (_notePopoutCard) _notePopoutCard(card)
  }

  // Where the last panel's card stood, if it was in this owner's section.
  function popoutCardFor(owner) {
    return _popoutCardFor ? _popoutCardFor(owner) : null
  }

  function popoutAlignOf(owner) {
    return _popoutAlignOf ? _popoutAlignOf(owner) : ""
  }

  function switchPanelFrom(owner, direction) {
    return _switchPanelFrom ? _switchPanelFrom(owner, direction) : false
  }

  function targetBelongsToWindow(target, window) {
    return _targetBelongsToWindow ? _targetBelongsToWindow(target, window) : false
  }

  function moduleWidgets(id) {
    return _moduleWidgets ? _moduleWidgets(String(id || "")) : []
  }

  function run(command) {
    if (_run) _run(String(command || ""))
  }
}
