import QtQuick
import Quickshell
import qs.Commons
import qs.Commons as Commons
import "weather" as Weather

// Exercises weather/Panel.qml's real location editing, debounced geocoding,
// late in-flight response handling, keyboard selection, and commit/pick flows
// against stubbed curl and omarchy-weather-location binaries.
ShellRoot {
  id: test

  property bool failed: false
  property int stageIndex: 0
  property int waitTicks: 0
  property bool sawStaleDuringTok: false

  function check(ok, message) {
    if (!ok) {
      failed = true
      console.log("RESULT fail " + message)
    }
  }

  Connections {
    target: weatherPanel
    function onLocationSuggestionsChanged() {
      if (test.stageIndex === 3 && weatherPanel.locationSuggestions.length > 0) {
        var first = weatherPanel.locationSuggestions[0].name
        if (first === "SlowParis" || first === "Paris")
          test.sawStaleDuringTok = true
      }
    }
  }

  function finish() {
    if (!failed) console.log("RESULT pass")
    Qt.quit()
  }

  Item {
    id: anchor
    width: 40
    height: 24
  }

  Item {
    Weather.Panel {
      id: weatherPanel
      anchorItem: anchor
      bar: QtObject {
        property color foreground: Commons.Color.foreground
        property color barForeground: Commons.Color.foreground
        property string fontFamily: Style.font.family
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

  function field() {
    return weatherPanel.locationInput()
  }

  function advance(nextStage) {
    stageIndex = nextStage
    waitTicks = 0
  }

  // Polling state machine (50ms ticks) so async Process + 300ms debounce
  // transitions complete deterministically without long sleeps.
  Timer {
    id: driver
    interval: 50
    repeat: true
    running: true
    onTriggered: {
      test.waitTicks++
      if (test.waitTicks > 120) {
        test.check(false, "timed out in stage " + test.stageIndex)
        test.finish()
        return
      }

      if (test.stageIndex === 0) {
        // Build lazy KeyboardPanel content once.
        weatherPanel.testEnsureContent()
        if (!test.field()) return
        // Seed initial configured location ("Paris") and enter edit mode.
        weatherPanel.configuredLocationState = { name: "Paris", latitude: 48.8566, longitude: 2.3522 }
        weatherPanel.startEditingLocation()
        test.advance(1)
      } else if (test.stageIndex === 1) {
        // Wait for "Paris" geocode suggestions to arrive after the 300ms debounce.
        if (weatherPanel.locationSuggestions.length === 0) return
        test.check(weatherPanel.locationSuggestions[0].name === "Paris",
          "initial geocode populates Paris suggestion (got " + weatherPanel.locationSuggestions[0].name + ")")
        // Scenario 1: user types a new city and commits immediately during the
        // 300ms debounce window before the new city has been geocoded.
        test.field().text = "Tokyo"
        test.check(weatherPanel.locationSuggestions.length === 0,
          "typing a new city clears stale suggestions immediately (got " + weatherPanel.locationSuggestions.length + ")")
        weatherPanel.commitLocation()
        test.check(weatherPanel.configuredLocationState.name === "Tokyo",
          "committing during debounce saves newly typed Tokyo instead of stale Paris (got " + weatherPanel.configuredLocationState.name + ")")
        test.check(weatherPanel.configuredLocationState.latitude === null && weatherPanel.configuredLocationState.longitude === null,
          "committing an ungeocoded city clears stale coordinates (got " + weatherPanel.configuredLocationState.latitude + "," + weatherPanel.configuredLocationState.longitude + ")")
        // Reset editing state for Scenario 2: late in-flight geocode for old query.
        weatherPanel.cancelEditingLocation()
        weatherPanel.configuredLocationState = { name: "SlowParis", latitude: 48.8566, longitude: 2.3522 }
        weatherPanel.startEditingLocation()
        test.advance(2)
      } else if (test.stageIndex === 2) {
        // Wait until SlowParis geocode request is actively in flight.
        if (!weatherPanel.testGeocodeProc.running || weatherPanel.geocodeActiveQuery !== "SlowParis") return
        // Type "Tok" while SlowParis is still in flight; SlowParis will finish
        // after ~350ms, and "Tok"'s debounce (300ms) will queue geocodePendingQuery.
        test.field().text = "Tok"
        test.check(weatherPanel.locationSuggestions.length === 0,
          "typing Tok while SlowParis is in flight leaves no stale suggestions")
        test.advance(3)
      } else if (test.stageIndex === 3) {
        // While SlowParis is still running or just finished, SlowParis must
        // NEVER appear in locationSuggestions. Wait for "Tok" suggestions to arrive.
        if (weatherPanel.locationSuggestions.length > 0) {
          var first = weatherPanel.locationSuggestions[0].name
          test.check(first !== "SlowParis" && first !== "Paris",
            "late SlowParis geocode response is discarded after user typed Tok (got " + first + ")")
          if (first === "Tokyo") {
            test.check(!test.sawStaleDuringTok,
              "late SlowParis geocode response never populated locationSuggestions after Tok was typed")
            test.check(weatherPanel.locationSuggestions.length >= 2 && weatherPanel.locationSuggestions[1].name === "Tokushima",
              "pending Tok geocode runs after late SlowParis finishes and populates matching suggestions")
            // Scenario 3: keyboard Down + Enter commits the selected suggestion
            // when suggestions match the current field text.
            weatherPanel.suggestionIndex = 1
            weatherPanel.commitLocation()
            test.check(weatherPanel.configuredLocationState.name === "Tokushima",
              "Enter with matching suggestions commits selected Tokushima (got " + weatherPanel.configuredLocationState.name + ")")
            test.check(weatherPanel.configuredLocationState.latitude === 34.0703 && weatherPanel.configuredLocationState.longitude === 134.5548,
              "Enter with matching suggestions preserves selected coordinates")
            // Scenario 4: mouse click pickSuggestion & clearing below 2 chars.
            weatherPanel.cancelEditingLocation()
            weatherPanel.configuredLocationState = { name: "Tok", latitude: null, longitude: null }
            weatherPanel.startEditingLocation()
            test.advance(4)
          }
        }
      } else if (test.stageIndex === 4) {
        if (weatherPanel.locationSuggestions.length < 2) return
        // Pick first suggestion via mouse click path.
        weatherPanel.pickSuggestion(weatherPanel.locationSuggestions[0])
        test.check(weatherPanel.configuredLocationState.name === "Tokyo"
          && weatherPanel.configuredLocationState.latitude === 35.6762
          && weatherPanel.configuredLocationState.longitude === 139.6503,
          "pickSuggestion saves clicked suggestion with its coordinates")
        // Re-enter edit mode, wait for suggestions, then shorten to 1 char and commit.
        weatherPanel.cancelEditingLocation()
        weatherPanel.configuredLocationState = { name: "Paris", latitude: 48.8566, longitude: 2.3522 }
        weatherPanel.startEditingLocation()
        test.advance(5)
      } else if (test.stageIndex === 5) {
        if (weatherPanel.locationSuggestions.length === 0) return
        test.field().text = "X"
        test.check(weatherPanel.locationSuggestions.length === 0,
          "shortening input below 2 chars clears suggestions immediately")
        weatherPanel.commitLocation()
        test.check(weatherPanel.configuredLocationState.name === "X"
          && weatherPanel.configuredLocationState.latitude === null
          && weatherPanel.configuredLocationState.longitude === null,
          "committing a 1-char input saves that input instead of stale Paris")
        test.advance(6)
      } else if (test.stageIndex === 6) {
        // Give the final locationSaveProc a tick to flush its log.
        if (test.waitTicks < 4) return
        test.finish()
      }
    }
  }
}
