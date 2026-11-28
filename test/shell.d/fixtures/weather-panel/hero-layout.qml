import QtQuick
import Quickshell
import qs.Commons
import "weather" as Weather

ShellRoot {
  id: test
  property Item content
  property int iconAtDefault
  property int tempAtDefault
  property bool failed: false

  function check(ok, message) {
    if (!ok) {
      failed = true
      console.log("RESULT fail " + message)
    }
  }

  function bounds(item) {
    const start = item.mapToItem(content.testColumn, 0, 0)
    const end = item.mapToItem(content.testColumn, item.width, item.height)
    return Qt.rect(start.x, start.y, end.x - start.x, end.y - start.y)
  }

  Item {
    Weather.Panel {
      id: weather
      bar: QtObject {
        property color foreground: "white"
        property color barForeground: "white"
        property color urgent: "red"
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

  Timer {
    interval: 250
    running: true
    onTriggered: {
      Style.fontBaseSize = 12
      weather.configuredLocationState = { name: "Jakarta", latitude: -6.2, longitude: 106.8 }
      weather.label = "⛅"
      weather.dailyForecastReport = {
        current: {
          temperature_2m: -20, apparent_temperature: -33, relative_humidity_2m: 65,
          wind_speed_10m: 112, weather_code: 2, is_day: 1
        },
        daily: {
          time: ["2099-01-01", "2099-01-02", "2099-01-03", "2099-01-04"],
          weather_code: [2, 3, 61, 1],
          temperature_2m_max: [-10, -11, -12, -13],
          temperature_2m_min: [-24, -24, -23, -25]
        }
      }
      test.content = weather.testOpen()
      Qt.callLater(() => {
        test.iconAtDefault = test.content.testIcon.font.pixelSize
        test.tempAtDefault = test.content.testTemperature.font.pixelSize
        Style.fontBaseSize = 9
        capped.start()
      })
    }
  }

  Timer {
    id: capped
    interval: 100
    onTriggered: {
      check(content.testIcon.font.pixelSize < iconAtDefault, "hero icon follows text size")
      check(content.testTemperature.font.pixelSize < tempAtDefault, "temperature follows text size")

      Style.fontBaseSize = 12
      weather.testLimitWidth(310)
      Qt.callLater(() => {
        const left = bounds(content.testLeft)
        const right = bounds(content.testRight)
        const forecast = bounds(content.testForecast)
        const width = content.testColumn.width
        check(left.x + left.width < right.x, "the hero halves keep a positive gap")
        check(left.x >= -0.5 && right.x + right.width <= width + 0.5, "hero fits the popup")
        check(content.testForecast.visible && content.testForecast.children.length > 1, "forecast is populated")
        check(forecast.x >= -0.5 && forecast.x + forecast.width <= width + 0.5, "forecast fits the popup")
        if (!test.failed) console.log("RESULT pass")
        Qt.quit()
      })
    }
  }
}
