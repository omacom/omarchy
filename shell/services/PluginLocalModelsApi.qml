import QtQuick

// The Agents widget uses this through the replacement bar. Keep the model
// engine's live service and internal controls on the host side.
QtObject {
  required property string ownerPluginId

  property bool available: false
  property var localModel: ({})
  property var localRecipes: []
  property var networkModels: ({})
  property var shareClients: ({})
  property bool canShare: false
  property string pairingId: ""
  property var pairFailures: ({})
  property var handingOff: []
  property real memoryFreeGib: -1

  required property var _actions

  function setupRows() { return _actions.setupRows() }
  function setUp(recipe) { if (recipe) _actions.setUp(String(recipe.id || "")) }
  function unqueueSetup(id) { _actions.unqueueSetup(id) }
  function dismissSetupFailure() { _actions.dismissSetupFailure() }
  function pair(model) { if (model) _actions.pair(String(model.id || "")) }
  function refreshLocal() { _actions.refreshLocal() }
  function refreshNetwork() { _actions.refreshNetwork() }
  function readFreeMemory() { _actions.readFreeMemory() }
}
