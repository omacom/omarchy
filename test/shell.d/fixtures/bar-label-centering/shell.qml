import QtQuick
import Quickshell
import qs.Commons
import qs.Ui

// A bar label puts the middle of its figures' ink on the bar's middle. The ink
// is measured a hundred times larger, since Qt rounds tight bounds out to whole
// pixels at bar sizes, which puts the figures low. Checked again after a theme
// resize, so the offset follows the font it is drawn in.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property real tolerance: 0.05
  property var failures: []

  function fail(message) {
    failures.push(String(message))
  }

  function shellQuote(value) {
    return "'" + String(value).replace(/'/g, "'\\''") + "'"
  }

  function writeResult() {
    var payload = JSON.stringify({ ok: failures.length === 0, failures: failures })
    if (resultPath) {
      Quickshell.execDetached(["bash", "-lc", "printf '%s' " + shellQuote(payload) + " > " + shellQuote(resultPath)])
    }
  }

  // The visible Text a button draws. Item has a text property of its own, so
  // match on textFormat.
  function labelOf(item, text) {
    for (var i = 0; i < item.children.length; i++) {
      var child = item.children[i]
      if (child.textFormat !== undefined && child.visible && (text === undefined || child.text === text)) return child
      var nested = labelOf(child, text)
      if (nested) return nested
    }
    return null
  }

  function checkFigures(button, name, text) {
    var label = labelOf(button, text)
    if (!label) {
      fail(name + " draws no text label")
      return
    }
    figureProbe.font.family = label.font.family
    figureProbe.font.weight = label.font.weight
    figureProbe.font.pixelSize = label.font.pixelSize * 100
    var ink = figureProbe.tightBoundingRect
    var error = label.mapToItem(button, 0, label.baselineOffset + (ink.y + ink.height / 2) / 100).y - button.height / 2
    if (Math.abs(error) > tolerance) {
      fail(name + " (" + label.font.family + " " + label.font.pixelSize + "px) figures sit " + error.toFixed(3) + "px off the bar's middle")
    }
  }

  // Opt-outs keep their line box centered instead.
  function checkLineBox(button, name) {
    var label = labelOf(button)
    if (!label) {
      fail(name + " draws no text label")
      return
    }
    var error = label.y + label.height / 2 - button.height / 2
    if (Math.abs(error) > tolerance) {
      fail(name + " line box sits " + error.toFixed(3) + "px off the button's middle")
    }
  }

  function checkAll(when) {
    checkFigures(clock, "clock " + when)
    checkFigures(keyboard, "keyboard layout " + when)
    checkFigures(percentage, "battery percentage " + when, "100%")
    checkFigures(captionPercentage, "caption percentage " + when, "12%")
    checkLineBox(boxed, "a label that opts out of figure centering " + when)
    checkLineBox(vertical, "a label on a vertical bar " + when)
    checkLineBox(twoLines, "a label of two lines " + when)
  }

  function run() {
    checkAll("at the default size")
    Style.fontBaseSize = 16
    Qt.callLater(function() {
      var label = labelOf(clock)
      if (!label || label.font.pixelSize !== 16) fail("the theme resize did not reach the clock label: " + (label ? label.font.pixelSize : "none"))
      else checkAll("after a theme resize")
      Style.fontBaseSize = 12
      writeResult()
      quitter.start()
    })
  }

  Item { id: host; width: 400; height: 200 }

  TextMetrics { id: figureProbe; text: "0" }

  QtObject {
    id: testBar
    property bool vertical: false
    property int barSize: Style.bar.sizeHorizontal
    property string fontFamily: Style.font.family
    property color barForeground: "white"
    property color urgent: "red"
    property bool foregroundAnimationEnabled: false
    function registerClickTarget(target) {}
    function unregisterClickTarget(target) {}
    function hideTooltip(target) {}
    function showTooltip(target, text) {}
  }

  QtObject {
    id: verticalBar
    property bool vertical: true
    property int barSize: Style.bar.sizeVertical
    property string fontFamily: Style.font.family
    property color barForeground: "white"
    property color urgent: "red"
    property bool foregroundAnimationEnabled: false
    function registerClickTarget(target) {}
    function unregisterClickTarget(target) {}
    function hideTooltip(target) {}
    function showTooltip(target, text) {}
  }

  WidgetButton { id: clock; parent: host; bar: testBar; text: "12:45" }
  WidgetButton { id: keyboard; parent: host; bar: testBar; text: "EN"; fontSize: Style.font.caption }
  BarIconButton { id: percentage; parent: host; bar: testBar; text: "󰁹"; labelText: "100%"; slotSize: Style.bar.iconSlot * 2 }
  BarIconButton { id: captionPercentage; parent: host; bar: testBar; text: "󰁹"; labelText: "12%"; fontSize: Style.font.caption; slotSize: Style.bar.iconSlot * 2 }
  WidgetButton { id: boxed; parent: host; bar: testBar; text: "EN"; fontSize: Style.font.caption; centerFigures: false }
  WidgetButton { id: vertical; parent: host; bar: verticalBar; text: "12" }
  WidgetButton { id: twoLines; parent: host; bar: testBar; text: "1\n2" }

  Timer {
    interval: 1
    running: true
    onTriggered: {
      try {
        root.run()
      } catch (error) {
        root.fail("bar label centering fixture threw: " + error)
        root.writeResult()
        quitter.start()
      }
    }
  }

  Timer { id: quitter; interval: 50; onTriggered: Qt.quit() }
}
