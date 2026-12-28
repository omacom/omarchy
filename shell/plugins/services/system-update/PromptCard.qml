import QtQuick
import QtQuick.Layouts
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Native inline interactive prompt card for pacman conflicts, provider
// choices, and migration confirmations. Keeps the user inside the Omarchy
// Update GUI with full CLI-grade keyboard ergonomics (y/n, digits, j/k, h/l,
// Enter) while failing closed to the terminal for auth and unknown prompts.
BorderSurface {
  id: root

  property var promptData: null
  property int selectedIndex: 0
  property int hoveredIndex: -1
  property bool sending: false
  property string fontFamily: Style.font.family

  property string _promptId: ""
  property string _digitBuffer: ""

  readonly property string promptId: promptData && promptData.id ? String(promptData.id) : ""
  readonly property string kind: promptData && promptData.kind ? String(promptData.kind) : ""
  readonly property string sourceKind: promptData && promptData.source ? String(promptData.source) : "prompt"
  readonly property string question: promptData && promptData.question ? String(promptData.question) : ""
  readonly property var contextLines: (promptData && Array.isArray(promptData.context)) ? promptData.context : []
  readonly property var options: (promptData && Array.isArray(promptData.options)) ? promptData.options : []
  readonly property bool isConfirm: kind === "confirm" || kind === "gum_confirm"
  readonly property bool isChoice: kind === "choice"

  readonly property color fg: Commons.Color.popups.text
  readonly property color dim: Qt.darker(fg, 1.4)
  readonly property color accentTint: sourceKind === "conflict" ? Commons.Color.warning : Commons.Color.accent

  signal replySubmitted(string value)

  function defaultOptionIndex() {
    var opts = (promptData && Array.isArray(promptData.options)) ? promptData.options : []
    for (var i = 0; i < opts.length; i++) {
      if (opts[i] && opts[i].isDefault) return i
    }
    return 0
  }

  function localizedOptionLabel(opt) {
    if (!opt) return ""
    var key = String(opt.key || "").toLowerCase()
    if (isConfirm && key === "y") return Commons.I18n.t("update.promptYes")
    if (isConfirm && key === "n") return Commons.I18n.t("update.promptNo")
    return String(opt.label || "")
  }

  function resetSelection() {
    digitTimer.stop()
    _digitBuffer = ""
    hoveredIndex = -1
    selectedIndex = defaultOptionIndex()
  }

  function moveOption(delta) {
    if (options.length === 0) return
    digitTimer.stop()
    _digitBuffer = ""
    selectedIndex = (selectedIndex + delta + options.length) % options.length
    if (isChoice && choiceList.count > selectedIndex)
      choiceList.positionViewAtIndex(selectedIndex, ListView.Contain)
  }

  function submitSelected() {
    if (sending || !promptData) return
    digitTimer.stop()
    _digitBuffer = ""
    if (selectedIndex >= 0 && selectedIndex < options.length) {
      root.replySubmitted(String(options[selectedIndex].value !== undefined ? options[selectedIndex].value : ""))
    }
  }

  function _findOptionByKey(keyStr) {
    var lower = String(keyStr || "").toLowerCase()
    for (var i = 0; i < options.length; i++) {
      if (String(options[i].key || "").toLowerCase() === lower) return i
    }
    return -1
  }

  function submitByKey(keyChar) {
    if (sending || !promptData) return false
    var lower = String(keyChar || "").toLowerCase()
    if (isConfirm) {
      var idx = _findOptionByKey(lower)
      if (idx >= 0) {
        selectedIndex = idx
        root.replySubmitted(String(options[idx].value !== undefined ? options[idx].value : ""))
        return true
      }
      return false
    }
    if (isChoice && lower >= "0" && lower <= "9") {
      var multiDigit = options.length >= 10
      var nextBuf = _digitBuffer + lower
      var exactIdx = _findOptionByKey(nextBuf)
      var hasLongerPrefix = false
      for (var i = 0; i < options.length; i++) {
        var k = String(options[i].key || "")
        if (k.length > nextBuf.length && k.indexOf(nextBuf) === 0) {
          hasLongerPrefix = true
          break
        }
      }
      if (exactIdx >= 0) {
        selectedIndex = exactIdx
        if (choiceList.count > exactIdx)
          choiceList.positionViewAtIndex(exactIdx, ListView.Contain)
        if (!multiDigit && !hasLongerPrefix) {
          digitTimer.stop()
          _digitBuffer = ""
          root.replySubmitted(String(options[exactIdx].value !== undefined ? options[exactIdx].value : ""))
          return true
        }
        // Multi-digit lists never auto-submit on a timer: highlight the match
        // and let Enter confirm so typing 10 after a pause cannot submit 1.
        _digitBuffer = hasLongerPrefix ? nextBuf : ""
        if (hasLongerPrefix) digitTimer.restart()
        else digitTimer.stop()
        return true
      }
      if (hasLongerPrefix) {
        _digitBuffer = nextBuf
        digitTimer.restart()
        return true
      }
      // If appending failed, try starting a fresh number from this digit.
      if (_digitBuffer !== "") {
        _digitBuffer = ""
        return submitByKey(lower)
      }
      digitTimer.stop()
      _digitBuffer = ""
    }
    return false
  }

  onPromptDataChanged: {
    var nextId = promptData && promptData.id ? String(promptData.id) : ""
    if (nextId !== _promptId) {
      _promptId = nextId
      resetSelection()
    }
  }

  onVisibleChanged: {
    if (!visible) {
      digitTimer.stop()
      _digitBuffer = ""
    }
  }

  // Clears the multi-digit input buffer after a pause; never auto-submits.
  Timer {
    id: digitTimer
    interval: 1200
    repeat: false
    onTriggered: root._digitBuffer = ""
  }

  implicitHeight: contentCol.implicitHeight + Style.spacing.panelPadding * 2
  color: sourceKind === "conflict"
    ? Util.alpha(Commons.Color.warning, 0.08)
    : Util.alpha(Commons.Color.accent, 0.07)
  borderSpec: Border.flat(root.accentTint, Style.normalBorderWidth)
  radius: Style.cornerRadius

  ColumnLayout {
    id: contentCol
    anchors.fill: parent
    anchors.margins: Style.spacing.panelPadding
    spacing: Style.spacing.lg

    // Category heading + sending status
    RowLayout {
      Layout.fillWidth: true
      spacing: Style.spacing.md

      Text {
        textFormat: Text.PlainText
        text: {
          if (root.sourceKind === "conflict") return "!  " + Commons.I18n.t("update.promptTitleConflict").toUpperCase()
          if (root.isChoice) return "\u00b7  " + Commons.I18n.t("update.promptTitleChoice").toUpperCase()
          return "\u00b7  " + Commons.I18n.t("update.promptTitleConfirm").toUpperCase()
        }
        color: root.accentTint
        font.family: root.fontFamily
        font.pixelSize: Style.font.caption
        font.bold: true
        font.letterSpacing: 1.2
      }

      Item { Layout.fillWidth: true }

      Text {
        visible: root.sending
        textFormat: Text.PlainText
        text: Commons.I18n.t("update.promptSending")
        color: root.dim
        font.family: root.fontFamily
        font.pixelSize: Style.font.caption
      }
    }

    // Question headline (bounded so options always remain visible at 420x360)
    Text {
      Layout.fillWidth: true
      textFormat: Text.PlainText
      text: root.question
      color: root.fg
      font.family: root.fontFamily
      font.pixelSize: Style.font.subtitle
      font.bold: true
      wrapMode: Text.WordWrap
      maximumLineCount: 3
      elide: Text.ElideRight
    }

    // Preceding terminal context (scrollable and height-capped)
    BorderSurface {
      visible: root.contextLines.length > 0
      Layout.fillWidth: true
      Layout.preferredHeight: Math.min(Style.space(72), ctxText.implicitHeight + Style.spacing.md * 2)
      Layout.maximumHeight: Style.space(72)
      color: Util.alpha(Commons.Color.background, 0.45)
      borderSpec: Border.controlSpec("normal", root.fg, Commons.Color.accent)
      radius: Style.cornerRadius

      Flickable {
        id: ctxFlick
        anchors.fill: parent
        anchors.margins: Style.spacing.md
        clip: true
        contentHeight: ctxText.implicitHeight
        boundsBehavior: Flickable.StopAtBounds

        Text {
          id: ctxText
          width: ctxFlick.width
          LayoutMirroring.enabled: false
          textFormat: Text.PlainText
          text: root.contextLines.join("\n")
          color: root.dim
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
          wrapMode: Text.WrapAtWordBoundaryOrAnywhere
        }
      }
    }

    // Option buttons for Yes / No confirm prompts
    RowLayout {
      visible: root.isConfirm && root.options.length > 0
      Layout.fillWidth: true
      spacing: Style.spacing.md

      Repeater {
        model: root.isConfirm ? root.options : []

        BorderSurface {
          required property int index
          required property var modelData
          readonly property bool isSelected: root.selectedIndex === index
          readonly property bool isHovered: root.hoveredIndex === index && !isSelected
          readonly property bool isDestructive: modelData && modelData.destructive === true
          readonly property color btnAccent: isDestructive ? Commons.Color.urgent : Commons.Color.accent

          implicitWidth: btnRow.implicitWidth + Style.space(28)
          implicitHeight: Math.max(Style.spacing.controlHeight + Style.space(6), btnRow.implicitHeight + Style.space(14))
          color: isSelected
            ? Util.alpha(btnAccent, 0.20)
            : (isHovered ? Style.hoverFillFor(root.fg, btnAccent) : Style.normalFillFor(root.fg, Commons.Color.accent))
          borderSpec: Border.flat(
            isSelected ? btnAccent : (isHovered ? Util.alpha(btnAccent, 0.65) : Util.alpha(root.fg, 0.32)),
            Style.normalBorderWidth)
          radius: Style.cornerRadius
          opacity: root.sending ? 0.6 : 1.0

          Row {
            id: btnRow
            anchors.centerIn: parent
            spacing: Style.spacing.md

            Text {
              textFormat: Text.PlainText
              text: "[" + String(modelData.key || "") + "]"
              color: isSelected ? btnAccent : root.dim
              font.family: root.fontFamily
              font.pixelSize: Style.font.caption
              font.bold: isSelected
              anchors.verticalCenter: parent.verticalCenter
            }

            Text {
              textFormat: Text.PlainText
              text: {
                var lbl = root.localizedOptionLabel(modelData)
                return (modelData && modelData.isDefault)
                  ? Commons.I18n.t("update.promptOptionDefault").arg(lbl)
                  : lbl
              }
              color: isSelected ? root.fg : root.dim
              font.family: root.fontFamily
              font.pixelSize: Style.font.body
              font.bold: isSelected
              anchors.verticalCenter: parent.verticalCenter
            }
          }

          MouseArea {
            anchors.fill: parent
            enabled: !root.sending
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onEntered: root.hoveredIndex = index
            onExited: if (root.hoveredIndex === index) root.hoveredIndex = -1
            onClicked: {
              root.selectedIndex = index
              root.submitSelected()
            }
          }
        }
      }

      Item { Layout.fillWidth: true }
    }

    // Numbered choice list (pacman providers)
    BorderSurface {
      visible: root.isChoice && root.options.length > 0
      Layout.fillWidth: true
      Layout.fillHeight: true
      Layout.minimumHeight: Style.space(64)
      color: Util.alpha(Commons.Color.background, 0.45)
      borderSpec: Border.controlSpec("normal", root.fg, Commons.Color.accent)
      radius: Style.cornerRadius

      ListView {
        id: choiceList
        anchors.fill: parent
        anchors.margins: Style.spacing.md
        clip: true
        model: root.isChoice ? root.options : []
        spacing: Style.space(3)
        boundsBehavior: Flickable.StopAtBounds

        delegate: BorderSurface {
          required property int index
          required property var modelData
          readonly property bool isSelected: root.selectedIndex === index
          readonly property bool isHovered: root.hoveredIndex === index && !isSelected

          width: choiceList.width
          implicitHeight: Style.spacing.popupRowHeight
          color: isSelected
            ? Style.selectedFillFor(root.fg, Commons.Color.accent)
            : (isHovered ? Style.hoverFillFor(root.fg, Commons.Color.accent) : "transparent")
          borderSpec: isSelected
            ? Border.flat(Commons.Color.accent, Style.normalBorderWidth)
            : Border.none()
          radius: Style.cornerRadius

          RowLayout {
            anchors.fill: parent
            anchors.leftMargin: Style.spacing.md
            anchors.rightMargin: Style.spacing.md
            spacing: Style.spacing.md

            Text {
              Layout.preferredWidth: Style.space(30)
              textFormat: Text.PlainText
              text: String(modelData.key || "") + ")"
              color: isSelected ? Commons.Color.accent : root.dim
              font.family: root.fontFamily
              font.pixelSize: Style.font.bodySmall
              font.bold: isSelected
            }

            Text {
              Layout.fillWidth: true
              textFormat: Text.PlainText
              text: root.localizedOptionLabel(modelData)
              color: isSelected ? root.fg : Util.alpha(root.fg, 0.85)
              font.family: root.fontFamily
              font.pixelSize: Style.font.bodySmall
              font.bold: isSelected
              elide: Text.ElideRight
            }

            Text {
              visible: !!(modelData && modelData.repo && String(modelData.repo) !== "")
              textFormat: Text.PlainText
              text: modelData && modelData.repo ? String(modelData.repo) : ""
              color: root.dim
              font.family: root.fontFamily
              font.pixelSize: Style.font.caption
            }

            Text {
              visible: !!(modelData && modelData.isDefault)
              textFormat: Text.PlainText
              text: (modelData && modelData.repo && String(modelData.repo) !== "" ? "\u00b7  " : "")
                + Commons.I18n.t("update.promptDefault")
              color: isSelected ? Commons.Color.accent : root.dim
              font.family: root.fontFamily
              font.pixelSize: Style.font.caption
            }
          }

          MouseArea {
            anchors.fill: parent
            enabled: !root.sending
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onEntered: root.hoveredIndex = index
            onExited: if (root.hoveredIndex === index) root.hoveredIndex = -1
            onClicked: {
              root.selectedIndex = index
              root.submitSelected()
            }
          }
        }

        WheelScroll { flickable: choiceList }
      }
    }
  }
}
