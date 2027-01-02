import QtQuick
import Quickshell
import qs.Commons as Commons
import qs.Commons
import qs.Ui
import "state" as StateDir
import "state/UsbWriteStateModel.js" as WriteStateModel

// Removable USB drives in the bar: a popup lists them, each with safe
// ejection and a disk-image writer. The drive listing and any in-flight write
// or eject live in the shared UsbWriteState service, so one udev watch and one
// operation serve every monitor instead of one per screen.
BarWidget {
  id: root
  moduleName: "omarchy.usb"
  implicitWidth: root.occupied ? button.implicitWidth : 0
  implicitHeight: root.occupied ? button.implicitHeight : 0

  property bool popupOpen: false
  // Per-widget write UI state. The operation itself is coordinated shell-wide
  // by UsbWriteState; writingTo names the drive THIS widget armed, so only
  // the originating monitor updates its form when the write finishes.
  property string writingTo: ""
  property string writeTarget: ""
  // Identity of the selected drive, captured when the write was armed: a
  // refresh that no longer sees that identity clears the target, so a
  // replacement drive handed the same name is never written by surprise.
  property string writeTargetSize: ""
  property string writeTargetModel: ""
  property string writeTargetSerial: ""
  // Status as an untranslated id plus an optional detail (a mountpoint or
  // device). Stored values stay English; the Text bindings translate the id
  // at display time so a language switch re-renders it (docs/i18n.md).
  property string statusKey: ""
  property string statusArg: ""

  readonly property var drives: StateDir.UsbWriteState.drives
  // The widget only takes bar space when it has something to show: a
  // removable drive, or a write in progress.
  readonly property bool occupied: root.drives.length > 0 || root.writingTo !== ""
  onOccupiedChanged: if (!occupied) root.popupOpen = false

  // Shape contract for shell.summon/hide/toggle routing (Bar.findPanelWidget
  // requires open/close/opened on the bar-widget root). Hardware can be
  // missing, so panelAvailable keeps the menu from offering an empty panel.
  readonly property bool opened: popupOpen
  readonly property bool panelAvailable: occupied
  function open() { popupOpen = true }
  function close() { popupOpen = false }

  readonly property string helperPath: {
    var packaged = Quickshell.env("OMARCHY_PATH") || ""
    if (packaged !== "") return packaged + "/shell/plugins/panels/usb/usb-write.sh"
    var url = Qt.resolvedUrl("usb-write.sh").toString()
    return url.replace(/^file:\/\//, "")
  }

  // argv-based, so no shell interprets the translated text (apostrophes and
  // all) the way a quoted bash -lc string can.
  function notify(message) {
    Util.execArgv(["omarchy-notification-send", Commons.I18n.t("usb.title"), message])
  }

  function expandImagePath(value) {
    var path = String(value || "").trim()
    var home = Quickshell.env("HOME") || ""
    if (path === "~") return home
    if (path.indexOf("~/") === 0) return home + path.slice(1)
    if (path !== "" && path.charAt(0) !== "/") return home + "/" + path
    return path
  }

  // Translate a status id at display time. Every catalog key appears as a
  // literal so the i18n catalog check can see it, and the call reads the
  // catalog so the binding re-evaluates when the language changes.
  function statusTextFor(key, arg) {
    switch (key) {
      case "writing": return Commons.I18n.t("usb.writing")
      case "writeDone": return Commons.I18n.t("usb.writeDone")
      case "writeFailed": return Commons.I18n.t("usb.writeFailed")
      case "cancelled": return Commons.I18n.t("usb.writeCancelled")
      case "ejected": return Commons.I18n.t("usb.ejected")
      case "ejectFailed": return Commons.I18n.t("usb.ejectFailed")
      case "targetGone":
      case "differentDrive": return Commons.I18n.t("usb.targetGone")
      case "noSerial": return Commons.I18n.t("usb.noSerial")
      case "busy": return Commons.I18n.t("usb.busy")
      case "noImage": return Commons.I18n.t("usb.failNoImage")
      case "imageTooBig": return Commons.I18n.t("usb.failImageTooBig")
      case "emptyImage": return Commons.I18n.t("usb.failEmptyImage")
      case "busyMount": return Commons.I18n.t("usb.failBusyMount").arg(arg)
      case "busyDevice": return Commons.I18n.t("usb.failBusyDevice")
      case "mismatch": return Commons.I18n.t("usb.failMismatch")
      case "systemMount": return Commons.I18n.t("usb.failSystemMount").arg(arg)
      case "liveVolume": return Commons.I18n.t("usb.failLiveVolume").arg(arg)
      case "lockMapping": return Commons.I18n.t("usb.failLockMapping")
      case "writeError": return Commons.I18n.t("usb.failWriteError")
      default: return ""
    }
  }
  readonly property string statusMessage: root.statusTextFor(root.statusKey, root.statusArg)

  function setStatus(key, arg) {
    root.statusKey = key
    root.statusArg = arg || ""
  }

  // The drive row's label: the catalog template with its holes filled in one
  // pass over the template (WriteStateModel.fillPlaces). Chained .arg()
  // calls would rescan a model name that itself contains "%1", and QML's
  // arg() takes a single argument on the Qt the ISO ships, so the holes are
  // substituted directly; a translation may still reorder them.
  function driveLabelText(drive) {
    return WriteStateModel.fillPlaces(Commons.I18n.t("usb.driveLabel"), [
      drive.model !== "" ? drive.model : Commons.I18n.t("usb.unknownDrive"),
      drive.size,
      drive.device
    ])
  }

  function refresh() { StateDir.UsbWriteState.refresh() }

  Component.onCompleted: root.refresh()

  // The image field lives inside the panel's lazy content; reach it through
  // the content root's alias (null until the panel first opens).
  function pathField() {
    return popup.loadedContent ? popup.loadedContent.pathInput : null
  }

  Connections {
    target: StateDir.UsbWriteState
    function onListingUpdated() { root.disarmIfGone() }
    function onWriteFinished(target, ok, output, exitCode) { root.finishWrite(target, ok, output, exitCode) }
    function onEjectFinished(ok) { root.finishEject(ok) }
  }

  // A selected drive that is gone (or replaced by another one on the same
  // name) disarms the write: never write a drive the user did not pick.
  function disarmIfGone() {
    if (root.writeTarget === "") return
    var stillThere = root.drives.some(function(d) {
      return d.device === root.writeTarget && d.size === root.writeTargetSize && root.writeTargetSerial !== "" && d.serial === root.writeTargetSerial
    })
    if (!stillThere) {
      root.writeTarget = ""
      if (root.writingTo === "") root.setStatus("targetGone")
    }
  }

  function ejectDrive(drive) {
    StateDir.UsbWriteState.eject(drive)
  }

  function finishEject(ok) {
    // The toast is sent once by the shared service (completeEject), not here:
    // every monitor's widget receives ejectFinished, so a widget-side notify
    // would duplicate it on a multi-monitor desktop. Each widget only mirrors
    // the outcome into its own panel status.
    root.setStatus(ok ? "ejected" : "ejectFailed")
  }

  function armWrite(drive) {
    root.setStatus("")
    if (!drive.serial) {
      root.setStatus("noSerial")
      root.writeTarget = ""
      return
    }
    root.writeTarget = drive.device
    root.writeTargetSize = drive.size
    root.writeTargetModel = drive.model
    root.writeTargetSerial = drive.serial
    Qt.callLater(function() {
      var field = root.pathField()
      if (field && root.popupOpen) field.forceActiveFocus()
    })
  }

  function startWrite(imagePath, device) {
    if (StateDir.UsbWriteState.occupied) {
      root.setStatus("busy")
      return
    }
    var resolvedImage = root.expandImagePath(imagePath)
    if (resolvedImage === "") return
    // Re-check the identity the target was armed with: the drive must still
    // be the same one before anything is written to it. The model is display
    // text that late udev data or a locale change can alter, so identity is
    // device + size + serial, never the model.
    var picked = null
    for (var i = 0; i < root.drives.length; i++) {
      if (root.drives[i].device === device) { picked = root.drives[i]; break }
    }
    if (!picked || picked.size !== root.writeTargetSize || !root.writeTargetSerial || picked.serial !== root.writeTargetSerial) {
      root.setStatus("targetGone")
      root.writeTarget = ""
      return
    }
    root.writeTarget = device
    root.writingTo = device
    root.setStatus("writing")
    root.notify(Commons.I18n.t("usb.writing"))
    if (!StateDir.UsbWriteState.start(root.helperPath, resolvedImage, device, root.writeTargetSerial)) {
      root.writingTo = ""
      root.setStatus("busy")
    }
  }

  function finishWrite(target, ok, output, exitCode) {
    if (!WriteStateModel.belongsToWidget(root.writingTo, target)) return
    root.writingTo = ""
    root.writeTarget = ""
    root.writeTargetSize = ""
    root.writeTargetModel = ""
    root.writeTargetSerial = ""
    var field = root.pathField()
    if (field) field.text = ""
    // Surface the helper's reason (busy mount, oversized image, …) rather
    // than a bare "failed"; the id is translated at display time.
    root.setStatus(WriteStateModel.failureStatus(output, exitCode), WriteStateModel.failureDetail(output))
  }

  WidgetButton {
    id: button
    anchors.fill: parent
    visible: root.occupied
    bar: root.bar
    text: "\u{F0553}"
    tooltipText: Commons.I18n.t("usb.tooltip")
    active: root.writingTo !== ""
    onPressed: function(mouseButton) {
      if (mouseButton === Qt.RightButton) return
      root.popupOpen = !root.popupOpen
    }
  }

  KeyboardPanel {
    id: popup
    anchorItem: root
    bar: root.bar
    owner: root
    open: root.popupOpen
    focusTarget: popup.loadedContent
    contentWidth: popup.fittedContentWidth(Style.space(340))
    contentHeight: popup.fittedContentHeight(popup.loadedContentHeight)

    // The card is built on first open, not at startup on every monitor, and
    // the key catcher gives Escape (closeRequested) and arrow-key handling.
    content: PanelKeyCatcher {
      id: keyCatcher
      property alias pathInput: pathInput
      implicitHeight: column.implicitHeight
      anchors.fill: parent
      // While the image field has focus it receives keys normally.
      blocked: pathInput.activeFocus
      onCloseRequested: root.close()

      Flickable {
        anchors.fill: parent
        contentWidth: width
        contentHeight: column.implicitHeight
        clip: true
        boundsBehavior: Flickable.StopAtBounds

        Column {
          id: column
          width: parent.width
          spacing: Style.space(8)

          Text {
            textFormat: Text.PlainText
            text: Commons.I18n.t("usb.title")
            color: Commons.Color.popups.text
            font.family: Style.font.family
            font.pixelSize: Style.font.subtitle
            font.bold: true
          }

          // Results and errors when no write is armed (eject outcome, a drive
          // that changed, a busy notice).
          Text {
            width: parent.width
            visible: root.statusMessage !== "" && root.writeTarget === ""
            textFormat: Text.PlainText
            wrapMode: Text.WordWrap
            text: root.statusMessage
            color: Commons.Color.popups.text
            font.family: Style.font.family
            font.pixelSize: Style.font.body
          }

          Text {
            width: parent.width
            visible: root.drives.length === 0
            textFormat: Text.PlainText
            wrapMode: Text.WordWrap
            text: root.writingTo !== "" ? Commons.I18n.t("usb.writing") : Commons.I18n.t("usb.empty")
            color: Commons.Color.popups.text
            font.family: Style.font.family
            font.pixelSize: Style.font.body
          }

          Repeater {
            model: root.drives

            delegate: Column {
              width: parent.width
              spacing: Style.space(4)

              readonly property var drive: modelData

              Text {
                width: parent.width
                textFormat: Text.PlainText
                text: root.driveLabelText(drive)
                color: Commons.Color.popups.text
                font.family: Style.font.family
                font.pixelSize: Style.font.body
              }

              Row {
                spacing: Style.space(6)

                Button {
                  text: Commons.I18n.t("usb.eject")
                  focusable: true
                  enabled: !StateDir.UsbWriteState.occupied
                  onClicked: root.ejectDrive(drive)
                }

                Button {
                  text: Commons.I18n.t("usb.writeImage")
                  focusable: true
                  enabled: !StateDir.UsbWriteState.occupied && String(drive.serial || "") !== ""
                  onClicked: root.armWrite(drive)
                }
              }
            }
          }

          Column {
            id: writePanel
            width: parent.width
            visible: root.writeTarget !== ""
            spacing: Style.space(6)

            Text {
              width: parent.width
              textFormat: Text.PlainText
              // One whole key with a placeholder, so translations can reorder
              // the device path instead of inheriting English word order.
              text: Commons.I18n.t("usb.writeTo").arg(root.writeTarget)
              color: Commons.Color.popups.text
              font.family: Style.font.family
              font.pixelSize: Style.font.body
              font.bold: true
            }

            Text {
              width: parent.width
              visible: root.writingTo === ""
              textFormat: Text.PlainText
              text: Commons.I18n.t("usb.confirmWrite")
              wrapMode: Text.WordWrap
              color: Commons.Color.popups.text
              font.family: Style.font.family
              font.pixelSize: Style.font.body
            }

            Text {
              width: parent.width
              visible: root.writingTo !== ""
              textFormat: Text.PlainText
              text: root.statusMessage
              wrapMode: Text.WordWrap
              color: Commons.Color.popups.text
              font.family: Style.font.family
              font.pixelSize: Style.font.body
            }

            TextField {
              id: pathInput
              width: parent.width
              visible: root.writingTo === ""
              placeholderText: Commons.I18n.t("usb.imagePlaceholder")
              foreground: Commons.Color.popups.text
              accent: Commons.Color.accent
              Keys.onReturnPressed: if (writeButton.enabled) writeButton.clicked()
              Keys.onEnterPressed: if (writeButton.enabled) writeButton.clicked()
            }

            Row {
              visible: root.writingTo === ""
              spacing: Style.space(6)

              Button {
                id: writeButton
                text: Commons.I18n.t("usb.yes")
                focusable: true
                enabled: pathInput.text !== ""
                onClicked: root.startWrite(pathInput.text, root.writeTarget)
              }

              Button {
                text: Commons.I18n.t("usb.no")
                focusable: true
                onClicked: {
                  root.writeTarget = ""
                  root.writeTargetSerial = ""
                  root.setStatus("")
                }
              }
            }
          }
        }
      }
    }
  }
}
