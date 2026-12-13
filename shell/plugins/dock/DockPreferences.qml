import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "Interactions.js" as Model

BorderSurface {
  id: panel
  required property var dock
  signal done()
  readonly property var prefs: dock ? dock.prefs : Model.defaults
  readonly property color ink: Commons.Color.popups.text
  readonly property int rowHeight: Math.max(Style.space(30), Style.spacing.popupRowHeight)
  readonly property var labels: ({
    size: Commons.I18n.t("dock.size"),
    zoom: Commons.I18n.t("dock.zoom"),
    opacity: Commons.I18n.t("dock.opacity"),
    previews: Commons.I18n.t("dock.previews"),
    minimize: Commons.I18n.t("dock.minimize"),
    wheel: Commons.I18n.t("dock.wheel"),
    counts: Commons.I18n.t("dock.counts"),
    media: Commons.I18n.t("dock.media"),
    badges: Commons.I18n.t("dock.badges"),
    fileDrop: Commons.I18n.t("dock.fileDrop"),
    separators: Commons.I18n.t("dock.separators"),
    progress: Commons.I18n.t("dock.progress"),
    estimates: Commons.I18n.t("dock.estimates"),
    motion: Commons.I18n.t("dock.motion")
  })
  readonly property var toggles: ["previews","minimize","wheel","counts","media","badges","fileDrop","separators","progress","estimates","motion"]
  // Hidden popup rows collapse to zero. Reserve their full height even
  // before opening the panel so its parent surface never has to move.
  readonly property int fullHeight: 4 * rowHeight + 1 + toggles.length * Style.spacing.popupRowHeight
    + (4 + toggles.length) * rows.spacing + contentTopInset + contentBottomInset
  width: Style.space(316)
  height: rows.implicitHeight + contentTopInset + contentBottomInset
  padding: Style.spacing.sm
  radius: Style.cornerRadius
  color: Commons.Color.popups.background
  borderSpec: Border.surfaceSpec("popups", "border", Commons.Color.popups.border, Style.normalBorderWidth)

  component Label: Text {
    textFormat: Text.PlainText
    color: panel.ink
    font.family: Style.font.family
    font.pixelSize: Style.font.body
    anchors.verticalCenter: parent.verticalCenter
    elide: Text.ElideRight
  }

  component StepButton: Rectangle {
    id: button
    required property string glyph
    signal clicked()
    width: panel.rowHeight
    height: width - Style.space(4)
    anchors.verticalCenter: parent.verticalCenter
    radius: Style.cornerRadius
    opacity: enabled ? 1 : 0.3
    color: press.containsMouse ? Style.hoverFill : Util.alpha(panel.ink, 0.07)
    Label { anchors.horizontalCenter: parent.horizontalCenter; text: button.glyph }
    MouseArea {
      id: press
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onClicked: button.clicked()
    }
  }

  Column {
    id: rows
    x: panel.contentLeftInset
    y: panel.contentTopInset
    width: parent.width - panel.contentLeftInset - panel.contentRightInset
    spacing: Style.space(2)
    Item {
      width: parent.width
      height: panel.rowHeight
      Label {
        x: Style.spacing.sm
        text: Commons.I18n.t("dock.customize")
        font.bold: true
      }
      StepButton { anchors.right: parent.right; glyph: "×"; onClicked: panel.done() }
    }
    Repeater {
      model: [["size",24,80,4," px"], ["zoom",100,160,5," %"], ["opacity",0,100,5," %"]]
      delegate: Item {
        id: option
        required property var modelData
        readonly property string key: modelData[0]
        readonly property int value: panel.prefs[key]
        width: rows.width
        height: panel.rowHeight
        Label {
          anchors.left: parent.left
          anchors.leftMargin: Style.spacing.sm
          anchors.right: steps.left
          text: panel.labels[option.key]
        }
        Row {
          id: steps
          height: parent.height
          anchors.right: parent.right
          StepButton {
            glyph: "−"
            enabled: option.value > option.modelData[1]
            onClicked: panel.dock.changeOption(option.key, Math.max(option.modelData[1], option.value - option.modelData[3]))
          }
          Label {
            width: Style.space(64)
            horizontalAlignment: Text.AlignHCenter
            text: Commons.I18n.formatNumber(option.value) + option.modelData[4]
          }
          StepButton {
            glyph: "+"
            enabled: option.value < option.modelData[2]
            onClicked: panel.dock.changeOption(option.key, Math.min(option.modelData[2], option.value + option.modelData[3]))
          }
        }
      }
    }
    Rectangle { width: parent.width; height: 1; color: Util.alpha(panel.ink, 0.16) }
    Repeater {
      model: panel.toggles
      delegate: PopupMenuRow {
        required property string modelData
        text: panel.labels[modelData]
        checked: !!panel.prefs[modelData]
        onTriggered: panel.dock.changeOption(modelData, !checked)
      }
    }
  }
}
