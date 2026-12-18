import QtQuick
import Quickshell
import qs.Commons
import qs.Commons as Commons
import "weather" as Weather

ShellRoot {
  id: test
  property bool failed: false
  function check(ok, message) {
    if (!ok) {
      failed = true
      console.log("RESULT fail " + message)
    }
  }

  Item {
    Weather.Panel {
      id: panel
      bar: QtObject {
        property color foreground: Commons.Color.foreground
        property color barForeground: Commons.Color.foreground
        property color urgent: Commons.Color.urgent
        property string fontFamily: "DejaVu Sans Mono"
        property string position: "top"
        property int barSize: 24
        property bool vertical: false
        property bool foregroundAnimationEnabled: false
        property var activePopout: null
        function requestPopout(owner) { activePopout = owner }
        function releasePopout(owner) { activePopout = null }
        function registerClickTarget(target) {}
        function unregisterClickTarget(target) {}
        function hideTooltip(target) {}
        function showTooltip(target, text) {}
      }
    }
  }

  property int iconAt12: 0
  property int tempAt12: 0

  Timer {
    interval: 250
    running: true
    onTriggered: {
      test.check(panel.testEnsureContent() !== null, "weather panel content builds on demand")
      Style.fontBaseSize = 12
      panel.label = "󰖕"
      panel.configuredLocationState = { name: "Jakarta", latitude: -6.2, longitude: 106.8 }
      panel.report = {
        current_condition: [{
          temp_C: "30",
          temp_F: "86",
          FeelsLikeC: "33",
          FeelsLikeF: "91",
          windspeedKmph: "12",
          windspeedMiles: "7",
          humidity: "65",
          weatherCode: "116"
        }],
        nearest_area: [{
          areaName: [{ value: "Jakarta" }],
          country: [{ value: "Indonesia" }]
        }]
      }
      panel.dailyForecastReport = {
        current: {
          temperature_2m: 30,
          apparent_temperature: 33,
          relative_humidity_2m: 65,
          wind_speed_10m: 12,
          weather_code: 2,
          is_day: 1
        },
        daily: {
          time: ["2099-01-01", "2099-01-02", "2099-01-03", "2099-01-04"],
          weather_code: [2, 3, 61, 1],
          temperature_2m_max: [31, 30, 29, 32],
          temperature_2m_min: [24, 24, 23, 25]
        }
      }
      step12.start()
    }
  }

  Timer {
    id: step12
    interval: 100
    onTriggered: {
      test.iconAt12 = panel.testHeroIcon ? panel.testHeroIcon.font.pixelSize : 0
      test.tempAt12 = panel.testTempBig ? panel.testTempBig.font.pixelSize : 0
      test.checkHero("12px")
      Style.fontBaseSize = 10
      step10.start()
    }
  }

  Timer {
    id: step10
    interval: 100
    onTriggered: {
      var iconAt10 = panel.testHeroIcon ? panel.testHeroIcon.font.pixelSize : 0
      var tempAt10 = panel.testTempBig ? panel.testTempBig.font.pixelSize : 0
      test.check(iconAt10 < test.iconAt12,
        "hero icon scales with fontBaseSize (12px=" + test.iconAt12 + ", 10px=" + iconAt10 + ")")
      test.check(tempAt10 < test.tempAt12,
        "hero temperature scales with fontBaseSize (12px=" + test.tempAt12 + ", 10px=" + tempAt10 + ")")
      test.checkHero("10px")
      if (!test.failed) console.log("RESULT pass")
      Qt.quit()
    }
  }

  function checkHero(label) {
    var col = panel.testWeatherColumn
    var left = panel.testHeroLeft
    var right = panel.testHeroRight
    var forecast = panel.testForecastRow
    check(col !== null && left !== null && right !== null, label + ": hero items mounted")
    if (!col || !left || !right) return

    var leftPos = left.mapToItem(col, 0, 0)
    var rightPos = right.mapToItem(col, 0, 0)
    var leftRightEdge = leftPos.x + left.width
    var rightLeftEdge = rightPos.x
    var gap = rightLeftEdge - leftRightEdge
    var minGap = Style.space(12)

    check(gap >= minGap - 0.5,
      label + ": hero left and right keep >= " + minGap + "px gap (leftRight=" + leftRightEdge + ", rightLeft=" + rightLeftEdge + ", gap=" + gap + ")")
    check(rightPos.x + right.width <= col.width + 0.5,
      label + ": hero right fits inside column (" + (rightPos.x + right.width) + " <= " + col.width + ")")
    if (forecast && forecast.visible) {
      check(forecast.width <= col.width + 0.5,
        label + ": forecast row fits inside column (" + forecast.width + " <= " + col.width + ")")
    }
  }
}
