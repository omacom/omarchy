import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Adding a subscription, in place of the list: pick, name, sign in.
Column {
  id: root
  required property var panel
  spacing: Style.space(14)
  // The panel's key catcher can't see inside this component, so it asks here.
  readonly property bool inputFocused: pasteField.activeFocus || addNameField.activeFocus

  // One agent to add: a large mark over its name.
  component AddChoice: Item {
    id: choice
    property var entry: ({})
    readonly property string state: root.panel.addChecks[entry.signsInAs || entry.providerId] || ""
    readonly property bool available: !!entry.more || !!entry.terminalLogin || state === "first" || state === "additional"
    readonly property bool hasCursor: root.panel.hasKey("choice", entry.providerId)
    implicitHeight: choiceBody.implicitHeight + Style.space(16)
    onHasCursorChanged: if (hasCursor) root.panel.revealItem(choice)

    Column {
      id: choiceBody
      anchors.centerIn: parent
      spacing: Style.space(10)

      // The same square a mark fills, so More's name lines up with theirs.
      Item {
        visible: !!choice.entry.more
        anchors.horizontalCenter: parent.horizontalCenter
        width: Style.font.display * 1.6
        height: width
        scale: choice.hasCursor ? 1.08 : 1.0
        Behavior on scale { NumberAnimation { duration: Style.duration(120); easing.type: Easing.OutQuad } }

        Text {
          anchors.centerIn: parent
          text: "󰇘"
          textFormat: Text.PlainText
          color: choice.hasCursor ? Commons.Color.accent : root.panel.foreground
          font.family: root.panel.fontFamily
          font.pixelSize: Style.font.display * 1.6
        }
      }

      ProviderIcon {
        panel: root.panel
        visible: !choice.entry.more
        anchors.horizontalCenter: parent.horizontalCenter
        provider: choice.entry
        size: Style.font.display * 1.6
        scale: choice.hasCursor ? 1.08 : 1.0
        Behavior on scale { NumberAnimation { duration: Style.duration(120); easing.type: Easing.OutQuad } }
      }

      Text {
        anchors.horizontalCenter: parent.horizontalCenter
        textFormat: Text.PlainText
        text: choice.entry.providerName || ""
        color: choice.hasCursor ? Commons.Color.accent : root.panel.foreground
        font.family: root.panel.fontFamily
        font.pixelSize: Style.font.body
        font.bold: true
      }
    }

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: choice.available ? Qt.PointingHandCursor : Qt.ArrowCursor
      onEntered: root.panel.pointAt("choice", choice.entry.providerId)
      onClicked: root.panel.chooseAddProvider(choice.entry.providerId)
    }
  }

  PanelSeparator { foreground: root.panel.foreground }

  // Pick, in three blocks: a subscription, a model provider, or a model of
  // your own. Each agent is a large mark over its name, four across.
  Column {
    visible: root.panel.picking
    width: parent.width
    spacing: Style.space(14)

    Repeater {
      model: root.panel.picking ? [
        { group: "subscription", label: Commons.I18n.t("agents.blockSubscriptions") },
        { group: "provider", label: Commons.I18n.t("agents.blockProviders") }
      ].filter(function(b) { return root.panel.addGroup(b.group).length > 0 }) : []

      Column {
        id: block
        required property var modelData
        required property int index
        width: parent.width
        spacing: Style.space(10)

        // A line between blocks; the first sits under the hero's own.
        PanelSeparator {
          visible: block.index > 0
          foreground: root.panel.foreground
        }

        PanelSectionHeader {
          text: block.modelData.label
          foreground: root.panel.foreground
          fontFamily: root.panel.fontFamily
        }

        Grid {
          id: choiceRow
          width: parent.width
          columns: root.panel.addColumns
          spacing: Style.space(10)

          Repeater {
            model: root.panel.addGroup(block.modelData.group)

            AddChoice {
              required property var modelData
              entry: modelData
              width: (choiceRow.width - choiceRow.spacing * (root.panel.addColumns - 1)) / root.panel.addColumns
            }
          }
        }
      }
    }

    // A model from a paired machine, or shared by one to pair with, in a
    // block of its own above this machine's.
    Column {
      visible: root.panel.networkOfferCount > 0
      width: parent.width
      spacing: Style.space(10)

      PanelSeparator { foreground: root.panel.foreground }

      PanelSectionHeader {
        text: Commons.I18n.t("agents.blockNetworkModel")
        foreground: root.panel.foreground
        fontFamily: root.panel.fontFamily
      }

      Repeater {
        model: root.panel.ownModelOffers.slice(0, root.panel.networkOfferCount)
        delegate: ownModelRow
      }
    }

    Column {
      visible: root.panel.ownModelOffers.length > root.panel.networkOfferCount || root.panel.localModelUnavailable
      width: parent.width
      spacing: Style.space(10)

      PanelSeparator { foreground: root.panel.foreground }

      PanelSectionHeader {
        text: Commons.I18n.t("agents.blockOwnModel")
        foreground: root.panel.foreground
        fontFamily: root.panel.fontFamily
      }

      Text {
        visible: root.panel.localModelUnavailable
        width: parent.width
        text: Commons.I18n.t("agents.noFittingLocalModel")
        textFormat: Text.PlainText
        color: root.panel.dim
        font.family: root.panel.fontFamily
        font.pixelSize: Style.font.caption
        wrapMode: Text.Wrap
      }

      Repeater {
        model: root.panel.ownModelOffers.slice(root.panel.networkOfferCount)
        delegate: ownModelRow
      }
    }

    // One offered model; its place among all the offers, network ones
    // first, is what the keys and choosing go by.
    Component {
      id: ownModelRow

      Item {
        id: ownModel
        required property var modelData
        required property int index
        readonly property int offerIndex: index + (modelData.host !== "" ? 0 : root.panel.networkOfferCount)
        readonly property bool hasCursor: root.panel.hasKey("ownModel", offerIndex)
        // Too big for the memory free now: dimmed, saying so, and not chosen.
        readonly property var shortfall: modelData.shortfall || null
        readonly property bool recommended: root.panel.offerRecommended(modelData, root.panel.localModelOfferCount)
        readonly property var pairingState: modelData.pair && modelData.target === root.panel.pairingLocal ? root.panel.pairingStatus : null
        readonly property var offerMeterState: modelData.pair ? null : root.panel.offerMeter(modelData)
        readonly property bool downloading: !!offerMeterState && offerMeterState.downloading === true
        width: parent.width
        implicitHeight: ownModelText.implicitHeight + Style.space(16)
        onHasCursorChanged: if (hasCursor) root.panel.revealItem(ownModel)

        CursorSurface {
          anchors.fill: parent
          hasCursor: ownModel.hasCursor || ownModelMouse.containsMouse
          foreground: root.panel.foreground
        }

        // The maker's mark.
        ProviderIcon {
          panel: root.panel
          opacity: ownModel.shortfall ? 0.5 : 1
          id: ownModelMark
          anchors.left: parent.left
          anchors.leftMargin: Style.space(8)
          anchors.verticalCenter: parent.verticalCenter
          provider: ({ providerId: String(ownModel.modelData.vendor || "local") })
          size: Style.font.display
        }

        Column {
          id: ownModelText
          anchors.left: ownModelMark.right
          anchors.leftMargin: Style.space(12)
          anchors.right: parent.right
          anchors.rightMargin: Style.space(8)
          anchors.verticalCenter: parent.verticalCenter
          spacing: Style.space(4)

          Item {
            id: ownModelHeader
            width: parent.width
            implicitHeight: Math.max(ownModelName.implicitHeight, ownModelRecommended.visible ? ownModelRecommended.implicitHeight : 0)

            Text {
              id: ownModelName
              anchors.left: parent.left
              anchors.verticalCenter: parent.verticalCenter
              width: ownModelRecommended.visible
                ? Math.max(0, Math.min(implicitWidth, parent.width - ownModelRecommended.implicitWidth - Style.space(8)))
                : parent.width
              text: ownModel.modelData.name
              textFormat: Text.PlainText
              color: ownModel.shortfall ? root.panel.dim : ownModel.hasCursor ? Commons.Color.accent : root.panel.foreground
              font.family: root.panel.fontFamily
              font.pixelSize: Style.font.body
              font.bold: true
              elide: Text.ElideRight
            }

            CornerRectangle {
              id: ownModelRecommended
              visible: ownModel.recommended
              opacity: ownModel.shortfall ? 0.5 : 1
              anchors.right: parent.right
              anchors.verticalCenter: parent.verticalCenter
              implicitWidth: ownModelRecommendedLabel.implicitWidth + Style.space(12)
              implicitHeight: ownModelRecommendedLabel.implicitHeight + Style.space(4)
              radius: Style.cornerRadius
              color: root.panel.alpha(Commons.Color.accent, 0.14)
              border.width: Style.spacing.hairline
              border.color: root.panel.alpha(Commons.Color.accent, 0.35)

              Text {
                id: ownModelRecommendedLabel
                anchors.centerIn: parent
                text: Commons.I18n.t("localModels.recommended")
                textFormat: Text.PlainText
                color: Commons.Color.accent
                font.family: root.panel.fontFamily
                font.pixelSize: Style.font.caption
                font.bold: true
              }
            }
          }

          // A paired machine's model says whose it is before its facts; a
          // cabled Spark, what setting it up does; one too big for the
          // memory free now, in red, why it can't start; one being paired
          // with, that it's pairing or why pairing failed. While downloading,
          // the progress bar takes this line's place.
          Text {
            visible: !ownModel.downloading
            width: parent.width
            text: ownModel.pairingState ? ownModel.pairingState.text
              : ownModel.shortfall ? root.panel.memoryShortText(ownModel.shortfall)
              : ownModel.modelData.link ? Commons.I18n.t("localModels.linkSetUp")
              : [ownModel.modelData.host, root.panel.ownModelFacts(ownModel.modelData.facts)].filter(function(part) { return part !== "" }).join(" · ")
            textFormat: Text.PlainText
            color: ownModel.pairingState ? (ownModel.pairingState.failed ? root.panel.urgent : root.panel.foreground)
              : ownModel.shortfall ? root.panel.urgent : root.panel.dim
            font.family: root.panel.fontFamily
            font.pixelSize: Style.font.caption
            wrapMode: ownModel.pairingState && ownModel.pairingState.failed ? Text.Wrap : Text.NoWrap
            elide: ownModel.pairingState && ownModel.pairingState.failed ? Text.ElideNone : Text.ElideRight
          }

          // The setup or start begun here: installing, downloading, then
          // loading, as its line will show it.
          LocalMeterRow {
            panel: root.panel
            meter: ownModel.offerMeterState
            visible: !!meter
            width: parent.width
            topPadding: ownModel.downloading ? Style.space(2) : Style.space(6)
          }
        }

        MouseArea {
          id: ownModelMouse
          anchors.fill: parent
          hoverEnabled: true
          cursorShape: ownModel.shortfall ? Qt.ArrowCursor : Qt.PointingHandCursor
          onEntered: root.panel.pointAt("ownModel", ownModel.offerIndex)
          onClicked: root.panel.chooseOwnModel(ownModel.offerIndex)
        }
      }
    }
  }

  // More: the providers behind the More tile, each to the key step, then
  // OpenCode's own sign-in for the rest.
  Column {
    visible: root.panel.addStage === "more"
    width: parent.width
    spacing: Style.space(4)

    PanelSectionHeader {
      text: root.panel.addMore === "moreSubscriptions" ? Commons.I18n.t("agents.blockSubscriptions") : Commons.I18n.t("agents.blockProviders")
      foreground: root.panel.foreground
      fontFamily: root.panel.fontFamily
    }

    Repeater {
      model: root.panel.addStage === "more" ? root.panel.moreChoices : []

      Item {
        id: moreRow
        required property var modelData
        readonly property bool hasCursor: root.panel.hasKey("choice", modelData.providerId)
        width: parent.width
        implicitHeight: Style.space(36)
        onHasCursorChanged: if (hasCursor) root.panel.revealItem(moreRow)

        CursorSurface {
          anchors.fill: parent
          hasCursor: moreRow.hasCursor || moreMouse.containsMouse
          foreground: root.panel.foreground
        }

        ProviderIcon {
          id: moreMark
          panel: root.panel
          visible: !moreRow.modelData.opencode
          anchors.left: parent.left
          anchors.leftMargin: Style.space(8)
          anchors.verticalCenter: parent.verticalCenter
          provider: moreRow.modelData
        }

        Text {
          anchors.left: parent.left
          anchors.leftMargin: Style.space(8) + moreMark.width + Style.space(10)
          anchors.right: parent.right
          anchors.verticalCenter: parent.verticalCenter
          text: moreRow.modelData.providerName
          textFormat: Text.PlainText
          color: moreRow.hasCursor ? Commons.Color.accent : root.panel.foreground
          font.family: root.panel.fontFamily
          font.pixelSize: Style.font.body
          font.bold: !moreRow.modelData.opencode
          elide: Text.ElideRight
        }

        MouseArea {
          id: moreMouse
          anchors.fill: parent
          hoverEnabled: true
          cursorShape: Qt.PointingHandCursor
          onEntered: root.panel.pointAt("choice", moreRow.modelData.providerId)
          onClicked: root.panel.chooseAddProvider(moreRow.modelData.providerId)
        }
      }
    }
  }

  // Name: a second account needs telling apart from the first.
  Column {
    visible: root.panel.addStage === "name"
    width: parent.width
    spacing: Style.space(10)

    Text {
      width: parent.width
      text: Commons.I18n.t("agents.nameAccount")
      textFormat: Text.PlainText
      color: root.panel.dim
      font.family: root.panel.fontFamily
      font.pixelSize: Style.font.caption
      wrapMode: Text.WordWrap
    }

    TextField {
      id: rootNameField
      width: parent.width
      rightPadding: addNameSubmit.width + addNameSubmit.inset * 2
      placeholderText: Commons.I18n.t("agents.placeholderWork")
      foreground: root.panel.foreground
      font.family: root.panel.fontFamily
      font.pixelSize: Style.font.body
      function claimFocus() { if (visible) { text = ""; forceActiveFocus() } }
      function submit() { root.panel.startAdd(text.trim()) }
      onVisibleChanged: claimFocus()
      Component.onCompleted: claimFocus()
      // Enter stops here, or the panel would press its cursor too.
      Keys.onReturnPressed: function(event) { submit(); event.accepted = true }
      Keys.onEnterPressed: function(event) { submit(); event.accepted = true }
      Keys.onEscapePressed: function(event) { root.panel.cancelAdd(); event.accepted = true }

      FieldConfirm {
        id: rootNameSubmit
        panel: root.panel
        onClicked: addNameField.submit()
      }
    }
  }

  // Setting up a subscription: the CLI installing, then logging in through
  // the browser.
  Column {
    visible: root.panel.addStage === "running"
    width: parent.width
    spacing: Style.space(12)

    Text {
      visible: root.panel.addStage === "running" && !root.panel.addSigningIn
      width: parent.width
      textFormat: Text.PlainText
      text: root.panel.addStatus
      color: root.panel.dim
      font.family: root.panel.fontFamily
      font.pixelSize: Style.font.bodySmall
      wrapMode: Text.WordWrap
    }

    Column {
      visible: root.panel.addStage === "running" && root.panel.addSigningIn
      width: parent.width
      spacing: Style.space(10)

      Text {
        width: parent.width
        textFormat: Text.PlainText
        text: root.panel.addKeyEntry
          ? (root.panel.addNeedsPaste ? Commons.I18n.t("agents.enterApiKey") : Commons.I18n.t("agents.checkingKey"))
          : (root.panel.addCheckingCode ? Commons.I18n.t("agents.checkingCode") : Commons.I18n.t("agents.loginBrowser"))
        color: root.panel.foreground
        font.family: root.panel.fontFamily
        font.pixelSize: Style.font.body
        font.bold: true
        wrapMode: Text.WordWrap
      }

      // Only what the plain line doesn't say: which window to use when it's
      // a private one.
      Text {
        visible: root.panel.addPrivate && !root.panel.addCheckingCode
        width: parent.width
        textFormat: Text.PlainText
        text: root.panel.addStatus
        color: root.panel.dim
        font.family: root.panel.fontFamily
        font.pixelSize: Style.font.bodySmall
        wrapMode: Text.WordWrap
      }

      Column {
        visible: root.panel.addCode !== ""
        width: parent.width
        spacing: Style.space(4)

        Text {
          text: Commons.I18n.t("agents.confirmCode")
          textFormat: Text.PlainText
          color: root.panel.dim
          font.family: root.panel.fontFamily
          font.pixelSize: Style.font.caption
        }

        Text {
          textFormat: Text.PlainText
          text: root.panel.addCode
          color: Commons.Color.accent
          font.family: root.panel.fontFamily
          font.pixelSize: Style.font.display
          font.bold: true
          font.letterSpacing: 2
        }
      }

      Column {
        visible: root.panel.addNeedsPaste
        width: parent.width
        spacing: Style.space(6)

        Text {
          width: parent.width
          text: root.panel.addPasteHint || Commons.I18n.t("agents.pasteCode")
          textFormat: Text.PlainText
          color: root.panel.dim
          font.family: root.panel.fontFamily
          font.pixelSize: Style.font.caption
          wrapMode: Text.WordWrap
        }

        TextField {
          id: pasteField
          width: parent.width
          rightPadding: pasteSubmit.width + pasteSubmit.inset * 2
          placeholderText: root.panel.addKeyEntry ? Commons.I18n.t("agents.placeholderApiKey") : Commons.I18n.t("agents.placeholderCode")
          password: true
          foreground: root.panel.foreground
          font.family: root.panel.fontFamily
          font.pixelSize: Style.font.body
          // Enter stops here, or the panel would press its cursor too.
          function submit() { root.panel.submitPaste(text); text = "" }
          Keys.onReturnPressed: function(event) { submit(); event.accepted = true }
          Keys.onEnterPressed: function(event) { submit(); event.accepted = true }
          function syncPasteFocus() {
            root.panel.pasteFieldItem = visible ? pasteField : null
            if (visible) forceActiveFocus()
          }
          onVisibleChanged: syncPasteFocus()
          Component.onCompleted: if (visible) syncPasteFocus()
          Connections {
            target: root.panel
            ignoreUnknownSignals: true
            function onAddStageChanged() { if (root.panel.addStage !== "running") pasteField.text = "" }
            function onAddNeedsPasteChanged() { if (!root.panel.addNeedsPaste) pasteField.text = "" }
          }
          Component.onDestruction: if (root.panel.pasteFieldItem === pasteField) root.panel.pasteFieldItem = null
          Keys.onEscapePressed: function(event) { root.panel.cancelAdd(); event.accepted = true }

          FieldConfirm {
            id: pasteSubmit
            panel: root.panel
            enabled: pasteField.text.trim() !== ""
            onClicked: pasteField.submit()
          }
        }
      }

      TextLink {
        panel: root.panel
        visible: root.panel.pasteLinkShown
        picked: root.panel.hasKey("pasteCode")
        onHovered: root.panel.hoverAt("pasteCode")
        text: Commons.I18n.t("agents.pasteCodeLink")
        onClicked: root.panel.openPasteField()
      }

      TextLink {
        panel: root.panel
        visible: root.panel.addUrl !== "" && !root.panel.addCheckingCode
        picked: root.panel.hasKey("reopenSignIn")
        onHovered: root.panel.hoverAt("reopenSignIn")
        text: Commons.I18n.t("agents.reopenSignIn")
        onClicked: root.panel.reopenSignIn()
      }
    }
  }

  // Failed.
  Text {
    visible: root.panel.addStage === "error"
    width: parent.width
    textFormat: Text.PlainText
    text: root.panel.addResult
    color: root.panel.addStage === "error" ? root.panel.urgent : root.panel.foreground
    font.family: root.panel.fontFamily
    font.pixelSize: Style.font.bodySmall
    wrapMode: Text.WordWrap
  }
}
