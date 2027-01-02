import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

Item {
  id: root
  required property var shell
  required property var widget
  required property bool positioning
  required property bool selected

  // Show the size on its own. When moving, put the widget back among
  // its neighbors so the effect of the move is visible before Enter.
  readonly property var widgets: {
    if (!selected || !widget) return []
    if (!positioning)
      return Util.desktopWidgets([Object.assign({}, widget, { position: "center", offset: [0, 0] })], Commons.Color)
    var pieces = Util.widgetList(shell?.shellConfig?.desktop?.widgets)
    var i = pieces.findIndex(piece => piece.id === widget.id)
    if (i >= 0) pieces[i] = widget
    return Util.desktopWidgets(pieces, Commons.Color)
  }
  readonly property var media: widgets.some(piece => piece.id === "playing") ? shell?.firstPartyServiceFor("omarchy.media") : null

  Item {
    anchors.centerIn: parent
    width: root.positioning ? Screen.width : root.width - 64
    height: root.positioning ? Screen.height : root.height
    scale: root.positioning ? Math.min((root.width - 56) / width, root.height / height) : 1

    PlacedWidgets {
      model: root.widgets
      now: root.shell?.firstPartyServiceFor("omarchy.desktop-widgets")?.now ?? new Date()
      shades: root.shell?.firstPartyServiceFor("omarchy.background")?.shades ?? null
      playing: root.media?.activePlayer?.isPlaying ? [root.media.title, root.media.artist].filter(Boolean).join("\n")
        : root.widget?.id === "playing" ? Commons.I18n.t("media.nothingPlaying") : ""
    }
  }

  Text {
    anchors.centerIn: parent
    visible: !root.selected
    textFormat: Text.PlainText
    text: root.positioning ? ({
      "top-left": "↖", top: "↑", "top-right": "↗", left: "←", center: "◎", right: "→", "bottom-left": "↙", bottom: "↓", "bottom-right": "↘"
    })[root.widget?.position] || "" : String(root.widget?.size ?? "")
    color: Commons.Color.foreground
    style: Text.Outline
    styleColor: Commons.Color.background
    font.family: Style.font.family
    font.pixelSize: Style.space(root.positioning ? 32 : 23)
  }
}
