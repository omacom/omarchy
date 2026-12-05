import QtQuick

QtObject {
  property var localModel: ({})
  property var localRecipes: []
  property var networkModels: ({})
  property bool canShare: false
  property var shareClients: ({})
  property string pairingId: ""
  property var pairFailures: ({})
  property var handingOff: []
  property real memoryFreeGib: -1

  required property var setupRows
  required property var setUp
  required property var unqueueSetup
  required property var dismissSetupFailure
  required property var pair
  required property var refreshLocal
  required property var refreshNetwork
  required property var readFreeMemory
}
