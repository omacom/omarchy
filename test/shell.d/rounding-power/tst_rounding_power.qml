import QtQuick
import QtTest
import qs.Commons
import "qs/Commons/BorderGeometry.js" as Geometry

TestCase {
  name: "RoundingPowerAndBorderGeometry"

  function test_style_rounding_power_option() {
    var accepted = [1, 1.5, 2, 4, 10]
    for (var i = 0; i < accepted.length; i++) {
      Style.applyRoundingPowerOption({ float: accepted[i] })
      compare(Style.cornerRoundingPower, accepted[i], "Style accepts rounding power " + accepted[i])
    }

    var clamped = [[0, 1], [0.5, 1], [11, 10]]
    for (var j = 0; j < clamped.length; j++) {
      Style.applyRoundingPowerOption({ float: clamped[j][0] })
      compare(Style.cornerRoundingPower, clamped[j][1], "Style clamps out-of-range power " + clamped[j][0])
    }

    var invalid = [null, {}, { float: null }, { float: "1" }, { int: 1 }]
    for (var k = 0; k < invalid.length; k++) {
      Style.applyRoundingPowerOption(invalid[k])
      compare(Style.cornerRoundingPower, 10, "Style preserves previous power for " + JSON.stringify(invalid[k]))
    }
  }

  function test_style_batch_options_json() {
    Style.applyBatchOptionsJson(
      JSON.stringify({ option: "decoration:rounding", int: 8 }) + "\n\n" +
      JSON.stringify({ option: "decoration:rounding_power", float: 3.5 }) + "\n\n" +
      JSON.stringify({ option: "animations:enabled", bool: false })
    )
    compare(Style.cornerRadius, 8, "batch refresh applies rounding")
    compare(Style.cornerRoundingPower, 3.5, "batch refresh applies rounding_power")
    compare(Style.hyprlandReduceMotion, true, "batch refresh applies animations:enabled")
  }

  function test_border_geometry_chamfers_and_insets() {
    compare(
      Geometry.surfacePath(100, 50, 10, 1),
      "M 10 0 L 90 0 L 100 10 L 100 40 L 90 50 L 10 50 L 0 40 L 0 10 L 10 0 Z",
      "power one produces exact chamfers"
    )

    var powers = [1, 3]
    for (var i = 0; i < powers.length; i++) {
      var power = powers[i]
      var outer = Geometry.surfacePath(100, 50, 10, power)
      var inner = Geometry.surfacePath(100, 50, 10, power, 2)
      verify(
        Geometry.borderPaths(100, 50, 10, { top: 2, right: 2, bottom: 2, left: 2 }, power)[0].startsWith(outer),
        "power " + power + " fill meets the border's outer edge"
      )
      verify(
        inner.startsWith("M ") && !inner.includes("NaN") && inner !== outer,
        "power " + power + " fill can stop at a translucent border's inner edge"
      )
    }

    // 100x24 leaves no room for the chamfer correction. The last border covers everything.
    var holes = [[100, 50, 10, 1, 2], [100, 50, 10, 3, 2], [100, 24, 11, 1, 3]]
    for (var j = 0; j < holes.length; j++) {
      var width = holes[j][0]
      var height = holes[j][1]
      var radius = holes[j][2]
      var p = holes[j][3]
      var inset = holes[j][4]
      var corner = Geometry.surfacePath(width, height, radius, p, inset).split(" ").slice(1, 3).join(" ")
      var hole = Geometry.borderPaths(width, height, radius, { top: inset, right: inset, bottom: inset, left: inset }, p)[0].split("Z M ")[1]
      verify(hole.includes(corner), "power " + p + " fill meets the hole in a " + inset + "px border on " + width + "x" + height)
    }

    compare(Geometry.surfacePath(20, 20, 4, 1, 10), "", "a border that covers the surface leaves no fill")
    compare(Geometry.surfacePath(100, 50, 10), Geometry.surfacePath(100, 50, 10, 2), "default power retains circular arc geometry")
  }

  function test_border_geometry_bevel_and_stripes() {
    var bevels = [
      ["bevel(#fff #000)", [{ light: "#fff", dark: "#000" }], "two colors make one ring"],
      ["bevel(#fff #ddd #888 #000)", [{ light: "#fff", dark: "#000" }, { light: "#ddd", dark: "#888" }], "four colors make an outer and an inner ring"],
      ["bevel(#fff #888 #000)", [], "three colors are not a bevel"],
      ["#fff #000 45deg", [], "a gradient is not a bevel"]
    ]
    for (var i = 0; i < bevels.length; i++) {
      compare(
        JSON.stringify(Geometry.bevelRings(Geometry.bevelColors(bevels[i][0]))),
        JSON.stringify(bevels[i][1]),
        bevels[i][2]
      )
    }

    var stripeCases = [
      ["stripes(#ffffff #eeeeee)", 1],
      ["stripes(#ffffff #eeeeee 2)", 2],
      ["stripes(#ffffff red 2)", undefined],
      ["stripes(#ffffff #eeeeee 0)", undefined]
    ]
    for (var j = 0; j < stripeCases.length; j++) {
      var parsed = Geometry.stripes(stripeCases[j][0])
      var expected = stripeCases[j][1]
      compare(parsed ? parsed.size : undefined, expected, stripeCases[j][0] + " is " + (expected ? expected + "px lines" : "refused"))
    }
  }

  function test_border_geometry_superellipse() {
    var effectiveCases = [[10, 1, 5], [10, 2, 10], [6, 3, 9], [10, 4, 20]]
    for (var i = 0; i < effectiveCases.length; i++) {
      compare(
        Geometry.effectiveRadius(effectiveCases[i][0], effectiveCases[i][1]),
        effectiveCases[i][2],
        "power " + effectiveCases[i][1] + " matches Hyprland's effective radius"
      )
    }
    compare(Geometry.effectiveRadius(10, 0.5), 5, "out-of-range power clamps to the compositor minimum")

    var powers = [1.5, 3, 4, 10]
    for (var j = 0; j < powers.length; j++) {
      var power = powers[j]
      var boundary = Geometry.borderBoundary(
        0, 0, 100, 50,
        { tlrx: 10, tlry: 10, trrx: 10, trry: 10, brrx: 10, brry: 10, blrx: 10, blry: 10 },
        power
      )
      var points = Geometry.cornerPoints(boundary, 0)
      verify(
        points.every(function(p) {
          return Math.abs(Math.pow((p.x - 90) / 10, power) + Math.pow((10 - p.y) / 10, power) - 1) < 1e-8
        }),
        "power " + power + " samples match Hyprland's superellipse equation"
      )
      verify(points.length < 100, "power " + power + " has bounded practical geometry size")
    }
  }
}
