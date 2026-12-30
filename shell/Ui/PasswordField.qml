import QtQuick
import qs.Commons
import qs.Commons as Commons

// The field every password in the shell is typed in: a padlock before it, dots
// for the text, and an eye after it that shows the text instead. Looks and
// works as the login screen's does (default/splash/ui/Splash.qml), which runs
// from the boot image and so can't share this file.
//
// A TextField, so its whole API is here. A surface with a card of its own (the
// lock screen, the polkit prompt) turns `framed` off and is left with the
// contents.
TextField {
  id: root

  // The padlock's place holds a picture instead when one is given, or nothing,
  // at the same width, while `iconText` is empty too.
  property string iconText: "\uf023"
  property url iconSource: ""
  property color iconColor: foreground
  property real iconSize: Style.font.icon
  property real iconGap: Style.spacing.controlGap

  // Off for a message in the field that needs the eye's room.
  property bool showsToggle: enabled && !readOnly
  // Kept clear at the far edge for what a caller puts there, outside the eye.
  property real trailingReserve: 0

  // Tab shows and hides the text, as at login. Only where there is nothing
  // else to Tab to.
  property bool revealOnTab: false
  // Nothing but typing fills the field, and nothing leaves it: for a place
  // where whoever is typing may not be whose clipboard it is. Also needs
  // `ContextMenu.menu: null` on the field, as Qt's own menu pastes.
  property bool typedOnly: false

  // Shrinks a long password, or a message in its place, so all of it stays in
  // view, down from fontSize.
  property bool shrinkToFit: false
  property real fontSize: Style.font.body
  readonly property bool _dotted: _masked && text.length > 0
  // Room for the text, less the cursor's.
  readonly property real textWidth: Math.max(0, width - leftPadding - rightPadding - 4)
  readonly property real fitScale: shrinkToFit && fitMetrics.advanceWidth > textWidth ? textWidth / fitMetrics.advanceWidth : 1
  readonly property int textPixelSize: Math.max(1, Math.floor(fontSize * fitScale))

  function toggleReveal() {
    revealed = !revealed && password && showsToggle && text.length > 0
  }

  password: true
  passwordMaskDelay: 0
  // Shown text must not reach an input method's suggestions or history.
  inputMethodHints: Qt.ImhSensitiveData | Qt.ImhNoPredictiveText | Qt.ImhNoAutoUppercase
  leadingPadding: horizontalPadding + iconSize + iconGap
  trailingPadding: horizontalPadding + trailingReserve + (eye.visible ? eye.width - eye.inset + Style.spacing.sm : 0)
  font.pixelSize: textPixelSize
  font.letterSpacing: _dotted ? Math.floor(textPixelSize * 0.25) : 0

  // Every new attempt starts hidden.
  onTextChanged: if (text.length === 0) revealed = false
  onEnabledChanged: if (!enabled) revealed = false

  Keys.onPressed: function(event) {
    if (revealOnTab && event.key === Qt.Key_Tab && event.modifiers === Qt.NoModifier) {
      if (!event.isAutoRepeat) toggleReveal()
      event.accepted = true
    } else if (typedOnly && [StandardKey.Paste, StandardKey.Copy, StandardKey.Cut, StandardKey.Undo, StandardKey.Redo].some(key => event.matches(key))) {
      event.accepted = true
    }
  }

  // What the field shows, at full size: the message, spaced dots, or the text.
  TextMetrics {
    id: fitMetrics
    font.family: root.font.family
    font.pixelSize: root.fontSize
    font.letterSpacing: root._dotted ? root.fontSize * 0.25 : 0
    text: !root.shrinkToFit ? "" : root._dotted ? root.passwordCharacter.repeat(root.text.length) : root.text || root.placeholderText
  }

  // Takes the pointer from the field, where a middle click pastes the
  // selection and a drag copies to it.
  MouseArea {
    anchors.fill: parent
    enabled: root.typedOnly
    visible: enabled
    acceptedButtons: Qt.AllButtons
    cursorShape: Qt.IBeamCursor
    onPressed: root.forceActiveFocus()
  }

  Item {
    anchors.left: parent.left
    anchors.leftMargin: root.horizontalPadding + Border.left(root._borderSpec)
    anchors.verticalCenter: parent.verticalCenter
    width: root.iconSize
    height: root.iconSize

    Image {
      id: picture
      anchors.fill: parent
      source: root.iconSource
      sourceSize: Qt.size(width * 2, height * 2)
      fillMode: Image.PreserveAspectFit
      visible: status === Image.Ready
    }

    Text {
      anchors.centerIn: parent
      visible: !picture.visible
      textFormat: Text.PlainText
      text: root.iconText
      color: root.iconColor
      font.family: root.font.family
      font.pixelSize: root.iconSize
    }
  }

  // Crossed out while the text is hidden, and dim until there is some to show.
  // Not a focus target, so typing carries on after a click.
  PanelActionButton {
    id: eye
    objectName: "revealToggle"
    // The button's own space around its glyph, let into the field's padding.
    readonly property real inset: Math.min(root.horizontalPadding, Style.spacing.sm)
    anchors.right: parent.right
    anchors.rightMargin: root.horizontalPadding + Border.right(root._borderSpec) + root.trailingReserve - inset
    anchors.verticalCenter: parent.verticalCenter
    visible: root.password && root.showsToggle
    enabled: root.text.length > 0
    iconText: root.revealed ? "\u{f0208}" : "\u{f0209}"
    tooltipText: root.revealed ? Commons.I18n.t("network.hidePassword") : Commons.I18n.t("network.showPassword")
    foreground: root.foreground
    fontSize: root.iconSize
    onClicked: {
      root.toggleReveal()
      root.forceActiveFocus()
    }
  }
}
