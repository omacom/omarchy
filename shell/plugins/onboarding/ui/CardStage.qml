import QtQuick
import qs.Commons
import "../lib/Ui.js" as Ui

// The closing card, above its panel (ui/CardView.qml). It is dealt up from
// below, leans a little toward the pointer, and its name is edited where it
// stands. For saving, a frame in the theme's background colour opens
// around it, as wide as the picture will have it; the card itself never moves.
//
// The host reads the facts (card, cardName, cardSeed, cardLines) and files the
// pictures (keepShot).
Item {
  id: stage

  property var host
  property var tones
  // What is taken above, by the bar, and below, by the panel.
  property real ceiling: 0
  property real below: 0
  readonly property real floor: height - Style.space(24) - below
  // It can be edited and saved.
  property bool live: false

  property bool saving: false
  property int shape: 0
  // A picture is on its way: "", "save" or "copy".
  property string filing: ""
  readonly property bool editing: field.activeFocus

  // Someone else gets the keyboard back.
  signal edited()

  readonly property real dpr: Window.window ? Window.window.devicePixelRatio : 1
  readonly property real cell: Ui.cardCell(width, floor - ceiling, Style.space(100) / 100, dpr)
  readonly property real centreX: width / 2
  // The card and its panel in the middle of the screen, but with room above
  // and below for the tallest picture, the square one.
  readonly property real tallest: Math.max.apply(null, Ui.SHOTS.map(s => s.id === "card" ? 0 : s.h / s.cell)) * cell / 2
  readonly property real centreY: Math.max(ceiling + tallest, Math.min(floor - tallest, (height - below) / 2))
  // Where the card, or the picture around it, ends.
  readonly property real bottomEdge: centreY + Math.max(holder.height, frame.height) / 2
  function snap(v) { return Math.round(v * dpr) / dpr; }

  // 0 to 1: dealt in, and written on once it lies there.
  property real dealt: 0
  property real gone: 0

  function deal() {
    if (dealing.running || dealt > 0) return;
    face.animated = false;
    face.cells = [];
    face.after = [];
    dealing.start();
  }
  function depart() { stopEditing(); leaving.start(); }

  function shuffle() {
    if (!live || saving) return;
    host.keepCard(host.cardName, Math.floor(Math.random() * 1e9) + 1);
  }
  function edit() {
    if (!live || saving || dealt < 1) return;
    field.text = host.cardName;
    field.cursorPosition = field.text.length;
    field.forceActiveFocus();
  }
  function stopEditing() {
    if (!editing) return;
    host.keepCard(field.text.trim(), host.cardSeed);
    edited();
  }
  function open() { stopEditing(); saving = true; }
  function close() { if (filing === "") saving = false; }

  // Draws the picture and hands it to the host: "save" or "copy".
  function file(how) {
    if (!saving || filing !== "" || !shots.item) return;
    filing = how;
    drawing.restart();
  }
  // Lets the button say so first.
  Timer {
    id: drawing
    interval: 40
    onTriggered: {
      const shot = shots.item;
      const taken = shot.grabToImage(function (result) {
        const to = stage.host.shotFile();
        stage.host.keepShot(stage.filing, result.saveToFile(to) ? to : "", Ui.shotName(face.name), shot.shape);
      }, shot.taken);
      if (!taken) stage.host.keepShot(stage.filing, "", "", null);
    }
  }
  Connections {
    target: stage.host
    function onShotKept(how, ok) {
      stage.filing = "";
      if (ok && how === "save") putAway.restart();
    }
  }
  // Omi has said where it went.
  Timer { id: putAway; interval: 1500; onTriggered: stage.close() }

  // ------------------------------------------------------------ motion

  SequentialAnimation {
    id: dealing
    ScriptAction { script: { face.written = 0; } }
    PauseAnimation { duration: Style.duration(120) }
    ParallelAnimation {
      NumberAnimation { target: stage; property: "dealt"; from: 0; to: 1; duration: Style.duration(900); easing.type: Easing.OutQuint }
      SequentialAnimation {
        PauseAnimation { duration: Style.duration(260) }
        ScriptAction { script: { face.animated = true; face.cells = Qt.binding(() => stage.pattern); } }
        PauseAnimation { duration: Style.duration(220) }
        NumberAnimation { target: face; property: "written"; from: 0; to: 1; duration: Style.duration(1100) }
      }
    }
  }
  NumberAnimation { id: leaving; target: stage; property: "gone"; to: 1; duration: Style.duration(420); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }

  // The name as it is typed; the pattern follows once the typing stops.
  readonly property string name: editing ? field.text : host.cardName
  property string patternName: ""
  onNameChanged: if (dealt > 0) nameSettle.restart(); else patternName = name
  Component.onCompleted: patternName = name
  Timer { id: nameSettle; interval: 280; onTriggered: stage.patternName = stage.name }
  readonly property var pattern: Ui.pattern(patternName.trim(), host.cardSeed, face.colors)

  // ------------------------------------------------------------ the picture around it

  // A click beside it closes it.
  MouseArea { anchors.fill: parent; enabled: stage.saving; onClicked: stage.close() }

  Item {
    id: frame
    readonly property var shot: Ui.SHOTS[stage.shape]
    readonly property bool wide: stage.saving && shot.id !== "card"
    x: stage.snap(stage.centreX - width / 2)
    y: stage.snap(stage.centreY - height / 2)
    width: wide ? shot.w / shot.cell * stage.cell : holder.width
    height: wide ? shot.h / shot.cell * stage.cell : holder.height
    Behavior on width { NumberAnimation { duration: Style.duration(460); easing.type: Easing.OutQuint } }
    Behavior on height { NumberAnimation { duration: Style.duration(460); easing.type: Easing.OutQuint } }
    // Behind the card once it has closed.
    visible: width > holder.width + 1
    clip: true
    Rectangle { anchors.fill: parent; color: face.colors.background || stage.tones.background; border.width: 1; border.color: stage.tones.line }
    MouseArea { anchors.fill: parent }
  }

  // ------------------------------------------------------------ the card

  Item {
    id: holder
    width: face.width
    height: face.height
    x: stage.snap(stage.centreX - width / 2)
    y: stage.snap(stage.centreY - height / 2)
    opacity: Math.min(1, stage.dealt * 2.5) * (1 - stage.gone)

    // Toward the pointer, a few degrees.
    property real leanX: 0
    property real leanY: 0
    readonly property bool leaning: hover.hovered && !stage.editing && !stage.saving && stage.dealt === 1 && !Style.reduceMotion
    readonly property real toX: leaning ? 7 * (1 - 2 * hover.point.position.y / height) : 0
    readonly property real toY: leaning ? 7 * (2 * hover.point.position.x / width - 1) : 0
    Behavior on leanX { SmoothedAnimation { velocity: -1; duration: Style.duration(260) } }
    Behavior on leanY { SmoothedAnimation { velocity: -1; duration: Style.duration(260) } }
    onToXChanged: leanX = toX
    onToYChanged: leanY = toY
    HoverHandler { id: hover }

    Item {
      id: body
      // Clear all around, so its edges stay smooth as it leans.
      readonly property real margin: stage.snap(4)
      x: -margin
      y: -margin
      width: face.width + 2 * margin
      height: face.height + 2 * margin
      layer.enabled: true
      layer.smooth: true
      transform: [
        Rotation {
          origin.x: body.width / 2; origin.y: body.height / 2
          axis { x: 1; y: 0; z: 0 }
          angle: holder.leanX - 38 * (1 - stage.dealt) + 14 * stage.gone
        },
        Rotation {
          origin.x: body.width / 2; origin.y: body.height / 2
          axis { x: 0; y: 1; z: 0 }
          angle: holder.leanY
        },
        Translate { y: 0.42 * stage.height * (1 - stage.dealt) - 0.1 * stage.height * stage.gone }
      ]

      CardFace {
        id: face
        x: body.margin
        y: body.margin
        cell: stage.cell
        dpr: stage.dpr
        name: stage.name
        placeholder: stage.live || stage.name !== "" ? I18n.t("onboarding.cardYourName") : ""
        colors: stage.host.card ? stage.host.card.colors : ({})
        facts: stage.host.cardLines
        caretAt: stage.editing ? field.cursorPosition : -1
        selectedFrom: field.selectionStart
        selectedTo: field.selectionEnd

        // Says the name can be changed.
        Rectangle {
          x: face.nameArea.x
          y: face.nameArea.y + face.nameArea.height + 0.1 * face.cell
          width: face.nameArea.width
          height: Math.max(1, stage.snap(0.1 * face.cell))
          color: face.ink
          opacity: stage.editing ? 0.9 : onName.containsMouse && onName.enabled ? 0.4 : 0
          Behavior on opacity { NumberAnimation { duration: Style.duration(160) } }
        }
        MouseArea {
          id: onName
          x: face.nameArea.x
          y: face.nameArea.y
          width: face.nameArea.width
          height: face.nameArea.height
          enabled: stage.live && !stage.saving && stage.dealt === 1
          hoverEnabled: true
          cursorShape: enabled ? Qt.IBeamCursor : Qt.ArrowCursor
          onClicked: stage.edit()
        }
      }
    }
  }

  // Holds the name while it is typed; the card draws it.
  TextInput {
    id: field
    x: holder.x + face.nameArea.x
    y: holder.y + face.nameArea.y
    width: 1
    height: 1
    opacity: 0
    maximumLength: Ui.NAME_MAX
    Keys.onPressed: function (event) {
      face.caretOn = true;
      blink.restart();
      if ([Qt.Key_Return, Qt.Key_Enter, Qt.Key_Escape, Qt.Key_Tab].indexOf(event.key) < 0) return;
      event.accepted = true;
      stage.stopEditing();
    }
    Accessible.name: I18n.t("onboarding.cardNameField")
  }
  Timer {
    id: blink
    interval: 530
    repeat: true
    running: stage.editing
    onTriggered: face.caretOn = !face.caretOn
    onRunningChanged: face.caretOn = true
  }
  // A click anywhere else ends it.
  MouseArea {
    anchors.fill: parent
    enabled: stage.editing
    visible: enabled
    z: 1
    onClicked: stage.stopEditing()
  }

  // Behind everything: only ever drawn into a file.
  Loader {
    id: shots
    active: stage.saving
    visible: false
    sourceComponent: CardShot {
      shape: Ui.SHOTS[stage.shape]
      card.name: face.name
      card.cells: stage.pattern
      card.colors: face.colors
      card.facts: face.facts
    }
  }
}
