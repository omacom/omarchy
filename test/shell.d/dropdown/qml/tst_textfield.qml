import QtQuick
import QtTest
import "qs/Ui"

Item {
  id: scene
  width: 320
  height: 120

  Component {
    id: fieldComponent
    TextField { width: 240 }
  }

  TestCase {
    name: "TextFieldTrailingPadding"
    when: windowShown

    function test_trailing_padding_ltr_and_rtl() {
      var field = createTemporaryObject(fieldComponent, scene)
      verify(field !== null)
      var baseLeft = field.leftPadding
      var baseRight = field.rightPadding

      field.trailingPadding = 34
      compare(field.leftPadding, baseLeft, "LTR keeps normal leftPadding")
      compare(field.rightPadding, baseRight - field.horizontalPadding + 34, "LTR applies trailingPadding to rightPadding")

      field.trailingPadding = 2
      compare(field.leftPadding, baseLeft, "trailingPadding below horizontalPadding keeps leftPadding")
      compare(field.rightPadding, baseRight, "trailingPadding below horizontalPadding never shrinks rightPadding")

      field.trailingPadding = 34
      field.LayoutMirroring.enabled = true
      compare(field.leftPadding, baseLeft - field.horizontalPadding + 34, "RTL mirrors trailingPadding onto leftPadding")
      compare(field.rightPadding, baseRight, "RTL keeps normal rightPadding")
    }

    function _lum(r, g, b) {
      function ch(c) { return c <= 0.03928 ? c / 12.92 : Math.pow((c + 0.055) / 1.055, 2.4) }
      return 0.2126 * ch(r) + 0.7152 * ch(g) + 0.0722 * ch(b)
    }

    function _contrastOver(fg, bg) {
      var a = fg.a
      var r = fg.r * a + bg.r * (1 - a)
      var g = fg.g * a + bg.g * (1 - a)
      var b = fg.b * a + bg.b * (1 - a)
      var l1 = _lum(r, g, b)
      var l2 = _lum(bg.r, bg.g, bg.b)
      return (Math.max(l1, l2) + 0.05) / (Math.min(l1, l2) + 0.05)
    }

    function test_placeholder_weaker_than_typed_text_on_light_and_dark_themes() {
      var cases = [
        { name: "catppuccin-latte", fg: Qt.color("#4c4f69"), bg: Qt.color("#eff1f5") },
        { name: "rose-pine",        fg: Qt.color("#575279"), bg: Qt.color("#faf4ed") },
        { name: "white",            fg: Qt.color("#000000"), bg: Qt.color("#ffffff") },
        { name: "tokyo-night",      fg: Qt.color("#a9b1d6"), bg: Qt.color("#1a1b26") }
      ]
      for (var i = 0; i < cases.length; i++) {
        var tc = cases[i]
        var field = createTemporaryObject(fieldComponent, scene, { foreground: tc.fg })
        verify(field !== null)
        var textContrast = _contrastOver(field.color, tc.bg)
        var placeholderContrast = _contrastOver(field.placeholderTextColor, tc.bg)
        verify(placeholderContrast < textContrast,
          tc.name + ": placeholder contrast (" + placeholderContrast.toFixed(2) + ") must be weaker than typed text (" + textContrast.toFixed(2) + ")")
      }
    }
  }
}
