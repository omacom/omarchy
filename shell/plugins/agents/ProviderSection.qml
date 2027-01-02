import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "../panels/elsewhen/Model.js" as Reorder
import "../panels/tailscale" as Tailscale
import "AgentsModel.js" as AgentsModel

// One line: a subscription account, a pay-as-you-go provider, or a running
// local model. Its mark, name, and plan, its buttons, then its limits; a
// prepaid provider shows its balance instead.
Column {
  id: section
  required property var panel
  property var provider: null
  property int providerIndex: -1
  // An account's line: its account, renamed in place by clicking its name.
  readonly property var account: provider ? (provider.account || null) : null
  // A local model's line: where it runs and what it is, and, on this
  // machine, how it is now and what it's doing.
  readonly property var local: provider ? (provider.localModel || null) : null
  readonly property var localState: local ? panel.localModelState(local) : null
  readonly property var localActions: panel.localLineActions(provider)
  // Stopped, it steps back, so the one running stands out.
  readonly property bool resting: !!localState && ["active", "activating", "installing"].indexOf(localState.unit) < 0
  // An update has one bar of its own from the press to the end, through
  // the reload of a model that ran, and never runs back. The press counts
  // until the engine says it's updating, which takes a moment; one that
  // never does (the command failed) lets the bar go after 20 seconds.
  property bool updateAsked: false
  readonly property bool updating: !!localState && ["installing", "removing"].indexOf(localState.unit) < 0 && (localState.updating === true || updateAsked)
  property double updateStartedMs: 0
  property real updateFill: 0
  readonly property real updateTarget: updating ? AgentsModel.updateProgress(localState, updateStartedMs, panel.nowMs) : 0
  onUpdateTargetChanged: updateFill = Math.max(updateFill, updateTarget)
  function askUpdate() {
    updateAsked = true
    askTimer.restart()
  }
  Timer {
    id: askTimer
    interval: 20000
    onTriggered: section.updateAsked = false
  }
  onLocalStateChanged: if (updateAsked && !!localState && localState.updating === true) {
    updateAsked = false
    askTimer.stop()
  }
  onUpdatingChanged: if (updating) {
    updateStartedMs = Date.now()
    updateFill = 0
  }
  Component.onCompleted: if (updating) updateStartedMs = Date.now()
  readonly property var localMeter: {
    if (!updating) return panel.localMeter(localState, false)
    var progress = localState.update_progress
    return { title: Commons.I18n.t("localModels.updating"), value: updateFill,
             rate: progress && progress.phase === "downloading" ? AgentsModel.downloadRate(Number(progress.rate_bytes_s) || 0, Commons.I18n) : "" }
  }
  property bool editingName: false
  property string renamedTo: ""
  readonly property string accountLabel: renamedTo !== "" ? renamedTo : account ? String(account.label || account.id || "") : ""
  readonly property string accountName: provider ? String((provider.account && provider.account.email) || provider.accountName || "") : ""
  onAccountChanged: renamedTo = ""
  onEditingNameChanged: panel.renaming = editingName

  function startRename() {
    panel.focusKeys()
    editingName = true
    nameField.text = accountLabel
    nameField.forceActiveFocus()
    nameField.selectAll()
  }

  function finishRename(save) {
    if (!editingName) return
    var value = nameField.text.trim()
    editingName = false
    if (nameField.activeFocus) panel.focusKeys()
    if (save && value !== "" && value !== accountLabel) {
      renamedTo = value
      panel.renameAccount(provider, account, value)
    }
  }
  readonly property var windows: panel.displayWindows(provider)
  // A note on numbers that aren't current sits where the first limit's time
  // left would, when that limit has none to show; else beside the name.
  readonly property bool noteInRow: windows.length > 0 && panel.resetMsFor(windows[0]) <= 0
  readonly property var balance: provider ? (provider.balance || null) : null
  readonly property var spend: provider ? (provider.spend || null) : null
  spacing: Style.space(16)
  readonly property bool dragged: panel.dragIndex === providerIndex
  // The pointer or the keyboard, whichever moved last, is on this agent.
  readonly property bool engaged: panel.pointerActive ? sectionHover.hovered : panel.providerIndexOfKey() === providerIndex
  readonly property var desktop: panel.desktopFor(provider)
  readonly property bool prefersGui: panel.prefersGui(provider)
  readonly property bool makesOpen: panel.makesOpenIndex === providerIndex
  onEngagedChanged: {
    if (!engaged && makesOpen) panel.makesOpenIndex = -1
    // Once the change settles: moving the cursor while keyTarget is being
    // worked out is a binding loop, which can leave Delete with no line.
    if (engaged) Qt.callLater(panel.pointerOnLine, providerIndex)
  }
  HoverHandler { id: sectionHover }
  z: dragged ? 2 : 0
  opacity: dragged ? 0.9 : 1
  transform: Translate {
    y: Reorder.rowShift(section.providerIndex, section.panel.dragIndex, section.panel.dragTarget,
                        section.panel.dragOffset, section.panel.rowPitches[section.panel.dragIndex] || 0)
    Behavior on y {
      enabled: section.panel.dragIndex >= 0 && !section.dragged
      NumberAnimation {
        duration: Style.duration(150)
        easing.type: Easing.Bezier
        easing.bezierCurve: Style.easeOut
      }
    }
  }

  PanelSeparator { foreground: section.panel.foreground }

  Item {
    id: sectionHead
    width: parent.width
    // Where the line's text has to stop: before its buttons.
    readonly property real textEnd: sectionActions.x - Style.space(8)
    implicitHeight: Math.max(sectionMark.height, sectionName.implicitHeight)
    // Lit for the keyboard, and as the drop spot while an agent is dragged.
    readonly property bool lit: section.panel.dragProviderId !== "" ? section.panel.dragTarget === section.providerIndex : section.panel.hasKey("provider", section.providerIndex)
    onLitChanged: if (lit && section.panel.dragProviderId === "") section.panel.revealItem(sectionHead)

    // Only the mark is lit: it's the handle the agent moves by.
    CursorSurface {
      anchors.fill: sectionMark
      anchors.margins: -Style.space(5)
      z: -1
      hasCursor: sectionHead.lit
      foreground: section.panel.foreground
    }

    ProviderIcon {
      id: sectionMark
      panel: section.panel
      anchors.left: parent.left
      anchors.verticalCenter: parent.verticalCenter
      provider: section.provider
      opacity: section.resting ? 0.45 : 1

      // The mark is the handle for dragging the agent up or down the page.
      MouseArea {
        anchors.fill: parent
        anchors.margins: -Style.space(4)
        hoverEnabled: true
        preventStealing: true
        cursorShape: pressed ? Qt.ClosedHandCursor : Qt.OpenHandCursor
        onPressed: function(mouse) {
          section.panel.beginProviderDrag(section.providerIndex, mapToItem(section.panel.column, mouse.x, mouse.y).y)
        }
        onPositionChanged: function(mouse) {
          if (pressed) section.panel.dragProviderOver(mapToItem(section.panel.column, mouse.x, mouse.y).y)
        }
        onReleased: section.panel.dropProvider()
        onCanceled: section.panel.settleProviderDrag(true)
      }
    }

    Text {
      id: sectionName
      anchors.left: sectionMark.right
      anchors.leftMargin: Style.space(10)
      anchors.verticalCenter: parent.verticalCenter
      textFormat: Text.PlainText
      text: section.provider ? section.provider.providerName : ""
      width: Math.max(0, Math.min(implicitWidth, sectionHead.textEnd - x))
      elide: Text.ElideRight
      color: section.panel.foreground
      opacity: section.resting ? 0.45 : 1
      font.family: section.panel.fontFamily
      font.pixelSize: Style.font.body
      font.bold: true
    }

    // An account's name reads like its plan, before it: Claude Work · Max 20x.
    Text {
      id: sectionAccount
      anchors.left: sectionName.right
      anchors.leftMargin: Style.space(8)
      anchors.baseline: sectionName.baseline
      visible: !!section.account && !section.editingName
      width: Math.max(0, Math.min(implicitWidth, sectionHead.textEnd - x))
      elide: Text.ElideRight
      textFormat: Text.PlainText
      text: section.accountLabel
      color: sectionHead.lit ? Commons.Color.accent : section.panel.dim
      font.family: section.panel.fontFamily
      font.pixelSize: Style.font.caption
      font.underline: accountNameMouse.containsMouse

      MouseArea {
        id: accountNameMouse
        anchors.fill: parent
        enabled: !!section.account
        hoverEnabled: true
        cursorShape: Qt.IBeamCursor
        onClicked: section.startRename()
      }

      PanelToolTip {
        visible: accountNameMouse.containsMouse && !!section.account && section.accountName !== ""
        text: section.accountName
      }
    }

    TextField {
      id: nameField
      visible: section.editingName
      anchors.left: sectionName.right
      anchors.leftMargin: Style.space(8)
      anchors.right: sectionActions.left
      anchors.rightMargin: Style.space(8)
      anchors.verticalCenter: sectionName.verticalCenter
      rightPadding: renameSave.width + renameSave.inset * 2
      foreground: section.panel.foreground
      font.family: section.panel.fontFamily
      font.pixelSize: Style.font.body
      horizontalPadding: Style.space(4)
      verticalPadding: Style.space(1)
      // Enter stops here, or the panel would press its cursor too.
      Keys.onReturnPressed: function(event) { section.finishRename(true); event.accepted = true }
      Keys.onEnterPressed: function(event) { section.finishRename(true); event.accepted = true }
      onActiveFocusChanged: if (!activeFocus) section.finishRename(false)
      Keys.onEscapePressed: function(event) {
        section.finishRename(false)
        event.accepted = true
      }

      FieldConfirm {
        id: renameSave
        panel: section.panel
        inset: Style.space(2)
        size: Math.max(1, Math.round(nameField.height - Style.space(4)))
        fontSize: Style.font.iconSmall
        enabled: nameField.text.trim() !== ""
        onClicked: section.finishRename(true)
      }
    }

    // The plan reads as part of the name: Claude Max 20x.
    Text {
      id: sectionPlan
      anchors.left: sectionAccount.visible ? sectionAccount.right : sectionName.right
      anchors.leftMargin: Style.space(8)
      anchors.baseline: sectionName.baseline
      visible: !section.editingName && text !== ""
      width: Math.max(0, Math.min(implicitWidth, sectionHead.textEnd - x))
      elide: Text.ElideRight
      textFormat: Text.PlainText
      text: {
        var plan = section.panel.planLabel(section.provider)
        return plan !== "" && section.account ? "· " + plan : plan
      }
      color: section.panel.dim
      font.family: section.panel.fontFamily
      font.pixelSize: Style.font.caption

      HoverHandler { id: planHover }

      PanelToolTip {
        visible: planHover.hovered && sectionPlan.visible && section.accountName !== ""
        text: section.accountName
      }
    }

    UsageNote {
      panel: section.panel
      anchors.left: sectionPlan.visible ? sectionPlan.right : (sectionAccount.visible ? sectionAccount.right : sectionName.right)
      anchors.leftMargin: Style.space(8)
      anchors.verticalCenter: sectionName.verticalCenter
      visible: !section.editingName && !section.noteInRow && message !== ""
      record: section.provider
    }

    // The line's buttons, from the right: its preferred launch button (GUI
    // or terminal), the other mode on hover/focus, its makes, its star, and
    // remove. Hidden ones take no room, but an unlit star keeps its place so
    // the others don't move.
    Row {
      id: sectionActions
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      layoutDirection: Qt.RightToLeft
      spacing: Style.space(6)

      Row {
        id: sectionLaunchButtons
        anchors.verticalCenter: parent.verticalCenter
        visible: section.panel.launches(section.provider) || (!!section.desktop && (section.prefersGui || section.engaged))
        layoutDirection: section.prefersGui ? Qt.LeftToRight : Qt.RightToLeft
        spacing: Style.space(6)

        // Opens the coding agent made for this subscription: Codex for OpenAI,
        // Claude Code for Anthropic.
        PanelActionButton {
          outlined: true
          id: sectionLaunch
          anchors.verticalCenter: parent.verticalCenter
          visible: section.panel.launches(section.provider) && (!section.prefersGui || section.engaged)
          iconText: "󰞷"
          tooltipText: Commons.I18n.t("agents.launchHarness").arg(section.panel.lineName(section.provider))
          foreground: section.panel.foreground
          fontFamily: section.panel.fontFamily
          hasCursor: section.panel.hasKey("providerLaunch", section.providerIndex)
          onHovered: function(isHovered) { if (isHovered) section.panel.hoverAt("providerLaunch", section.providerIndex) }
          onClicked: section.panel.runLine(section.provider)
        }

        // The subscription's desktop app, when installed or installable on demand.
        PanelActionButton {
          outlined: true
          id: sectionDesktop
          readonly property var entry: section.desktop
          anchors.verticalCenter: parent.verticalCenter
          visible: !!entry && (section.prefersGui || section.engaged)
          iconText: "󰍹"
          tooltipText: entry ? Commons.I18n.t("agents.openDesktopApp").arg(entry.name) : ""
          foreground: section.panel.foreground
          fontFamily: section.panel.fontFamily
          hasCursor: section.panel.hasKey("providerDesktop", section.providerIndex)
          onHovered: function(isHovered) { if (isHovered) section.panel.hoverAt("providerDesktop", section.providerIndex) }
          onClicked: section.panel.launchDesktop(section.provider)
        }
      }

      // Making something with this line's agent, as the starter tiles do
      // with the default: one sparkles icon on the line in use, which opens
      // into the two.
      PanelActionButton {
        outlined: true
        id: sectionSparkles
        anchors.verticalCenter: parent.verticalCenter
        visible: section.panel.launches(section.provider) && section.engaged && !section.makesOpen
        iconText: "󰙴"
        tooltipText: Commons.I18n.t("agents.makeSomethingWith").arg(section.panel.lineName(section.provider))
        foreground: section.panel.foreground
        fontFamily: section.panel.fontFamily
        hasCursor: section.panel.hasKey("makeToggle", section.providerIndex)
        onHovered: function(isHovered) { if (isHovered) section.panel.hoverAt("makeToggle", section.providerIndex) }
        onClicked: section.panel.openMakes(section.providerIndex)
      }

      Row {
        id: sectionMakes
        anchors.verticalCenter: parent.verticalCenter
        visible: section.makesOpen
        spacing: Style.space(2)

        Repeater {
          model: section.panel.starterPrompts

          PanelActionButton {
            outlined: true
            required property var modelData
            iconText: modelData.glyph
            tooltipText: Commons.I18n.t("agents.makeWith").arg(modelData.label.toLowerCase()).arg(section.panel.lineName(section.provider))
            foreground: section.panel.foreground
            fontFamily: section.panel.fontFamily
            hasCursor: section.panel.hasKey("make:" + modelData.kind, section.providerIndex)
            onHovered: function(isHovered) { if (isHovered) section.panel.hoverAt("make:" + modelData.kind, section.providerIndex) }
            onClicked: section.panel.runLine(section.provider, modelData.kind)
          }
        }
      }

      // A model on this machine starts and stops here: play, or pause.
      // Greyed out, not disabled, where it won't fit, so the reason still
      // shows on hover.
      PanelActionButton {
        outlined: true
        id: localToggle
        anchors.verticalCenter: parent.verticalCenter
        visible: section.localActions.indexOf("toggle") >= 0
        readonly property bool stops: !!section.localState && ["active", "activating"].indexOf(section.localState.unit) >= 0
        readonly property bool blocked: AgentsModel.localStartBlocked(section.localState)
        iconText: stops ? "󰏤" : "󰐊"
        tooltipText: blocked ? String(section.localState.fit_reason || "") || Commons.I18n.t("localModels.notEnoughMemory")
          : stops ? Commons.I18n.t("localModels.stop") : Commons.I18n.t("localModels.start")
        foreground: blocked ? section.panel.dim : section.panel.foreground
        opacity: blocked ? 0.5 : 1
        fontFamily: section.panel.fontFamily
        hasCursor: section.panel.hasKey("localToggle", section.providerIndex)
        onHovered: function(isHovered) { if (isHovered) section.panel.hoverAt("localToggle", section.providerIndex) }
        onClicked: section.panel.runLocalAction(section.local, "toggle")
      }

      // Shares the running model with the tailnet, or stops sharing it: the
      // Tailscale mark, dim while private, and in the icons' color while
      // shared, when its tooltip counts the machines using it.
      PanelActionButton {
        outlined: true
        id: localShare
        anchors.verticalCenter: parent.verticalCenter
        visible: section.localActions.indexOf("share") >= 0
        readonly property bool shared: !!section.localState && section.localState.shared === true
        readonly property int users: shared && section.panel.localModelsService ? (section.panel.localModelsService.shareClients[section.localState.recipe] || 0) : 0
        tooltipText: users > 0 ? Commons.I18n.tn("localModels.networkSharedUsers", users).arg(Commons.I18n.formatNumber(users))
          : shared ? Commons.I18n.t("localModels.networkStopSharing") : Commons.I18n.t("localModels.networkShare")
        foreground: section.panel.foreground
        fontFamily: section.panel.fontFamily
        hasCursor: section.panel.hasKey("localShare", section.providerIndex)
        onHovered: function(isHovered) { if (isHovered) section.panel.hoverAt("localShare", section.providerIndex) }
        onClicked: section.panel.runLocalAction(section.local, "share")

        Tailscale.TailscaleIcon {
          anchors.centerIn: parent
          // The mark fills its box where a font glyph leaves padding around
          // its ink, so it's drawn smaller to sit no larger than the pause.
          iconSize: Math.round(Style.font.icon * 0.7)
          color: localShare.shared || localShare._hot ? section.panel.foreground : section.panel.dim
        }
      }

      // The catalog has a newer runtime, weights or settings for this model
      // than it was set up with. Updating restarts it, so it's offered,
      // never done on its own; while it runs the button stays, dimmed.
      PanelActionButton {
        outlined: true
        id: localUpdate
        anchors.verticalCenter: parent.verticalCenter
        visible: section.updating || section.localActions.indexOf("update") >= 0
        // The arrows the bar's system update shows, drawn to the play's
        // size: this glyph fills more of its box than the play and pause do.
        iconText: ""
        fontSize: Math.round(Style.font.icon * 0.8)
        tooltipText: section.updating ? Commons.I18n.t("localModels.updating") : AgentsModel.updateTip(section.localState, Commons.I18n)
        foreground: section.updating ? section.panel.dim : section.panel.foreground
        opacity: section.updating ? 0.5 : 1
        fontFamily: section.panel.fontFamily
        hasCursor: section.panel.hasKey("localUpdate", section.providerIndex)
        onHovered: function(isHovered) { if (isHovered) section.panel.hoverAt("localUpdate", section.providerIndex) }
        onClicked: if (!section.updating) section.panel.runLocalAction(section.local, "update")
      }

      // The default's star is filled: the default agent, and with several
      // accounts the one in use. Another line's makes it the default.
      PanelActionButton {
        outlined: true
        id: sectionStar
        anchors.verticalCenter: parent.verticalCenter
        visible: section.panel.defaultIdFor(section.provider) !== "" && !(on && section.engaged)
        readonly property bool on: section.panel.starred(section.provider, section.account)
        // The default's star shows only at rest; another shows when it's
        // engaged, and keeps its place either way so the terminal button
        // doesn't move.
        readonly property bool shown: on || section.engaged
        opacity: shown ? 1 : 0
        enabled: shown
        iconText: on ? "󰓎" : "󰓒"
        tooltipText: on
          ? Commons.I18n.t("agents.isDefault")
          : Commons.I18n.t("agents.makeDefault").arg(section.panel.lineName(section.provider))
        foreground: on ? Commons.Color.accent : section.panel.foreground
        fontFamily: section.panel.fontFamily
        hasCursor: section.panel.hasKey("providerStar", section.providerIndex)
        onHovered: function(isHovered) { if (isHovered) section.panel.hoverAt("providerStar", section.providerIndex) }
        onClicked: section.panel.makeDefault(section.provider, section.account)
      }

      // Opens the same confirmation as Delete / x.
      PanelActionButton {
        id: sectionRemove
        outlined: true
        anchors.verticalCenter: parent.verticalCenter
        visible: section.engaged && !section.makesOpen && section.panel.removable(section.provider)
        iconText: "󰅚"
        tooltipText: section.local && section.local.host !== ""
          ? Commons.I18n.t("agents.unlink")
          : Commons.I18n.t("common.delete")
        foreground: section.panel.foreground
        fontFamily: section.panel.fontFamily
        hasCursor: section.panel.hasKey("providerRemove", section.providerIndex)
        onHovered: function(isHovered) { if (isHovered) section.panel.hoverAt("providerRemove", section.providerIndex) }
        onClicked: section.panel.deleteTarget = section.provider
      }
    }
  }

  // The machine a local model runs on when that isn't this one, then its
  // memory, speed, and context. While downloading, the progress bar takes
  // this line's place.
  Text {
    visible: !!section.local && text !== "" && !(section.localMeter && section.localMeter.downloading === true)
    width: parent.width
    textFormat: Text.PlainText
    text: section.local ? [section.local.host, section.panel.ownModelFacts(section.local)].filter(function(part) { return part !== "" }).join(" · ") : ""
    color: section.panel.dim
    opacity: section.resting ? 0.6 : 1
    font.family: section.panel.fontFamily
    font.pixelSize: Style.font.caption
    elide: Text.ElideRight
  }

  // A model on this machine at work: its download, load, stop, update or
  // removal, against how long that took last time.
  LocalMeterRow {
    panel: section.panel
    visible: !!section.localMeter && !section.localMeter.failed
    width: parent.width
    meter: section.localMeter
  }

  // Why a model on this machine stopped or its setup failed, which opens
  // its logs.
  TextLink {
    panel: section.panel
    visible: !!section.localMeter && section.localMeter.logs === true
    width: Math.min(implicitWidth, parent.width)
    text: visible ? section.localMeter.title : ""
    idleColor: section.panel.urgent
    hotColor: section.panel.urgent
    wrapMode: Text.Wrap
    picked: section.panel.hasKey("localLogs", section.providerIndex)
    onHovered: section.panel.hoverAt("localLogs", section.providerIndex)
    tooltip: Commons.I18n.t("localModels.showLogsTip")
    onClicked: section.panel.showLocalLogs(section.localState)
  }

  // A stopped model too big for the memory free now.
  Text {
    visible: !!section.localMeter && section.localMeter.failed === true && section.localMeter.logs !== true
    width: parent.width
    textFormat: Text.PlainText
    text: visible ? section.localMeter.title : ""
    color: Commons.Color.warning
    font.family: section.panel.fontFamily
    font.pixelSize: Style.font.caption
    wrapMode: Text.Wrap
  }

  // Sharing that Tailscale refused, with the way to fix it.
  Text {
    readonly property string error: section.localState && section.localState.shared === true && section.panel.localModelsService
      ? String(section.panel.localModelsService.localModel.share_error || "") : ""
    visible: error !== ""
    width: parent.width
    textFormat: Text.PlainText
    text: error
    color: section.panel.urgent
    font.family: section.panel.fontFamily
    font.pixelSize: Style.font.caption
    wrapMode: Text.Wrap
  }

  // A sign-in to redo, for the line's account when it's one of several.
  TextLink {
    panel: section.panel
    visible: section.panel.needsSignIn(section.provider)
    picked: section.panel.hasKey("providerSignin", section.providerIndex)
    onHovered: section.panel.hoverAt("providerSignin", section.providerIndex)
    text: Commons.I18n.t("agents.signInRequired")
    idleColor: section.panel.urgent
    tooltip: section.account
      ? Commons.I18n.t("agents.signInAgainAccount")
      : Commons.I18n.t("agents.signInAgainProvider").arg(section.provider ? section.provider.providerName : "")
    onClicked: section.panel.signInAgain(section.provider, section.account)
  }

  Column {
    visible: section.windows.length > 0
    width: parent.width
    spacing: Style.space(12)

    Repeater {
      model: section.windows

      CompactLimit {
        panel: section.panel
        required property var modelData
        required property int index
        width: section.width
        window: modelData
        note: index === 0 && section.noteInRow ? section.provider : null
        stale: !!section.provider && section.provider.limitsStale === true
        fetchedAt: section.provider ? Number(section.provider.limitsFetchedAt || 0) : 0
      }
    }

    Text {
      textFormat: Text.PlainText
      visible: text !== ""
      width: parent.width
      text: section.panel.resetCreditsText(section.provider ? section.provider.resetCredits : null)
      color: section.panel.dim
      font.family: section.panel.fontFamily
      font.pixelSize: Style.font.caption
    }
  }

  // The meter fills with what has been spent, the way a limit window fills
  // toward its cap.
  Item {
    visible: !!section.balance
    width: parent.width
    implicitHeight: balanceTitle.implicitHeight

    Text {
      id: balanceTitle
      textFormat: Text.PlainText
      width: parent.width * section.panel.labelColumnRatio
      anchors.verticalCenter: parent.verticalCenter
      text: Commons.I18n.t("agents.balance")
      color: section.panel.foreground
      font.family: section.panel.fontFamily
      font.pixelSize: Style.font.bodySmall
    }

    // Without a funded figure there is nothing to fill toward, so no meter.
    Meter {
      panel: section.panel
      visible: !!section.balance && section.balance.funded > 0
      anchors.left: balanceTitle.right
      anchors.right: balanceValue.left
      anchors.rightMargin: Style.space(20)
      anchors.verticalCenter: parent.verticalCenter
      value: visible ? 1 - section.balance.remaining / section.balance.funded : -1
      alarming: AgentsModel.balanceAlarming(section.balance)
    }

    Text {
      id: balanceValue
      textFormat: Text.PlainText
      width: Math.max(section.panel.valueColumnWidth, implicitWidth)
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      horizontalAlignment: Text.AlignRight
      text: section.balance ? AgentsModel.formatMoney(section.balance.remaining, section.balance.currency, Commons.I18n) : ""
      color: AgentsModel.balanceAlarming(section.balance) ? section.panel.urgent : section.panel.dim
      font.family: section.panel.fontFamily
      font.pixelSize: Style.font.bodySmall
    }
  }

  // Against a real monthly cap the spend is this month's meter; without
  // one, a bar for each of the last 30 days, scaled to the busiest, shows
  // where it went. A section with a balance shows that alone.
  Item {
    visible: !!section.spend && !section.balance
    width: parent.width
    implicitHeight: spendTitle.implicitHeight

    Text {
      id: spendTitle
      textFormat: Text.PlainText
      width: parent.width * section.panel.labelColumnRatio
      anchors.verticalCenter: parent.verticalCenter
      text: section.spend && section.spend.cap > 0 ? Commons.I18n.t("agents.spendThisMonth") : Commons.I18n.t("agents.spendLast30Days")
      color: section.panel.foreground
      font.family: section.panel.fontFamily
      font.pixelSize: Style.font.bodySmall
      elide: Text.ElideRight
    }

    Meter {
      panel: section.panel
      visible: !!section.spend && section.spend.cap > 0
      anchors.left: spendTitle.right
      anchors.right: spendValue.left
      anchors.rightMargin: Style.space(20)
      anchors.verticalCenter: parent.verticalCenter
      value: visible ? section.spend.amount / section.spend.cap : -1
      alarming: AgentsModel.spendAlarming(section.spend)
    }

    Item {
      id: spendDays
      visible: !!section.spend && section.spend.cap <= 0 && section.spend.days.length > 0
      anchors.left: spendTitle.right
      anchors.right: spendValue.left
      anchors.rightMargin: Style.space(20)
      // The bars stand on the title's baseline, as tall as its letters rise.
      anchors.bottom: spendTitle.baseline
      height: spendTitle.baselineOffset
      readonly property var days: section.spend ? section.spend.days : []
      readonly property real busiest: Math.max.apply(null, days.concat([0]))
      readonly property real gap: Style.space(2)
      readonly property real stub: Math.max(Style.space(2), Math.round(Style.spacing.controlHeight * 0.07))
      // The day under the pointer: its bar lights up, and the tooltip says
      // what it cost. A mirrored row counts from the other end.
      readonly property real hoverX: LayoutMirroring.enabled ? width - dayHover.point.position.x : dayHover.point.position.x
      readonly property int hoveredDay: dayHover.hovered && days.length > 0
        ? AgentsModel.clamp(Math.floor(hoverX / width * days.length), 0, days.length - 1) : -1

      HoverHandler { id: dayHover }

      PanelToolTip {
        visible: spendDays.hoveredDay >= 0
        text: section.panel.spendDayText(section.spend, section.provider ? section.provider.recentDays : [], spendDays.hoveredDay)
      }

      Row {
        anchors.fill: parent
        spacing: spendDays.gap

        Repeater {
          model: spendDays.days.length

          Rectangle {
            readonly property real cost: spendDays.days[index]
            width: (spendDays.width - spendDays.gap * (spendDays.days.length - 1)) / spendDays.days.length
            height: cost > 0 && spendDays.busiest > 0 ? Math.max(spendDays.stub, spendDays.height * cost / spendDays.busiest) : spendDays.stub
            anchors.bottom: parent ? parent.bottom : undefined
            radius: Math.min(width, height) / 2
            color: index === spendDays.hoveredDay ? Commons.Color.accent : cost > 0 ? section.panel.foreground : section.panel.track
          }
        }
      }
    }

    Text {
      id: spendValue
      textFormat: Text.PlainText
      width: Math.max(section.panel.valueColumnWidth, implicitWidth)
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      horizontalAlignment: Text.AlignRight
      text: AgentsModel.spendValueText(section.spend, Commons.I18n)
      color: AgentsModel.spendAlarming(section.spend) ? section.panel.urgent : section.panel.dim
      font.family: section.panel.fontFamily
      font.pixelSize: Style.font.bodySmall
    }
  }
}
