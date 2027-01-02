import QtQuick
import Quickshell
import qs.Commons
import "weather" as Weather

ShellRoot {
  id: test
  property Item content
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
      check(content.testIcon.font.pixelSize === 64, "default hero icon size")
      check(content.testTemperature.font.pixelSize === 56, "default temperature size")
      Style.fontBaseSize = 9
      smallText.start()
    }
  }

  Timer {
    id: smallText
    interval: 100
    onTriggered: {
      check(content.testIcon.font.pixelSize < 64, "hero icon follows text size")
      check(content.testTemperature.font.pixelSize < 56, "temperature follows text size")
      const left = bounds(content.testLeft)
      check(left.x + left.width < bounds(content.testRight).x, "small text leaves a gap between the hero halves")

      Style.fontBaseSize = 12
      Style.fontOverrides = { "body-small": 40 }
      wide.start()
    }
  }

  Timer {
    id: wide
    interval: 100
    onTriggered: {
      const screenCapped = weather.testCardAtScreenCap()
      check(screenCapped || weather.testCardWidth() > 480, "the popup grows for wide hero content")
      const left = bounds(content.testLeft)
      const right = bounds(content.testRight)
      check(left.x + left.width < right.x, "wide hero halves keep a positive gap")
      check(left.x >= -0.5 && right.x + right.width <= content.testColumn.width + 0.5, "wide hero fits the popup")
      check(screenCapped || Math.abs(right.width - content.testRight.width) < 0.01, "wide hero renders at full size when it fits")
      Style.fontOverrides = {}
      weather.testLimitWidth(310)
      checkLayout.start()
    }
  }

  Timer {
    id: checkLayout
    interval: 100
    onTriggered: {
      const left = bounds(content.testLeft)
      const right = bounds(content.testRight)
      const forecast = bounds(content.testForecast)
      const width = content.testColumn.width
      const heroHeight = Math.max(left.y + left.height, right.y + right.height) - Math.min(left.y, right.y)
      check(left.width > 0 && right.width > 0, "the hero is populated")
      check(content.testLeft.parent.scale < 1, "the capped width scales the hero")
      check(left.x + left.width < right.x, "the hero halves keep a positive gap")
      check(left.x >= -0.5 && right.x + right.width <= width + 0.5, "hero fits the popup")
      check(Math.abs(content.testLeft.parent.height - heroHeight) < 1, "hero reserves only its painted height")
      check(content.testForecast.visible && content.testForecast.children.length > 1 && forecast.width > 0,
        "forecast is populated")
      check(content.testForecast.scale < 1, "the capped width scales the forecast")
      check(forecast.x >= -0.5 && forecast.x + forecast.width <= width + 0.5, "forecast fits the popup")
      check(Math.abs(content.testForecast.parent.height - forecast.height) < 1, "forecast reserves only its painted height")
      if (!test.failed) console.log("RESULT pass")
      Qt.quit()
    }
  }
}
