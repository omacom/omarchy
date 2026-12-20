import QtQuick

// Narrow proxy for the non-authentication first-party services used by the
// built-in bar. It intentionally has no generic property or method forwarding.
QtObject {
  required property string ownerPluginId
  required property string serviceId

  property bool stayAwake: false
  property bool enabled: false
  property bool updateAvailable: false
  property bool doNotDisturb: false
  property var activePlayer: null
  property var sourcePlayers: []
  property bool active: false
  property var peers: []
  property bool cameraActive: false
  property bool micActive: false
  property bool gpsActive: false
  property bool cameraBlocked: false
  property bool micBlocked: false
  property var cameraUsers: []
  property var micUsers: []
  property var gpsUsers: []

  property var _setIdleEnabled: null
  property var _setNightlight: null
  property var _setDoNotDisturb: null
  property var _runAction: null
  property var _playerKey: null
  property var _selectPlayer: null
  property var _refresh: null
  property var _toggleCameraBlock: null
  property var _toggleMicBlock: null

  function setIdleEnabled(value) {
    if (serviceId === "omarchy.idle" && _setIdleEnabled) _setIdleEnabled(!!value)
  }

  function setNightlight(value) {
    if (serviceId === "omarchy.nightlight" && _setNightlight) _setNightlight(!!value)
  }

  function setDoNotDisturb(value) {
    if (serviceId === "omarchy.notifications" && _setDoNotDisturb) _setDoNotDisturb(!!value)
  }

  function runAction(action, showFeedback, playerId) {
    if (serviceId === "omarchy.media" && _runAction)
      _runAction(String(action || ""), !!showFeedback, String(playerId || ""))
  }

  function playerKey(player) {
    return serviceId === "omarchy.media" && _playerKey ? _playerKey(player) : ""
  }

  function selectPlayer(playerId) {
    if (serviceId === "omarchy.media" && _selectPlayer) _selectPlayer(String(playerId || ""))
  }

  function refresh() {
    if ((serviceId === "omarchy.remote-session" || serviceId === "omarchy.privacy") && _refresh) _refresh()
  }

  function toggleCameraBlock() {
    if (serviceId === "omarchy.privacy" && _toggleCameraBlock) _toggleCameraBlock()
  }

  function toggleMicBlock() {
    if (serviceId === "omarchy.privacy" && _toggleMicBlock) _toggleMicBlock()
  }
}
