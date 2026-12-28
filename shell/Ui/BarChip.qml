import QtQuick
import qs.Commons
import qs.Commons as Commons

// What a labelled item on the bar stands on: nothing at rest, a soft tint under
// the pointer and while it's the one in use. A theme can give idle and active
// items their own fill, edge, corner radius, and shadows via [bar] item-* and
// active-item-* tokens.
BorderSurface {
  id: root

  property color ink: Commons.Color.bar.text
  property bool lit: false
  property bool hovered: false

  readonly property bool _hasItemBg: Commons.Color.pick("bar.item-background", "") !== ""
  readonly property bool _hasActiveBg: Commons.Color.pick("bar.active-item-background", "") !== ""
  readonly property color _itemBg: Commons.Color.composed("bar.item-background", "bar.item-background-alpha", "transparent", 1.0)
  readonly property color _activeBg: Commons.Color.composed("bar.active-item-background", "bar.active-item-background-alpha", "transparent", 1.0)
  readonly property real _configuredRadius: Style.tokenNumber("bar", "item-radius", -1)

  borderSpec: Border.barItemSpec(lit ? "active-item-border" : "item-border")
  shadowSpec: Shadow.tokenSpec("bar", lit ? "active-item-shadows" : "item-shadows")
  radius: _configuredRadius >= 0
    ? Math.min(Math.min(999, Math.round(_configuredRadius)), Math.min(width, height) / 2)
    : (Border.isNone(borderSpec) ? Math.max(Style.cornerRadius, Style.space(4)) : Style.cornerRadius)
  color: lit
    ? (_hasActiveBg ? _activeBg : Util.alpha(ink, 0.14))
    : (_hasItemBg ? _itemBg : Util.alpha(ink, hovered ? 0.08 : 0))
  fillGradient: lit
    ? (_hasActiveBg ? Commons.Color.fillGradient("bar.active-item-background", "bar.active-item-background-alpha", "transparent", 1.0) : null)
    : (_hasItemBg ? Commons.Color.fillGradient("bar.item-background", "bar.item-background-alpha", "transparent", 1.0) : null)

  Behavior on color { ColorAnimation { duration: Style.duration(120) } }
}
