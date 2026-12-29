import QtQuick
import qs.Commons
import qs.Commons as Commons
import "../lib/Ui.js" as Ui
import "../lib/Wordmark.js" as Wordmark

// The closing card itself: a mirrored pattern in the theme's colours running
// into its accent, with the Omarchy wordmark, the name and what is known about
// the machine. Laid out in cells (lib/Ui.js, CARD), so the one on screen and
// the one in a saved picture only differ in how big a cell is.
Item {
  id: face

  property real cell: 16
  property real dpr: Window.window ? Window.window.devicePixelRatio : 1
  property string name: ""
  // Shown, dimmed, for no name; "" leaves it out.
  property string placeholder: ""
  // What the pattern is made from. A change turns the cells over one after
  // another, from the accent's side at first and from the middle after.
  property var cells: []
  property var colors: ({})
  // [{icon, text}] (Ui.cardFacts)
  property var facts: []
  // How far the wordmark, the name and the facts are in, 0 to 1.
  property real written: 1

  // The caret, at this place in the name, and what is selected; -1 for none.
  property int caretAt: -1
  property int selectedFrom: 0
  property int selectedTo: 0
  property bool caretOn: true

  readonly property color accent: colors.accent || Commons.Color.accent
  readonly property color ink: Ui.onColor(accent)
  readonly property var fit: Ui.fitName(Ui.capitals(name === "" && placeholder !== "" ? placeholder : name), facts.length)
  readonly property real factSize: Ui.factSize(facts)
  // The layout is for a font as wide as Omarchy's; a wider one is set smaller.
  readonly property real narrow: Math.min(1, 0.6 / Math.max(0.1, digit.advanceWidth / 100))
  TextMetrics { id: digit; font.family: Style.font.family; font.pixelSize: 100; font.weight: Font.ExtraBold; text: "0" }

  readonly property rect nameArea: Qt.rect(Ui.CARD.x * cell, fit.lines[0].y * cell, Ui.CARD.room * cell,
    (fit.lines[fit.lines.length - 1].y - fit.lines[0].y + fit.size) * cell)

  width: Ui.CARD.w * cell
  height: Ui.CARD.h * cell

  function snap(v) { return Math.round(v * dpr) / dpr; }
  // Its own stretch of `written`.
  function stage(from, span) { return Math.max(0, Math.min(1, (written - from) / span)); }

  // ------------------------------------------------------------ the pattern

  property var before: []
  property var after: []
  property bool opening: true
  property real turn: 1
  function show(next, animated) {
    turning.stop();
    opening = after.length === 0;
    before = after;
    after = next;
    turn = 1;
    if (animated) turning.start();
  }
  property bool animated: false
  onCellsChanged: show(cells, animated)
  Component.onCompleted: if (!after.length) show(cells, false)
  NumberAnimation {
    id: turning
    target: face
    property: "turn"
    from: 0
    to: 1
    duration: Style.duration(face.opening ? 900 : 620)
  }

  Rectangle { anchors.fill: parent; color: face.accent }
  Rectangle {
    width: Ui.CARD.split * face.cell
    height: parent.height
    color: face.colors.background || Commons.Color.background
  }
  Repeater {
    model: Ui.CARD.split * Ui.CARD.h
    delegate: Rectangle {
      required property int index
      readonly property int column: index % Ui.CARD.split
      readonly property int row: Math.floor(index / Ui.CARD.split)
      readonly property int was: face.before.length ? face.before[index] : -1
      readonly property int now: face.after.length ? face.after[index] : -1
      readonly property real wait: 0.7 * (face.opening
        ? 0.72 * (Ui.CARD.split - 1 - column) / (Ui.CARD.split - 1) + 0.28 * Math.abs(row - 9) / 9
        : Math.hypot((column - 6) / 6, (row - 9) / 9) / Math.SQRT2)
      readonly property real turned: was === now ? 1 : Math.max(0, Math.min(1, (face.turn - wait) / 0.3))
      readonly property int shown: turned < 0.5 ? was : now
      x: column * face.cell
      y: row * face.cell
      width: face.cell
      height: face.cell
      visible: shown >= 0
      color: shown <= 0 ? face.accent : face.colors["color" + shown] || face.accent
      scale: turned === 1 ? 1 : Math.abs(1 - 2 * turned)
    }
  }
  // The accent carries on around the pattern.
  Repeater {
    model: 3
    delegate: Rectangle {
      required property int index
      readonly property real edge: Math.max(1, Math.round(face.cell * face.dpr * 0.11)) / face.dpr
      y: index === 1 ? face.height - edge : 0
      width: index === 2 ? edge : Ui.CARD.split * face.cell
      height: index === 2 ? face.height : edge
      color: face.accent
    }
  }

  // ------------------------------------------------------------ the words

  PixelArt {
    runs: Ui.pixelRuns(Wordmark.ROWS)
    columns: Wordmark.COLUMNS
    rows: Wordmark.ROWS.length
    size: Ui.CARD.mark * face.cell
    dpr: face.dpr
    x: face.snap(Ui.CARD.x * face.cell)
    y: face.snap(1.5 * face.cell)
    color: face.ink
    opacity: face.stage(0, 0.3)
  }

  Repeater {
    id: nameLines
    model: face.fit.lines
    delegate: Item {
      id: line
      required property var modelData
      required property int index
      readonly property real letter: face.fit.size * face.cell * face.narrow
      readonly property real into: face.stage(0.12 + 0.1 * index, 0.4)
      // From the line's start to a place in it.
      function at(place) {
        const n = Math.max(0, Math.min(modelData.text.length, place - modelData.from));
        return n ? upTo.advanceWidth(modelData.text.slice(0, n)) : 0;
      }
      readonly property int end: modelData.from + modelData.text.length
      // Letters stand a little in from where they start, more so the
      // bigger they are: moved out, so their edge is on the margin.
      x: Ui.CARD.x * face.cell - (modelData.text ? ink.tightBoundingRect.x : 0)
      y: (modelData.y + 0.35 * (1 - into)) * face.cell
      width: Ui.CARD.room * face.cell
      height: face.fit.size * face.cell
      opacity: into

      FontMetrics { id: upTo; font: words.font }
      TextMetrics { id: ink; font: words.font; text: line.modelData.text.slice(0, 1) }
      Rectangle {
        readonly property int from: Math.max(face.selectedFrom, line.modelData.from)
        readonly property int to: Math.min(face.selectedTo, line.end)
        visible: face.caretAt >= 0 && face.name !== "" && to > from
        x: visible ? line.at(from) : 0
        width: visible ? line.at(to) - x : 0
        height: parent.height
        color: face.ink
        opacity: 0.25
      }
      Text {
        id: words
        height: parent.height
        verticalAlignment: Text.AlignVCenter
        text: line.modelData.text
        textFormat: Text.PlainText
        color: face.ink
        opacity: face.name === "" ? 0.45 : 1
        font.family: Style.font.family
        font.pixelSize: line.letter
        font.weight: Font.ExtraBold
        font.letterSpacing: -0.04 * line.letter
        renderType: Text.CurveRendering
      }
      Rectangle {
        readonly property int place: face.name === "" ? 0 : face.caretAt
        visible: face.caretAt >= 0 && face.caretOn && face.selectedFrom === face.selectedTo
            && place >= line.modelData.from && place <= line.end
        x: visible ? face.snap(line.at(place)) : 0
        y: 0.12 * parent.height
        width: Math.max(2, 0.12 * face.cell)
        height: 0.76 * parent.height
        color: face.ink
      }
    }
  }

  Repeater {
    model: face.facts
    delegate: Item {
      id: fact
      required property var modelData
      required property int index
      readonly property real into: face.stage(0.35 + 0.1 * index, 0.3)
      x: Ui.CARD.x * face.cell
      // Its middle.
      y: (Ui.CARD.last - (face.facts.length - 1 - index) * Ui.CARD.step) * face.cell
      opacity: into

      PixelArt {
        x: 0
        y: face.snap(fact.y - height / 2) - fact.y
        runs: Ui.iconRuns(fact.modelData.icon)
        size: 0.9 * face.cell
        dpr: face.dpr
        color: face.ink
        opacity: 0.7
      }
      Text {
        x: (Ui.FACT_X + 0.4 * (1 - fact.into)) * face.cell
        y: -height / 2
        width: (Ui.CARD.room - Ui.FACT_X) * face.cell
        elide: Text.ElideRight
        text: fact.modelData.text
        textFormat: Text.PlainText
        color: face.ink
        font.family: Style.font.family
        font.pixelSize: face.factSize * face.cell * face.narrow
        font.weight: Font.Medium
        renderType: Text.CurveRendering
      }
    }
  }
}
