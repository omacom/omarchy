import QtQuick
import QtTest
import qs.Commons

TestCase {
  name: "UtilBase64AndStandout"

  function test_decode_base64_empty_and_nullish() {
    compare(Util.decodeBase64(""), "")
    compare(Util.decodeBase64(null), "")
    compare(Util.decodeBase64(undefined), "")
    compare(Util.decodeBase64("   \t\r\n  "), "")
  }

  function test_decode_base64_rfc4648_vectors() {
    compare(Util.decodeBase64("Zg=="), "f")
    compare(Util.decodeBase64("Zm8="), "fo")
    compare(Util.decodeBase64("Zm9v"), "foo")
    compare(Util.decodeBase64("Zm9vYg=="), "foob")
    compare(Util.decodeBase64("Zm9vYmE="), "fooba")
    compare(Util.decodeBase64("Zm9vYmFy"), "foobar")
  }

  function test_decode_base64_unpadded_and_whitespace() {
    compare(Util.decodeBase64("Zg"), "f")
    compare(Util.decodeBase64("Zm8"), "fo")
    compare(Util.decodeBase64(" Zm9v\n\tYmFy \r\n"), "foobar")
  }

  function test_decode_base64_toml_and_utf8() {
    var toml = "background = \"#1a1b26\"\nforeground = \"#c0caf5\"\n"
    compare(
      Util.decodeBase64("YmFja2dyb3VuZCA9ICIjMWExYjI2Igpmb3JlZ3JvdW5kID0gIiNjMGNhZjUiCg=="),
      toml
    )

    var utf8 = "Caf\u00e9 / \u65e5\u672c\u8a9e / \ud83c\udf05 wallpaper.webp\tlabel\n"
    compare(
      Util.decodeBase64("Q2Fmw6kgLyDml6XmnKzoqp4gLyDwn4yFIHdhbGxwYXBlci53ZWJwCWxhYmVsCg=="),
      utf8
    )

    // Invalid UTF-8 bytes become U+FFFD like QString::fromUtf8.
    compare(Util.decodeBase64("/w=="), "\uFFFD")
  }

  function test_decode_base64_invalid_inputs() {
    var invalid = ["A", "A===", "AA=", "Zm9v=", "A=AA", "Zm=v", "====", "==", "not!base64", "Zm9v$bar"]
    for (var i = 0; i < invalid.length; i++) {
      compare(Util.decodeBase64(invalid[i]), "", "invalid base64 returns empty string: " + JSON.stringify(invalid[i]))
    }
  }

  function test_standout_picks_highest_contrast_color() {
    // Dark in the middle left, light elsewhere, and the outer columns cut off on a square screen.
    var shades = { columns: 4, rows: 2, light: [1, 0, 1, 0, 1, 0, 1, 0] }
    var square = { width: 100, height: 100 }
    function pick(x, colors) {
      return Util.standout(colors || ["#000000", "#ffffff"], shades, { x: x, y: 10, width: 30, height: 20 }, square)
    }

    compare(pick(5), "#ffffff")
    compare(pick(60), "#000000")
    compare(pick(5, ["#000000"]), "#000000")
    compare(pick(5, ["#00ffffff", "#ffff00"]), "#ffff00")
    compare(Util.standout(["#000000", "#ffffff"], null, { x: 5, y: 10, width: 30, height: 20 }, square), "#000000")
  }
}
