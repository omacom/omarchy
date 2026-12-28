import QtQuick
import qs.Ui
import qs.Commons
import qs.Commons as Commons

// DNS provider selection row (DHCP, Cloudflare/AliDNS, Google, Custom).
Column {
  id: section
  spacing: Style.space(12)

  required property color foreground
  required property string fontFamily
  required property var dnsProviders
  required property string dnsEffective
  required property bool cursorActive
  required property string focusSection
  required property int dnsIndex

  signal providerChosen(string provider)
  signal providerHovered(int index)

  PanelSeparator {
    foreground: section.foreground
  }

  Column {
    width: parent.width
    spacing: Style.space(10)

    PanelSectionHeader {
      text: Commons.I18n.t("network.dnsProvider")
      foreground: section.foreground
      fontFamily: section.fontFamily
    }

    Row {
      id: dnsRow
      width: parent.width
      spacing: Style.space(6)

      readonly property int count: section.dnsProviders.length
      readonly property real cellWidth: (width - spacing * (count - 1)) / count

      Repeater {
        model: section.dnsProviders

        DnsProviderPill {
          required property string modelData
          provider: modelData
          tooltipText: modelData === "DHCP" ? Commons.I18n.t("network.dnsFromDhcp")
            : modelData === "Custom" ? Commons.I18n.t("network.setCustomDns")
            : Commons.I18n.t("network.setDnsTo").arg(modelData)
          width: dnsRow.cellWidth
          onClicked: section.providerChosen(provider)
        }
      }
    }
  }

  // One DNS provider pill. The cursor + current visuals come entirely from
  // CursorSurface; this component just binds them to the panel's cursor
  // state and renders the label/tooltip/click target.
  component DnsProviderPill: Button {
    id: pill
    required property string provider
    required property int index

    text: provider === "Custom" ? Commons.I18n.t("network.dnsCustom") : provider
    fontSize: Style.font.bodySmall
    foreground: section.foreground
    fontFamily: section.fontFamily
    horizontalPadding: Style.spacing.controlPaddingX
    verticalPadding: Style.spacing.controlPaddingY + Style.space(2)
    bordered: true

    // Map the panel's domain semantics onto Button's structural props:
    // `current DNS` is the pill's `active` fill; the keyboard cursor lights
    // up `hasCursor`.
    active: section.dnsEffective === provider
    hasCursor: section.cursorActive && section.focusSection === "dns" && section.dnsIndex === index

    onHovered: function(isHovered) {
      if (isHovered) section.providerHovered(pill.index)
    }
  }
}
