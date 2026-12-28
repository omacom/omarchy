pragma Singleton
import QtQuick

// Fixed theme tokens avoid loading Quickshell services or user configuration.
QtObject {
  property var styleOverrides: ({})
  property real normalBorderWidth: 1
  property real focusBorderWidth: 1
  property real hoverBorderWidth: 1
  property real normalBorderAlpha: 1
  property real focusBorderAlpha: 1
  property real hoverBorderAlpha: 1
  property real cornerRadius: 0
  property real controlRadius: cornerRadius
  property real fieldRadius: controlRadius
  property real cornerRoundingPower: 2
  function tokenNumber(section, key, fallback) { return fallback }
  property real touchpadScrollFactor: 3.0
  property QtObject spacing: QtObject {
    property int controlHeight: 28
    property int popupRowHeight: 28
    property int dropdownWidth: 240
    property int searchableDropdownWidth: 260
    property int searchablePopupMinHeight: 220
    property int inputPaddingY: 7
    property int rowPaddingX: 12
    property int huge: 18
    property int labelGap: 4
    property int controlPaddingX: 10
    property int controlGap: 8
    property int md: 6
    property int xxs: 2
    property int hairline: 1
  }
  property QtObject font: QtObject {
    property string family: "monospace"
    property int caption: 10
    property int body: 12
  }
  function space(px) { return px }
  function duration(ms) { return 0 }
  function normalStateColor(foreground, accent) { return foreground }
  function focusStateColor(foreground, accent) { return accent }
  function hoverStateColor(foreground, accent) { return accent }
  function hoverFillFor(foreground, accent) { return "#334455" }
  function selectionFillFor(foreground, accent) { return "#445566" }
  function controlFill(focused, hot, foreground, accent) { return "#222222" }
}
