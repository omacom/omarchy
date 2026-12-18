.pragma library

function belongsToWidget(writingTo, completedDevice) {
  return writingTo !== "" && writingTo === completedDevice
}
