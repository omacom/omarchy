import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Adding a subscription, in place of the list: pick, name, sign in.
Column {
  id: add
  required property var panel
  spacing: Style.space(14)
  // The panel's key catcher can't see inside this component, so it asks here.
  readonly property bool inputFocused: pasteField.activeFocus || addNameField.activeFocus

  // One agent to add: a large mark over its name.
  component AddChoice: Item {
    id: choice
    property var entry: ({})
    readonly property string state: add.panel.addChecks[entry.signsInAs || entry.providerId] || ""
    readonly property bool available: !!entry.more || !!entry.terminalLogin || state === "first" || state === "additional"
    readonly property bool hasCursor: add.panel.hasKey("choice", entry.providerId)
    implicitHeight: choiceBody.implicitHeight + Style.space(16)
    onHasCursorChanged: if (hasCursor) add.panel.revealItem(choice)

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
          color: choice.hasCursor ? Commons.Color.accent : add.panel.foreground
          font.family: add.panel.fontFamily
          font.pixelSize: Style.font.display * 1.6
        }
      }

      ProviderIcon {
        panel: add.panel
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
        color: choice.hasCursor ? Commons.Color.accent : add.panel.foreground
        font.family: add.panel.fontFamily
        font.pixelSize: Style.font.body
        font.bold: true
      }
    }

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: choice.available ? Qt.PointingHandCursor : Qt.ArrowCursor
      onEntered: add.panel.pointAt("choice", choice.entry.providerId)
      onClicked: add.panel.chooseAddProvider(choice.entry.providerId)
    }
  }

  PanelSeparator { foreground: add.panel.foreground }

  // Pick, in three blocks: a subscription, a model provider, or a model of
  // your own. Each agent is a large mark over its name, four across.
  Column {
    visible: add.panel.picking
    width: parent.width
    spacing: Style.space(14)

    Repeater {
      model: add.panel.picking ? [
        { group: "subscription", label: Commons.I18n.t("agents.blockSubscriptions") },
        { group: "provider", label: Commons.I18n.t("agents.blockProviders") }
      ].filter(function(b) { return add.panel.addGroup(b.group).length > 0 }) : []

      Column {
        id: block
        required property var modelData
        required property int index
        width: parent.width
        spacing: Style.space(10)

        // A line between blocks; the first sits under the hero's own.
        PanelSeparator {
          visible: block.index > 0
          foreground: add.panel.foreground
        }

        PanelSectionHeader {
          text: block.modelData.label
          foreground: add.panel.foreground
          fontFamily: add.panel.fontFamily
        }

        Grid {
          id: choiceRow
          width: parent.width
          columns: add.panel.addColumns
          spacing: Style.space(10)

          Repeater {
            model: add.panel.addGroup(block.modelData.group)

            AddChoice {
              required property var modelData
              entry: modelData
              width: (choiceRow.width - choiceRow.spacing * (add.panel.addColumns - 1)) / add.panel.addColumns
            }
          }
        }
      }
    }

    // A model from a paired machine, or shared by one to pair with, in a
    // block of its own above this machine's.
    Column {
      visible: add.panel.networkOfferCount > 0
      width: parent.width
      spacing: Style.space(10)

      PanelSeparator { foreground: add.panel.foreground }

      PanelSectionHeader {
        text: Commons.I18n.t("agents.blockNetworkModel")
        foreground: add.panel.foreground
        fontFamily: add.panel.fontFamily
      }

      Repeater {
        model: add.panel.ownModelOffers.slice(0, add.panel.networkOfferCount)
        delegate: ownModelRow
      }
    }

    Column {
      visible: add.panel.ownModelOffers.length > add.panel.networkOfferCount || add.panel.localModelUnavailable
      width: parent.width
      spacing: Style.space(10)

      PanelSeparator { foreground: add.panel.foreground }

      PanelSectionHeader {
        text: Commons.I18n.t("agents.blockOwnModel")
        foreground: add.panel.foreground
        fontFamily: add.panel.fontFamily
      }

      Text {
        visible: add.panel.localModelUnavailable
        width: parent.width
        text: Commons.I18n.t("agents.noFittingLocalModel")
        textFormat: Text.PlainText
        color: add.panel.dim
        font.family: add.panel.fontFamily
        font.pixelSize: Style.font.caption
        wrapMode: Text.Wrap
      }

      Repeater {
        model: add.panel.ownModelOffers.slice(add.panel.networkOfferCount)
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
        readonly property int offerIndex: index + (modelData.host !== "" ? 0 : add.panel.networkOfferCount)
        readonly property bool hasCursor: add.panel.hasKey("ownModel", offerIndex)
        // Too big for the memory free now: dimmed, saying so, and not chosen.
        readonly property var shortfall: modelData.shortfall || null
        readonly property bool recommended: add.panel.offerRecommended(modelData, add.panel.localModelOfferCount)
        readonly property var pairingState: modelData.pair && modelData.target === add.panel.pairingLocal ? add.panel.pairingStatus : null
        readonly property var offerMeterState: modelData.pair ? null : add.panel.offerMeter(modelData)
        readonly property bool downloading: !!offerMeterState && offerMeterState.downloading === true
        width: parent.width
        implicitHeight: ownModelText.implicitHeight + Style.space(16)
        onHasCursorChanged: if (hasCursor) add.panel.revealItem(ownModel)

        CursorSurface {
          anchors.fill: parent
          hasCursor: ownModel.hasCursor || ownModelMouse.containsMouse
          foreground: add.panel.foreground
        }

        // The maker's mark.
        ProviderIcon {
          panel: add.panel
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
              color: ownModel.shortfall ? add.panel.dim : ownModel.hasCursor ? Commons.Color.accent : add.panel.foreground
              font.family: add.panel.fontFamily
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
              color: add.panel.alpha(Commons.Color.accent, 0.14)
              border.width: Style.spacing.hairline
              border.color: add.panel.alpha(Commons.Color.accent, 0.35)

              Text {
                id: ownModelRecommendedLabel
                anchors.centerIn: parent
                text: Commons.I18n.t("localModels.recommended")
                textFormat: Text.PlainText
                color: Commons.Color.accent
                font.family: add.panel.fontFamily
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
              : ownModel.shortfall ? add.panel.memoryShortText(ownModel.shortfall)
              : ownModel.modelData.link ? Commons.I18n.t("localModels.linkSetUp")
              : [ownModel.modelData.host, add.panel.ownModelFacts(ownModel.modelData.facts)].filter(function(part) { return part !== "" }).join(" · ")
            textFormat: Text.PlainText
            color: ownModel.pairingState ? (ownModel.pairingState.failed ? add.panel.urgent : add.panel.foreground)
              : ownModel.shortfall ? add.panel.urgent : add.panel.dim
            font.family: add.panel.fontFamily
            font.pixelSize: Style.font.caption
            wrapMode: ownModel.pairingState && ownModel.pairingState.failed ? Text.Wrap : Text.NoWrap
            elide: ownModel.pairingState && ownModel.pairingState.failed ? Text.ElideNone : Text.ElideRight
          }

          // The setup or start begun here: installing, downloading, then
          // loading, as its line will show it.
          LocalMeterRow {
            panel: add.panel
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
          onEntered: add.panel.pointAt("ownModel", ownModel.offerIndex)
          onClicked: add.panel.chooseOwnModel(ownModel.offerIndex)
        }
      }
    }
  }

  // More: the providers behind the More tile, each to the key step, then
  // OpenCode's own sign-in for the rest.
  Column {
    visible: add.panel.addStage === "more"
    width: parent.width
    spacing: Style.space(4)

    PanelSectionHeader {
      text: add.panel.addMore === "moreSubscriptions" ? Commons.I18n.t("agents.blockSubscriptions") : Commons.I18n.t("agents.blockProviders")
      foreground: add.panel.foreground
      fontFamily: add.panel.fontFamily
    }

    Repeater {
      model: add.panel.addStage === "more" ? add.panel.moreChoices : []

      Item {
        id: moreRow
        required property var modelData
        readonly property bool hasCursor: add.panel.hasKey("choice", modelData.providerId)
        width: parent.width
        implicitHeight: Style.space(36)
        onHasCursorChanged: if (hasCursor) add.panel.revealItem(moreRow)

        CursorSurface {
          anchors.fill: parent
          hasCursor: moreRow.hasCursor || moreMouse.containsMouse
          foreground: add.panel.foreground
        }

        ProviderIcon {
          id: moreMark
          panel: add.panel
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
          color: moreRow.hasCursor ? Commons.Color.accent : add.panel.foreground
          font.family: add.panel.fontFamily
          font.pixelSize: Style.font.body
          font.bold: !moreRow.modelData.opencode
          elide: Text.ElideRight
        }

        MouseArea {
          id: moreMouse
          anchors.fill: parent
          hoverEnabled: true
          cursorShape: Qt.PointingHandCursor
          onEntered: add.panel.pointAt("choice", moreRow.modelData.providerId)
          onClicked: add.panel.chooseAddProvider(moreRow.modelData.providerId)
        }
      }
    }
  }

  // Name: a second account needs telling apart from the first.
  Column {
    visible: add.panel.addStage === "name"
    width: parent.width
    spacing: Style.space(10)

    Text {
      width: parent.width
      text: Commons.I18n.t("agents.nameAccount")
      textFormat: Text.PlainText
      color: add.panel.dim
      font.family: add.panel.fontFamily
      font.pixelSize: Style.font.caption
      wrapMode: Text.WordWrap
    }

    TextField {
      id: addNameField
      width: parent.width
      rightPadding: addNameSubmit.width + addNameSubmit.inset * 2
      placeholderText: Commons.I18n.t("agents.placeholderWork")
      foreground: add.panel.foreground
      font.family: add.panel.fontFamily
      font.pixelSize: Style.font.body
      function claimFocus() { if (visible) { text = ""; forceActiveFocus() } }
      function submit() { add.panel.startAdd(text.trim()) }
      onVisibleChanged: claimFocus()
      Component.onCompleted: claimFocus()
      // Enter stops here, or the panel would press its cursor too.
      Keys.onReturnPressed: function(event) { submit(); event.accepted = true }
      Keys.onEnterPressed: function(event) { submit(); event.accepted = true }
      Keys.onEscapePressed: function(event) { add.panel.cancelAdd(); event.accepted = true }

      FieldConfirm {
        id: addNameSubmit
        panel: add.panel
        onClicked: addNameField.submit()
      }
    }
  }

  // Setting up a subscription: the CLI installing, then logging in through
  // the browser.
  Column {
    visible: add.panel.addStage === "running"
    width: parent.width
    spacing: Style.space(12)

    Text {
      visible: add.panel.addStage === "running" && !add.panel.addSigningIn
      width: parent.width
      textFormat: Text.PlainText
      text: add.panel.addStatus
      color: add.panel.dim
      font.family: add.panel.fontFamily
      font.pixelSize: Style.font.bodySmall
      wrapMode: Text.WordWrap
    }

    Column {
      visible: add.panel.addStage === "running" && add.panel.addSigningIn
      width: parent.width
      spacing: Style.space(10)

      Text {
        width: parent.width
        textFormat: Text.PlainText
        text: add.panel.addKeyEntry
          ? (add.panel.addNeedsPaste ? Commons.I18n.t("agents.enterApiKey") : Commons.I18n.t("agents.checkingKey"))
          : (add.panel.addCheckingCode ? Commons.I18n.t("agents.checkingCode") : Commons.I18n.t("agents.loginBrowser"))
        color: add.panel.foreground
        font.family: add.panel.fontFamily
        font.pixelSize: Style.font.body
        font.bold: true
        wrapMode: Text.WordWrap
      }

      // Only what the plain line doesn't say: which window to use when it's
      // a private one.
      Text {
        visible: add.panel.addPrivate && !add.panel.addCheckingCode
        width: parent.width
        textFormat: Text.PlainText
        text: add.panel.addStatus
        color: add.panel.dim
        font.family: add.panel.fontFamily
        font.pixelSize: Style.font.bodySmall
        wrapMode: Text.WordWrap
      }

      Column {
        visible: add.panel.addCode !== ""
        width: parent.width
        spacing: Style.space(4)

        Text {
          text: Commons.I18n.t("agents.confirmCode")
          textFormat: Text.PlainText
          color: add.panel.dim
          font.family: add.panel.fontFamily
          font.pixelSize: Style.font.caption
        }

        Text {
          textFormat: Text.PlainText
          text: add.panel.addCode
          color: Commons.Color.accent
          font.family: add.panel.fontFamily
          font.pixelSize: Style.font.display
          font.bold: true
          font.letterSpacing: 2
        }
      }

      Column {
        visible: add.panel.addNeedsPaste
        width: parent.width
        spacing: Style.space(6)

        Text {
          width: parent.width
          text: add.panel.addPasteHint || Commons.I18n.t("agents.pasteCode")
          textFormat: Text.PlainText
          color: add.panel.dim
          font.family: add.panel.fontFamily
          font.pixelSize: Style.font.caption
          wrapMode: Text.WordWrap
        }

        TextField {
          id: pasteField
          width: parent.width
          rightPadding: pasteSubmit.width + pasteSubmit.inset * 2
          placeholderText: add.panel.addKeyEntry ? Commons.I18n.t("agents.placeholderApiKey") : Commons.I18n.t("agents.placeholderCode")
          password: true
          foreground: add.panel.foreground
          font.family: add.panel.fontFamily
          font.pixelSize: Style.font.body
          // Enter stops here, or the panel would press its cursor too.
          function submit() { add.panel.submitPaste(text); text = "" }
          Keys.onReturnPressed: function(event) { submit(); event.accepted = true }
          Keys.onEnterPressed: function(event) { submit(); event.accepted = true }
          function syncPasteFocus() {
            add.panel.pasteFieldItem = visible ? pasteField : null
            if (visible) forceActiveFocus()
          }
          onVisibleChanged: syncPasteFocus()
          Component.onCompleted: if (visible) syncPasteFocus()
          Connections {
            target: add.panel
            ignoreUnknownSignals: true
            function onAddStageChanged() { if (add.panel.addStage !== "running") pasteField.text = "" }
            function onAddNeedsPasteChanged() { if (!add.panel.addNeedsPaste) pasteField.text = "" }
          }
          Component.onDestruction: if (add.panel.pasteFieldItem === pasteField) add.panel.pasteFieldItem = null
          Keys.onEscapePressed: function(event) { add.panel.cancelAdd(); event.accepted = true }

          FieldConfirm {
            id: pasteSubmit
            panel: add.panel
            enabled: pasteField.text.trim() !== ""
            onClicked: pasteField.submit()
          }
        }
      }

      TextLink {
        panel: add.panel
        visible: add.panel.pasteLinkShown
        picked: add.panel.hasKey("pasteCode")
        onHovered: add.panel.hoverAt("pasteCode")
        text: Commons.I18n.t("agents.pasteCodeLink")
        onClicked: add.panel.openPasteField()
      }

      TextLink {
        panel: add.panel
        visible: add.panel.addUrl !== "" && !add.panel.addCheckingCode
        picked: add.panel.hasKey("reopenSignIn")
        onHovered: add.panel.hoverAt("reopenSignIn")
        text: Commons.I18n.t("agents.reopenSignIn")
        onClicked: add.panel.reopenSignIn()
      }
    }
  }

  // Failed.
  Text {
    visible: add.panel.addStage === "error"
    width: parent.width
    textFormat: Text.PlainText
    text: add.panel.addResult
    color: add.panel.addStage === "error" ? add.panel.urgent : add.panel.foreground
    font.family: add.panel.fontFamily
    font.pixelSize: Style.font.bodySmall
    wrapMode: Text.WordWrap
  }
}
