import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

Item {
  id: root
  required property var shell
  required property string choice
  required property bool selected

  readonly property var desktop: shell?.shellConfig?.desktop
  readonly property var media: selected && choice === "playing" ? shell?.firstPartyServiceFor("omarchy.media") : null

  PlacedWidgets {
    model: root.selected ? Util.desktopWidgets(Object.assign({}, root.desktop, { widgetSet: root.choice }), Commons.Color) : []
    now: root.shell?.firstPartyServiceFor("omarchy.desktop-widgets")?.now ?? new Date()
    shades: root.shell?.firstPartyServiceFor("omarchy.background")?.shades ?? null
    playing: root.media?.activePlayer?.isPlaying ? [root.media.title, root.media.artist].filter(Boolean).join("\n") : Commons.I18n.t("media.nothingPlaying")
  }

  Text {
    anchors.centerIn: parent
    visible: !root.selected || (root.choice === "picture" && !root.desktop?.widgetPicture)
    textFormat: Text.PlainText
    text: ({ "clock-date": "󰃰", clock: "󰥔", date: "󰃭", playing: "󰝚", picture: "󰋩" })[root.choice] || ""
    color: Commons.Color.foreground
    style: Text.Outline
    styleColor: Commons.Color.background
    font.family: Style.font.family
    font.pixelSize: Style.space(root.selected ? 86 : 32)
  }
}
