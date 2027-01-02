import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Io
import qs.Commons as Commons
import qs.Ui as Ui

// Whose voices Omi listens to, and learning a new one.
Ui.BorderSurface {
  id: drawer

  required property var hud
  property bool adding: false
  property bool starting: false  // asked Omi to learn a voice, which she does once she has stopped talking
  property bool refused: false
  property string removing: ""
  readonly property var enrolling: hud.enrolling
  readonly property var speakers: hud.speakers.list
  readonly property bool someoneOn: speakers.some(speaker => speaker.enabled)
  readonly property bool listing: hud.voiceMatch === "ready" && enrolling === null && !adding

  function run(args) {
    removing = ""
    Quickshell.execDetached(["omarchy-voice", "speakers"].concat(args))
  }

  function start() {
    if (starting || adder.running || nameField.text.trim() === "") return
    starting = true
    refused = false
    adder.dropped = false
    adder.command = ["omarchy-voice", "speakers", "add", "--now", "--", nameField.text]
    adder.running = true
  }

  function stopAdding() {
    if (adder.running) adder.dropped = true
    else if (starting || enrolling !== null) run(["cancel"])
    starting = false
    refused = false
    adding = false
    nameField.clear()
  }

  onEnrollingChanged: {
    if (enrolling !== null) {
      starting = false
      adding = false
      nameField.clear()
    }
  }
  onVisibleChanged: {
    removing = ""
    if (!visible) stopAdding()
  }
  onAddingChanged: {
    if (adding) nameField.forceActiveFocus()
    else if (visible) hud.focusPopup()  // where Escape closes the drawer
  }

  Process {
    id: adder
    property bool dropped: false  // cancelled before Omi was asked
    onExited: function(exitCode) {
      if (dropped) {
        drawer.run(["cancel"])
      } else if (exitCode !== 0) {
        drawer.starting = false
        drawer.refused = true
      }
    }
  }

  component Label: Text {
    width: parent.width
    textFormat: Text.PlainText
    horizontalAlignment: Text.AlignLeft
    wrapMode: Text.Wrap
    color: Commons.Color.popups.text
    font.family: Commons.Style.font.family
    font.pixelSize: Commons.Style.font.body
  }

  visible: hud.speakersOpen && hud.confirmation === ""
  z: 4
  width: Math.min(Commons.Style.space(420), parent.width - Commons.Style.space(32))
  height: Math.min(header.height + body.implicitHeight + Commons.Style.space(10) + contentTopInset + contentBottomInset,
                   parent.height - hud.barAt("top") - hud.barAt("bottom") - Commons.Style.space(180))
  anchors { right: parent.right; rightMargin: hud.barAt("right") + Commons.Style.gapsOut }
  y: Math.max(hud.barAt("top") + Commons.Style.gapsOut, parent.height - hud.barAt("bottom") - height - Commons.Style.space(128))
  radius: Commons.Style.cornerRadius
  color: Commons.Color.popups.background
  fillGradient: Commons.Color.popups.backgroundGradient
  texture: Commons.Border.texture("popups")
  shadowSection: "popups"
  borderSpec: Commons.Border.surfaceSpec("popups", "border", Commons.Color.popups.border, Commons.Style.normalBorderWidth)
  padding: Commons.Style.spacing.md
  LayoutMirroring.enabled: Commons.I18n.rightToLeft
  LayoutMirroring.childrenInherit: true

  // A click beside the controls stays in the drawer.
  MouseArea { anchors.fill: parent }

  Item {
    id: header
    x: drawer.contentLeftInset
    y: drawer.contentTopInset
    width: drawer.width - drawer.contentLeftInset - drawer.contentRightInset
    height: Commons.Style.space(30)

    Label {
      anchors.verticalCenter: parent.verticalCenter
      text: Commons.I18n.t("voice.voiceMatch")
      font.pixelSize: Commons.Style.font.heading
    }

    Ui.Button {
      anchors { right: parent.right; verticalCenter: parent.verticalCenter }
      text: "\u00D7"
      fontSize: Commons.Style.font.heading
      horizontalPadding: Commons.Style.space(8)
      verticalPadding: 0
      foreground: Commons.Color.popups.text
      onClicked: drawer.hud.closePopups()
    }
  }

  Flickable {
    anchors { top: header.bottom; topMargin: Commons.Style.space(10) }
    x: header.x
    width: header.width
    height: drawer.height - drawer.contentBottomInset - y
    contentHeight: body.implicitHeight
    boundsBehavior: Flickable.StopAtBounds
    clip: true

    ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

    Column {
      id: body
      width: parent.width
      spacing: Commons.Style.space(12)

      Label {
        visible: drawer.hud.voiceMatch !== "ready" || (drawer.listing && drawer.speakers.length === 0)
        text: drawer.hud.voiceMatch === "failed" ? Commons.I18n.t("voice.matchFailed") : Commons.I18n.t("voice.matchHint")
      }

      Ui.Button {
        visible: drawer.hud.voiceMatch === "missing"
        anchors.left: parent.left
        text: Commons.I18n.t("voice.matchInstall")
        bordered: true
        foreground: Commons.Color.popups.text
        onClicked: {
          drawer.hud.closePopups()
          Quickshell.execDetached(["omarchy-launch-floating-terminal-with-presentation", "omarchy-voice speakers install"])
        }
      }

      // ── Who Omi knows ──────────────────────────────────────────────────────
      Item {
        visible: drawer.listing && drawer.speakers.length > 0
        width: parent.width
        height: Math.max(onlyLabel.implicitHeight, onlySwitch.implicitHeight)

        Label {
          id: onlyLabel
          anchors { left: parent.left; right: onlySwitch.left; rightMargin: Commons.Style.space(10); verticalCenter: parent.verticalCenter }
          width: undefined
          text: Commons.I18n.t("voice.matchOnly")
        }

        Ui.ToggleSwitch {
          id: onlySwitch
          anchors { right: parent.right; verticalCenter: parent.verticalCenter }
          checked: drawer.hud.speakers.enabled && drawer.someoneOn
          interactive: drawer.someoneOn
          foreground: Commons.Color.popups.text
          onToggled: drawer.run([checked ? "off" : "on"])
        }
      }

      Repeater {
        model: drawer.listing ? drawer.speakers : []
        delegate: Ui.CornerRectangle {
          id: row
          required property var modelData
          readonly property bool confirming: drawer.removing === modelData.id
          width: body.width
          height: Commons.Style.space(40)
          radius: Commons.Style.cornerRadius
          color: Commons.Util.alpha(Commons.Color.popups.text, 0.06)

          Label {
            anchors { left: parent.left; leftMargin: Commons.Style.space(10); right: remove.left; rightMargin: Commons.Style.space(8); verticalCenter: parent.verticalCenter }
            width: undefined
            wrapMode: Text.NoWrap
            elide: Text.ElideRight
            text: row.modelData.name
            opacity: row.modelData.enabled ? 1 : 0.55
          }

          Ui.Button {
            id: remove
            anchors { right: enabledSwitch.left; rightMargin: Commons.Style.space(4); verticalCenter: parent.verticalCenter }
            text: row.confirming ? Commons.I18n.t("voice.confirmRemoveSpeaker") : Commons.I18n.t("voice.removeSpeaker")
            fontSize: Commons.Style.font.caption
            foreground: row.confirming ? Commons.Color.urgent : Commons.Color.popups.text
            onClicked: {
              if (row.confirming) drawer.run(["remove", row.modelData.id])
              else drawer.removing = row.modelData.id
            }
          }

          Ui.ToggleSwitch {
            id: enabledSwitch
            anchors { right: parent.right; rightMargin: Commons.Style.space(4); verticalCenter: parent.verticalCenter }
            checked: row.modelData.enabled
            foreground: Commons.Color.popups.text
            onToggled: drawer.run([checked ? "disable" : "enable", row.modelData.id])
          }
        }
      }

      Ui.ButtonGroup {
        visible: drawer.listing && drawer.speakers.length > 0
        anchors.left: parent.left
        fontSize: Commons.Style.font.caption
        foreground: Commons.Color.popups.text
        focusable: false
        value: drawer.hud.speakers.sensitivity
        options: [
          { value: "relaxed", label: Commons.I18n.t("voice.matchRelaxed") },
          { value: "normal", label: Commons.I18n.t("voice.matchNormal") },
          { value: "strict", label: Commons.I18n.t("voice.matchStrict") }
        ]
        onChanged: level => drawer.run(["sensitivity", level])
      }

      Ui.Button {
        visible: drawer.listing
        anchors.left: parent.left
        text: Commons.I18n.t("voice.addSpeaker")
        bordered: true
        foreground: Commons.Color.popups.text
        onClicked: {
          drawer.removing = ""
          drawer.adding = true
        }
      }

      // ── A new one ──────────────────────────────────────────────────────────
      Ui.TextField {
        id: nameField
        visible: drawer.adding && drawer.enrolling === null
        width: parent.width
        maximumLength: 32
        readOnly: drawer.starting
        placeholderText: Commons.I18n.t("voice.speakerName")
        foreground: Commons.Color.popups.text
        onTextChanged: drawer.refused = false
        onAccepted: drawer.start()
        Keys.onEscapePressed: drawer.stopAdding()
      }

      Label {
        visible: drawer.adding && drawer.refused
        text: Commons.I18n.t("voice.enrollRefused")
        color: Commons.Color.urgent
      }

      Label {
        visible: drawer.enrolling !== null
        text: visible ? Commons.I18n.t("voice.enrollStep").arg(drawer.enrolling.name)
          .arg(Commons.I18n.formatNumber(drawer.enrolling.step)).arg(Commons.I18n.formatNumber(drawer.enrolling.steps)) : ""
        color: Commons.Color.accent
        font.pixelSize: Commons.Style.font.caption
      }

      Label {
        visible: drawer.enrolling !== null
        text: visible ? drawer.enrolling.sentence : ""
        font.family: Commons.Style.font.proseFamily
        font.pixelSize: Commons.Style.font.heading
      }

      // How loudly they are heard
      Rectangle {
        visible: drawer.enrolling !== null
        width: parent.width
        height: Commons.Style.space(6)
        radius: height / 2
        color: Commons.Util.alpha(Commons.Color.popups.text, 0.12)

        Rectangle {
          anchors.left: parent.left
          height: parent.height
          width: Math.max(height, parent.width * drawer.hud.voiceLevel)
          radius: height / 2
          color: Commons.Color.accent
        }
      }

      Label {
        readonly property string problem: drawer.enrolling !== null ? drawer.enrolling.problem : ""
        visible: problem !== ""
        text: problem === "short" ? Commons.I18n.t("voice.enrollShort")
          : problem === "quiet" ? Commons.I18n.t("voice.enrollQuiet")
          : problem === "different" ? Commons.I18n.t("voice.enrollDifferent")
          : Commons.I18n.t("voice.matchFailed")
        color: Commons.Color.urgent
      }

      Row {
        visible: drawer.adding || drawer.enrolling !== null
        anchors.left: parent.left
        spacing: Commons.Style.space(8)

        Ui.Button {
          visible: drawer.adding && drawer.enrolling === null
          enabled: !drawer.starting && nameField.text.trim() !== ""
          opacity: enabled ? 1 : 0.5
          text: Commons.I18n.t("voice.enrollStart")
          bordered: true
          foreground: Commons.Color.popups.text
          onClicked: drawer.start()
        }

        Ui.Button {
          text: Commons.I18n.t("common.cancel")
          bordered: true
          foreground: Commons.Color.popups.text
          onClicked: drawer.stopAdding()
        }
      }
    }
  }
}
