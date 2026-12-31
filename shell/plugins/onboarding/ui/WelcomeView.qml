import QtQuick
import QtQuick.Effects
import qs.Commons
import "../omi"
import "../lib/Ui.js" as Ui

// The welcome screen: the logo, a short checklist (Wi-Fi, the Omarchy update,
// the coding agent, where every shortcut lives), and Omi offering the tutorial.
// Drawn as the tutorial's cards are (ui/Panel.qml), with Omi at the bottom.
FocusScope {
  id: view

  property var host
  property var step: null
  // Omarchy's logo.svg: black on transparent, tinted to the theme's accent.
  property string logoPath: ""
  // From Ui.welcomeChecklist: [{id, done, icon, iconFont, title, detail, action, hint, key, keys, clickable}].
  property var rows: []
  // The checklist's status, {online, update, agent}: Omi's mode comes from it
  // (Ui.welcomeOmi), and so do its reactions (Ui.welcomeOmiReaction).
  property var omiStatus: ({})
  readonly property string omiMode: Ui.welcomeOmi(omiStatus)

  // Omi starts as the plain logo and comes to life once the card is up.
  property bool omiAwake: false
  property var omiBefore: ({})
  onOmiStatusChanged: {
    const reaction = Ui.welcomeOmiReaction(omiBefore, omiStatus);
    omiBefore = omiStatus;
    if (omiAwake && reaction) omi.react(reaction);
  }
  Timer {
    interval: 450
    running: true
    onTriggered: {
      view.omiBefore = view.omiStatus;
      view.omiAwake = true;
    }
  }

  // The row the plain key presses: U the update row (or its Try again).
  // Null for none.
  function rowForKey(key) {
    for (var i = 0; i < rows.length; i++)
      if (rows[i].key && (rows[i].action !== "" || rows[i].clickable) && Qt["Key_" + rows[i].key] === key) return rows[i];
    return null;
  }

  readonly property real pad: Style.space(28)
  implicitWidth: Style.space(600)
  implicitHeight: column.implicitHeight + 2 * pad

  // Left and right are the same in any language.
  LayoutMirroring.enabled: false
  LayoutMirroring.childrenInherit: true

  Tones { id: shades }

  Component.onCompleted: Qt.callLater(function () { yesButton.forceActiveFocus(); })
  // On the welcome page Esc is the same as "Exit": no confirmation.
  // Enter is "Start tour", which has the focus, and U the update row. The
  // buttons only take Return, Enter and Space, so U reaches here whichever
  // button has focus.
  Keys.onEscapePressed: view.host.closeWelcome()
  Keys.onPressed: function (event) {
    if (event.modifiers & (Qt.ControlModifier | Qt.AltModifier | Qt.MetaModifier)) return;
    const row = view.rowForKey(event.key);
    if (!row) return;
    event.accepted = true;
    view.host.checklistAction(row.id);
  }

  Rectangle {
    anchors.fill: parent
    color: shades.background
    border.width: 1
    border.color: shades.line
  }

  Column {
    id: column
    x: view.pad
    y: view.pad
    width: parent.width - 2 * view.pad
    spacing: Style.space(28)

    // The heading: "Welcome to", the logo and the tagline, kept tight.
    Column {
      width: parent.width
      spacing: Style.space(6)

      Words {
        width: parent.width
        tones: shades
        level: "title"
        text: I18n.t("onboarding.welcomeTo")
        horizontalAlignment: Text.AlignHCenter
      }

      // Omarchy's own logo.svg, tinted to the theme's accent the way the
      // bar tints symbolic tray icons. It is black, so it is brightened to
      // white first for the colorization to take.
      Item {
        id: logo
        anchors.horizontalCenter: parent.horizontalCenter
        width: Style.space(360)
        height: Math.round(width * 285 / 1215)
        opacity: 0
        scale: 0.96

        Image {
          id: logoImage
          anchors.fill: parent
          source: view.logoPath ? "file://" + view.logoPath : ""
          fillMode: Image.PreserveAspectFit
          sourceSize.width: Math.round(width * Screen.devicePixelRatio)
          sourceSize.height: Math.round(height * Screen.devicePixelRatio)
          smooth: true
          visible: false
          layer.enabled: true
        }

        MultiEffect {
          anchors.fill: logoImage
          source: logoImage
          brightness: 1.0
          colorization: 1.0
          colorizationColor: shades.accent
        }

        ParallelAnimation {
          running: true
          NumberAnimation { target: logo; property: "opacity"; to: 1; duration: Style.duration(420); easing.type: Easing.OutCubic }
          NumberAnimation { target: logo; property: "scale"; to: 1; duration: Style.duration(520); easing.type: Easing.OutCubic }
        }
      }

      Words {
        width: parent.width
        tones: shades
        level: "note"
        text: I18n.t("onboarding.tagline")
        horizontalAlignment: Text.AlignHCenter
      }
    }

    // --- the checklist
    Column {
      width: parent.width
      spacing: Style.space(8)
      Repeater {
        model: view.rows
        delegate: Rectangle {
          id: row
          required property var modelData
          width: parent.width
          height: Math.max(texts.implicitHeight, actions.implicitHeight, Style.space(24)) + Style.space(20)
          color: "transparent"
          border.width: 1
          border.color: rowMouse.containsMouse ? shades.foreground : shades.line

          // A row without a button (an update on offer, the agent
          // and the shortcuts) is a button itself; its keys work too.
          MouseArea {
            id: rowMouse
            anchors.fill: parent
            enabled: !!row.modelData.clickable
            hoverEnabled: enabled
            cursorShape: Qt.PointingHandCursor
            onClicked: view.host.checklistAction(row.modelData.id)
          }

          // The row's icon: in the accent once done. Every icon
          // fills the same square, so they line up across rows.
          GlyphIcon {
            id: mark
            anchors { left: parent.left; leftMargin: Style.space(14); verticalCenter: parent.verticalCenter }
            size: Style.space(20)
            glyph: row.modelData.icon || ""
            family: row.modelData.iconFont || Style.font.family
            color: row.modelData.done ? shades.accent : shades.foreground
          }

          Column {
            id: texts
            anchors { left: mark.right; leftMargin: Style.space(14); right: actions.left; rightMargin: Style.space(12); verticalCenter: parent.verticalCenter }
            spacing: Style.space(2)
            // The title, and a version after it where the
            // row has one, which wraps below a long title.
            Flow {
              width: parent.width
              spacing: Style.space(8)
              Words {
                width: Math.min(implicitWidth, parent.width)
                tones: shades
                text: row.modelData.title
                wrapMode: Text.Wrap
              }
              Words {
                visible: text !== ""
                tones: shades
                text: row.modelData.version || ""
                color: shades.soft
              }
            }
            Words {
              width: parent.width
              visible: text !== ""
              tones: shades
              level: "note"
              text: row.modelData.detail || ""
              wrapMode: Text.Wrap
            }
          }

          Row {
            id: actions
            anchors { right: parent.right; rightMargin: Style.space(14); verticalCenter: parent.verticalCenter }
            spacing: Style.space(12)
            // What the key does, when the title doesn't say.
            KeyHint {
              anchors.verticalCenter: parent.verticalCenter
              tones: shades
              text: row.modelData.hint || ""
            }
            KeyCaps {
              anchors.verticalCenter: parent.verticalCenter
              visible: !!row.modelData.keys
              tones: shades
              keys: row.modelData.keys || ""
            }
            TextButton {
              visible: row.modelData.action !== ""
              keyed: true
              tones: shades
              text: row.modelData.action
              key: row.modelData.key || ""
              // Getting online is the one thing to do first.
              filled: row.modelData.id === "wifi"
              onClicked: view.host.checklistAction(row.modelData.id)
            }
            // Done, as a lesson's sub-task is.
            LineIcon {
              anchors.verticalCenter: parent.verticalCenter
              visible: row.modelData.done
              width: Style.space(14)
              name: "check"
              color: shades.accent
            }
          }
        }
      }
    }

    // Omi offers the tour, its words to its right, and the two answers.
    Item {
      width: parent.width
      height: Math.max(omi.height, words.height, answers.height)

      OmiSays {
        id: words
        beside: true
        // From Omi's drawn edge to the answers.
        x: Math.round(omi.x + omi.width * 18.5 / 22 + Style.space(16))
        anchors.verticalCenter: parent.verticalCenter
        widest: answers.x - x - Style.space(16)
        tones: shades
        text: Ui.omiLine(view.step, "ask")
      }

      Omi {
        id: omi
        // Its frame on the margin (CardOmi.bodyLeft).
        x: -width * 3.5 / 22
        anchors.verticalCenter: parent.verticalCenter
        width: Ui.evenOmiSize(Style.space(48), dpr)
        height: width
        color: shades.accent
        // At this size a bob is a few pixels, and snapped to whole
        // pixels it steps rather than glides; the face still moves.
        bodyMotion: false
        // With animations off Omi holds still and lands each change in one frame.
        animate: !Style.reduceMotion
        speed: Style.reduceMotion ? 1000 : 1
        colorFade: Style.duration(350)
        mode: view.omiAwake ? view.omiMode : "mark"
      }

      Row {
        id: answers
        anchors { right: parent.right; verticalCenter: omi.verticalCenter }
        spacing: Style.space(8)
        TextButton { keyed: true; tones: shades; text: I18n.t("onboarding.exit"); key: "Esc"; onClicked: view.host.closeWelcome() }
        TextButton { id: yesButton; keyed: true; tones: shades; text: I18n.t("onboarding.teachMe"); key: "\u21b5"; filled: true; onClicked: view.host.startTutorial() }
      }
    }
  }
}
