import QtQuick
import qs.Ui
import qs.Commons
import qs.Commons as Commons
import "Model.js" as Model

// Wi-Fi band selection: section header with Automatic toggle and collapsible
// per-band pills. Only shown on Wi-Fi when multiple bands are available or a
// pin is active.
Column {
  id: section
  spacing: Style.space(12)

  required property color foreground
  required property string fontFamily
  required property string sectionTitle
  required property string bandCurrent
  required property string bandEffective
  required property bool bandPinned
  required property bool bandBusy
  required property bool bandPillsVisible
  required property var bandAvailable
  required property bool cursorActive
  required property string focusSection
  required property bool bandAutoFocused
  required property int bandIndex

  property alias bandRow: bandRow

  signal autoToggled()
  signal autoHovered()
  signal bandChosen(string band)
  signal bandHovered(int slot)

  PanelSeparator {
    foreground: section.foreground
  }

  Column {
    width: parent.width
    spacing: Style.space(10)

    // "Automatic" rides on the header line rather than under the pills: it
    // qualifies the whole row, and at header scale it reads as a modifier
    // instead of competing with the band choices for attention.
    Item {
      width: parent.width
      implicitHeight: Math.max(bandHeader.implicitHeight, bandAutoRow.implicitHeight)

      PanelSectionHeader {
        id: bandHeader
        text: section.sectionTitle
        foreground: section.foreground
        fontFamily: section.fontFamily
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
      }

      Row {
        id: bandAutoRow
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        spacing: Style.space(6)

        PanelSectionHeader {
          id: bandAutoLabel
          text: Commons.I18n.t("network.automatic")
          foreground: section.foreground
          fontFamily: section.fontFamily
          anchors.verticalCenter: parent.verticalCenter
        }

        // Sized off the label rather than the theme's control height so it
        // reads as part of the header, and centred on the label's *glyphs*:
        // PanelSectionHeader carries topPadding to protect Nerd Font
        // overshoot, which pushes its text below its own box centre, so a
        // plain verticalCenter would sit the switch visibly high.
        ToggleSwitch {
          id: bandAutoSwitch
          trackHeight: Math.round(bandAutoLabel.font.pixelSize * 1.2)
          cursorPad: Style.space(3)
          anchors.verticalCenter: bandAutoLabel.verticalCenter
          anchors.verticalCenterOffset: Math.round(bandAutoLabel.topPadding / 2)
          checked: !section.bandPinned
          busy: section.bandBusy
          hasCursor: section.cursorActive && section.focusSection === "band" && section.bandAutoFocused
          foreground: section.foreground
          onToggled: section.autoToggled()

          onHovered: function(isHovered) {
            if (isHovered) section.autoHovered()
          }

          PanelToolTip {
            visible: bandAutoSwitch.containsMouse
            text: section.bandPinned
              ? Commons.I18n.t("network.bandAutoTooltip")
              : Commons.I18n.t("network.stayOnBand").arg(Model.bandLabel(section.bandCurrent, Commons.I18n.t, Commons.I18n.formatNumber))
            fontFamily: section.fontFamily
          }
        }
      }
    }

    // Collapsing container: the pills animate their height so toggling
    // Automatic slides the sections below into place instead of snapping.
    // `visible` only drops at a real zero, which keeps the row rendered for
    // the whole animation and takes it out of the Column's spacing once
    // it's actually gone.
    Item {
      id: bandPillsClip
      width: parent.width
      clip: true
      visible: height > 0
      height: section.bandPillsVisible ? bandRow.implicitHeight : 0
      opacity: section.bandPillsVisible ? 1 : 0

      Behavior on height {
        NumberAnimation { duration: Style.duration(140); easing.type: Easing.OutCubic }
      }
      Behavior on opacity {
        NumberAnimation { duration: Style.duration(140); easing.type: Easing.OutCubic }
      }

      Row {
        id: bandRow
        width: parent.width
        spacing: Style.space(6)

        readonly property int count: Math.max(1, section.bandAvailable.length)
        readonly property real cellWidth: (width - spacing * (count - 1)) / count

        // Wrapper takes modelData/index from the Repeater's delegate
        // context, which doesn't bind into nested `component` declarations,
        // and passes them down explicitly -- same shape as the network
        // list delegate.
        Repeater {
          model: section.bandAvailable

          delegate: Item {
            required property var modelData
            required property int index
            width: bandRow.cellWidth
            height: bandPill.implicitHeight

            BandPill {
              id: bandPill
              band: modelData
              slot: index
              width: parent.width
            }
          }
        }
      }
    }
  }

  // One Wi-Fi band pill. `active` (fill) is the band actually in use and
  // `selected` (bold) is the pinned choice; with Automatic on nothing is
  // pinned, so only the live band lights up and the two can no longer read as
  // a contradiction. They land on the same pill once a band is pinned.
  component BandPill: Button {
    id: pill
    required property string band
    required property int slot

    text: Model.bandLabel(band, Commons.I18n.t, Commons.I18n.formatNumber)
    tooltipText: Model.bandTooltip(band, Commons.I18n.t, Commons.I18n.formatNumber)
    fontSize: Style.font.bodySmall
    foreground: section.foreground
    fontFamily: section.fontFamily
    horizontalPadding: Style.spacing.controlPaddingX
    verticalPadding: Style.spacing.controlPaddingY + Style.space(2)
    bordered: true

    active: section.bandCurrent === band
    selected: section.bandEffective === band
    hasCursor: section.cursorActive && section.focusSection === "band"
      && !section.bandAutoFocused && section.bandIndex === slot

    onClicked: section.bandChosen(band)

    onHovered: function(isHovered) {
      if (isHovered) section.bandHovered(pill.slot)
    }
  }
}
