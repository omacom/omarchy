import QtQuick
import QtQuick.Effects
import Quickshell
import qs.Commons
import qs.Commons as Commons

// Resolve one icon per app header. Notification pictures and browser site
// names belong to individual messages and never supply this image.
Item {
  id: root
  required property string app
  required property string hint
  required property var library

  function themed(name) {
    if (!/^[A-Za-z0-9_][A-Za-z0-9_.-]{0,255}$/.test(name || "")) return ""
    if (library?.iconIndex && Object.prototype.hasOwnProperty.call(library.iconIndex, name))
      return library.iconSource(name)
    return Quickshell.iconPath(name, true)
  }

  readonly property string resolved: {
    var direct = themed(hint)
    if (direct) return direct
    // A sender may use a spaced version of its window class as its name.
    var windowClass = app.replace(/\s+/g, "")
    var match = DesktopEntries.applications.values.find(function(entry) {
      return entry.name === root.app || entry.startupClass === windowClass
    })
    var icon = match?.icon || DesktopEntries.heuristicLookup(app)?.icon || ""
    // Only installed desktop entries may supply absolute icon paths.
    if (icon.startsWith("/")) return Util.fileUrl(icon)
    return themed(icon) || themed(app) || themed(app.toLowerCase().replace(/\s+/g, "-"))
  }

  Image {
    id: image
    anchors.fill: parent
    source: root.resolved
    sourceSize.width: width * Screen.devicePixelRatio
    sourceSize.height: height * Screen.devicePixelRatio
    fillMode: Image.PreserveAspectFit
    asynchronous: true
    visible: status === Image.Ready
    layer.enabled: visible && /-symbolic(?:\.|\?|$)/.test(root.resolved)
    layer.effect: MultiEffect {
      brightness: 1
      colorization: 1
      colorizationColor: Commons.Color.popups.text
    }
  }

  Rectangle {
    visible: image.status !== Image.Ready
    anchors.fill: parent
    radius: Style.cornerRadius
    color: Util.alpha(Commons.Color.popups.text, 0.12)
    Text {
      anchors.centerIn: parent
      textFormat: Text.PlainText
      text: Array.from(root.app)[0]?.toUpperCase() ?? ""
      font.family: Style.font.family
      font.pixelSize: Style.font.bodySmall
      font.bold: true
      color: Commons.Color.popups.text
    }
  }
}
