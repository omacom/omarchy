import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "scenes"

// A self-explanatory card for Keys, Workspace Layout, and Dictation. Carries
// its own visual mark (keycap row, miniature layout pictogram, or glyph),
// title, concise subtitle, a single Default or Current pill when relevant, and
// a selection mark on choice cards.
BorderSurface {
  id: root

  property string label: ""
  property string detail: ""
  property string icon: ""
  property string iconFont: ""
  property string pictogram: ""
  // Non-empty on the Keys step: renders keycaps in place of the icon tile.
  property var keys: []
  // Info cards preview without staging a change (no check mark or badge).
  property bool info: false
  // Compact layout used for 2x2 grids (Keys or extension choices with >3 rows).
  property bool compact: false
  // Pointer hover lights a card only after the pointer moves.
  property bool lights: false
  // Active / staged selection.
  property bool chosen: false
  // Keyboard focus rests on this step's choice controls.
  property bool focused: false
  // Visible focus anchor when no option is staged yet (unmatched saved setting).
  property bool focusedAnchor: false
  // Omarchy's shipped default for this step (takes precedence over Current).
  property bool standard: false
  // Saved on this machine right now (shown when not already marked Default).
  property bool current: false

  property color foreground: Commons.Color.menu.text
  property color accent: Commons.Color.accent

  signal clicked()

  readonly property bool hovered: lights && pointer.containsMouse
  readonly property string glyphFont: iconFont !== "" ? iconFont : Style.font.menuFamily
  readonly property bool hasKeys: !!keys && keys.length > 0
  readonly property string badgeText: info ? ""
    : standard ? Commons.I18n.t("welcome.defaultBadge")
    : current ? Commons.I18n.t("welcome.current")
    : ""

  implicitHeight: hasKeys ? Style.space(76) : compact ? Style.space(52) : Style.space(138)
  radius: Style.cornerRadius
  color: chosen ? Util.alpha(foreground, hovered ? 0.14 : 0.1)
    : hovered ? Style.hoverFillFor(foreground, accent)
    : Style.normalFillFor(foreground, accent)
  borderSpec: chosen ? Border.flat(focused ? foreground : Util.alpha(foreground, 0.85), Math.max(1, Style.space(2)))
    : Border.flat(Util.alpha(foreground, focusedAnchor ? 0.52 : hovered ? 0.36 : 0.16), Style.spacing.hairline)

  Accessible.role: Accessible.RadioButton
  Accessible.name: root.label + (root.detail !== "" ? ", " + root.detail : "")
  Accessible.checked: root.chosen
  Accessible.onPressAction: root.clicked()
  Accessible.onToggleAction: root.clicked()

  Behavior on color { ColorAnimation { duration: Style.duration(120) } }

  Rectangle {
    anchors.fill: parent
    anchors.margins: root.chosen ? Math.max(1, Style.space(2)) : Style.spacing.hairline
    radius: Math.max(0, root.radius - 1)
    color: Util.alpha(root.accent, root.chosen ? 0.06 : 0)
    Behavior on color { ColorAnimation { duration: Style.duration(140) } }
  }

  scale: pointer.pressed ? 0.975 : 1
  Behavior on scale {
    NumberAnimation {
      duration: Style.duration(160)
      easing.type: Easing.Bezier
      easing.bezierCurve: Style.easeOut
    }
  }

  // Single pinned badge: Default for Omarchy's shipped default, else Current.
  Rectangle {
    id: statusBadge
    visible: root.badgeText !== "" && !root.compact && !root.hasKeys
    anchors.top: parent.top
    anchors.left: parent.left
    anchors.topMargin: Style.space(9)
    anchors.leftMargin: Style.space(10)
    width: statusLabel.implicitWidth + Style.space(10)
    height: statusLabel.implicitHeight + Style.space(4)
    radius: Style.cornerRadius > 0 ? Math.min(Style.cornerRadius, height / 2) : 0
    color: root.standard ? Util.alpha(root.accent, 0.14) : Util.alpha(root.foreground, 0.08)
    border.width: Style.spacing.hairline
    border.color: root.standard ? Util.alpha(root.accent, 0.45) : Util.alpha(root.foreground, 0.18)

    Text {
      id: statusLabel
      textFormat: Text.PlainText
      text: root.badgeText
      color: root.standard ? root.accent : Util.alpha(root.foreground, 0.72)
      font.family: Style.font.menuFamily
      font.pixelSize: Style.font.caption
      anchors.centerIn: parent
    }
  }

  // Distinct selection mark on choice cards (omitted on info cards).
  Rectangle {
    id: checkBadge
    visible: root.chosen && !root.info
    width: Style.space(18)
    height: width
    radius: Style.cornerRadius > 0 ? width / 2 : 0
    color: root.accent
    anchors.right: parent.right
    anchors.rightMargin: Style.space(10)
    anchors.top: root.compact ? undefined : parent.top
    anchors.topMargin: Style.space(9)
    anchors.verticalCenter: root.compact ? parent.verticalCenter : undefined

    Text {
      textFormat: Text.PlainText
      text: "\u{f00c}"
      color: Commons.Color.menu.background
      font.family: Style.font.menuFamily
      font.pixelSize: Style.font.caption
      font.bold: true
      anchors.centerIn: parent
    }
  }

  // Keycap card layout for the Keys info step (2x2 grid).
  Column {
    visible: root.hasKeys
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.leftMargin: Style.space(14)
    anchors.rightMargin: Style.space(14)
    anchors.verticalCenter: parent.verticalCenter
    spacing: Style.space(7)

    Row {
      spacing: Style.space(5)
      LayoutMirroring.enabled: false

      Repeater {
        model: root.keys

        Row {
          required property int index
          required property string modelData
          spacing: Style.space(5)

          Text {
            visible: index > 0
            textFormat: Text.PlainText
            text: "+"
            color: Util.alpha(root.foreground, 0.45)
            font.family: Style.font.menuFamily
            font.pixelSize: Style.font.caption
            anchors.verticalCenter: parent.verticalCenter
          }

          Keycap {
            legend: modelData
            held: root.chosen
            foreground: root.foreground
            accent: root.accent
            anchors.verticalCenter: parent.verticalCenter
          }
        }
      }
    }

    Row {
      width: parent.width
      spacing: Style.space(6)

      Text {
        id: keyTitle
        textFormat: Text.PlainText
        text: root.label
        color: root.foreground
        font.family: Style.font.menuFamily
        font.pixelSize: Style.font.body
        font.bold: true
        anchors.verticalCenter: parent.verticalCenter
      }

      Text {
        visible: text !== ""
        textFormat: Text.PlainText
        text: "\u{b7}  " + root.detail
        color: Util.alpha(root.foreground, 0.62)
        font.family: Style.font.menuFamily
        font.pixelSize: Style.font.bodySmall
        elide: Text.ElideRight
        width: Math.max(0, parent.width - keyTitle.implicitWidth - Style.space(6))
        anchors.verticalCenter: parent.verticalCenter
      }
    }
  }

  // Tall self-explanatory choice card layout (Layout, Dictation). Top-anchored
  // so 1-line and 2-line subtitles share the exact same icon and title baseline.
  Column {
    id: tallBody
    visible: !root.compact && !root.hasKeys
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.leftMargin: Style.space(12)
    anchors.rightMargin: Style.space(12)
    anchors.top: parent.top
    anchors.topMargin: Style.space(26)
    spacing: Style.space(8)

    Item {
      width: parent.width
      height: Style.space(38)

      LayoutPictogram {
        visible: root.pictogram !== ""
        anchors.centerIn: parent
        mode: root.pictogram
        active: root.chosen
        foreground: root.foreground
        accent: root.accent
      }

      Text {
        visible: root.pictogram === "" && root.icon !== ""
        anchors.centerIn: parent
        textFormat: Text.PlainText
        text: root.icon
        color: root.chosen ? root.accent : Util.alpha(root.foreground, 0.8)
        font.family: root.glyphFont
        font.pixelSize: Style.font.display
      }
    }

    Column {
      width: parent.width
      spacing: Style.space(3)

      Text {
        textFormat: Text.PlainText
        text: root.label
        color: root.foreground
        font.family: Style.font.menuFamily
        font.pixelSize: Style.font.body
        font.bold: true
        elide: Text.ElideRight
        horizontalAlignment: Text.AlignHCenter
        width: parent.width
      }

      Text {
        visible: text !== ""
        textFormat: Text.PlainText
        text: root.detail
        color: Util.alpha(root.foreground, 0.62)
        font.family: Style.font.menuFamily
        font.pixelSize: Style.font.bodySmall
        lineHeight: 1.25
        wrapMode: Text.WordWrap
        maximumLineCount: 2
        elide: Text.ElideRight
        horizontalAlignment: Text.AlignHCenter
        width: parent.width
      }
    }
  }

  // Compact layout when an extension adds >3 choices so the grid scrolls cleanly.
  Row {
    visible: root.compact && !root.hasKeys
    anchors.left: parent.left
    anchors.leftMargin: Style.space(12)
    anchors.right: checkBadge.visible ? checkBadge.left : parent.right
    anchors.rightMargin: Style.space(10)
    anchors.verticalCenter: parent.verticalCenter
    spacing: Style.space(10)

    Text {
      visible: root.icon !== ""
      textFormat: Text.PlainText
      text: root.icon
      color: root.chosen ? root.accent : Util.alpha(root.foreground, 0.8)
      font.family: root.glyphFont
      font.pixelSize: Style.font.iconLarge
      horizontalAlignment: Text.AlignHCenter
      width: Style.space(22)
      anchors.verticalCenter: parent.verticalCenter
    }

    Column {
      width: parent.width - (root.icon !== "" ? Style.space(32) : 0)
      anchors.verticalCenter: parent.verticalCenter
      spacing: Style.space(2)

      Row {
        width: parent.width
        spacing: Style.space(6)

        Text {
          textFormat: Text.PlainText
          text: root.label
          color: root.foreground
          font.family: Style.font.menuFamily
          font.pixelSize: Style.font.body
          font.bold: root.chosen
          elide: Text.ElideRight
          width: Math.min(implicitWidth, Math.max(0, parent.width - (compactBadge.visible ? compactBadge.implicitWidth + Style.space(6) : 0)))
          anchors.verticalCenter: parent.verticalCenter
        }

        Text {
          id: compactBadge
          visible: root.badgeText !== ""
          textFormat: Text.PlainText
          text: "(" + root.badgeText + ")"
          color: root.standard ? root.accent : Util.alpha(root.foreground, 0.56)
          font.family: Style.font.menuFamily
          font.pixelSize: Style.font.caption
          anchors.verticalCenter: parent.verticalCenter
        }
      }

      Text {
        visible: text !== ""
        textFormat: Text.PlainText
        text: root.detail
        color: Util.alpha(root.foreground, 0.62)
        font.family: Style.font.menuFamily
        font.pixelSize: Style.font.bodySmall
        elide: Text.ElideRight
        width: parent.width
      }
    }
  }

  MouseArea {
    id: pointer
    anchors.fill: parent
    scale: 1 / root.scale
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onClicked: root.clicked()
  }
}
