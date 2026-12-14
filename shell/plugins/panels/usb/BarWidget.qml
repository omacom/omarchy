import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons as Commons
import qs.Commons
import qs.Ui

// Removable USB drives in the bar: a popup lists them, each with safe
// ejection and a disk-image writer.
BarWidget {
  id: root
  moduleName: "omarchy.usb"
  implicitWidth: root.occupied ? button.implicitWidth : 0
  implicitHeight: root.occupied ? button.implicitHeight : 0

  // Removable disks as {device, size, model} objects; refreshed on udev
  // block events, never on a timer.
  property var drives: []
  property bool popupOpen: false
  // Write state: "" idle, otherwise the device being written.
  property string writingTo: ""
  property string writeTarget: ""
  // Identity of the selected drive, captured when the write was armed: a
  // refresh that no longer sees that identity clears the target, so a
  // replacement drive handed the same name is never written by surprise.
  property string writeTargetSize: ""
  property string writeTargetModel: ""
  property string statusText: ""

  // The widget only takes bar space when it has something to show: a
  // removable drive, or a write in progress.
  readonly property bool occupied: root.drives.length > 0 || root.writingTo !== ""
  onOccupiedChanged: if (!occupied) root.popupOpen = false

  readonly property string helperPath: {
    var url = Qt.resolvedUrl("usb-write.sh").toString()
    return url.replace(/^file:\/\//, "")
  }

  Component.onCompleted: { root.refresh() }

  function refresh() {
    coalesceTimer.restart()
  }

  Timer {
    id: coalesceTimer
    interval: 300
    onTriggered: {
      if (!listProcess.running) listProcess.running = true
    }
  }

  // Event source: udev announces block add/remove/change; no polling timer.
  Process {
    id: udevMonitor
    command: ["udevadm", "monitor", "--udev", "--subsystem-match=block"]
    running: true
    stdout: SplitParser {
      onRead: root.refresh()
    }
  }

  Process {
    id: listProcess
    running: false
    command: ["lsblk", "--json", "-o", "NAME,TYPE,RM,SIZE,TRAN,VENDOR,MODEL,MOUNTPOINTS"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.applyListing(text)
    }
  }

  function applyListing(output) {
    var found = []
    try {
      var data = JSON.parse(output)
      var disks = (data.blockdevices || [])
      for (var i = 0; i < disks.length; i++) {
        var d = disks[i]
        if (d.type !== "disk") continue
        if (!d.rm && d.tran !== "usb") continue
        var mounts = 0
        var parts = d.children || []
        for (var j = 0; j < parts.length; j++) {
          var mps = parts[j].mountpoints || []
          for (var k = 0; k < mps.length; k++) if (mps[k]) mounts++
        }
        var partPaths = []
        for (var j = 0; j < parts.length; j++) {
          if (parts[j].name) partPaths.push("/dev/" + parts[j].name)
        }
        found.push({
          device: "/dev/" + d.name,
          size: d.size || "?",
          model: String(d.model || d.vendor || Commons.I18n.t("usb.unknownDrive")).trim(),
          mounts: mounts,
          parts: partPaths
        })
      }
    } catch (e) {
      console.warn("omarchy.usb", "parse failed:", e)
      return
    }
    if (JSON.stringify(found) !== JSON.stringify(root.drives)) root.drives = found

    // A selected drive that is gone (or replaced by another one on the same
    // name) disarms the write: never write a drive the user did not pick.
    if (root.writeTarget !== "") {
      var stillThere = found.some(function(d) {
        return d.device === root.writeTarget && d.size === root.writeTargetSize
      })
      if (!stillThere) {
        root.writeTarget = ""
        root.statusText = root.writingTo === "" ? Commons.I18n.t("usb.targetGone") : root.statusText
      }
    }
  }

  // Eject: unmount every mounted partition, then power the drive off.
  // All arguments travel as argv elements; nothing is interpolated into a
  // shell string.
  Process {
    id: ejectProcess
    running: false
    stdout: StdioCollector { waitForEnd: true }
    stderr: StdioCollector { waitForEnd: true; onStreamFinished: root.finishEject(text) }
  }

  function ejectDrive(drive) {
    if (root.writingTo !== "") return
    var args = ["sh", "-c",
      "for p in \"$@\"; do udisksctl unmount -b \"$p\" 2>/dev/null; done; " +
      "udisksctl power-off -b \"$0\"", drive.device].concat(drive.parts || [])
    ejectProcess.command = args
    ejectProcess.running = true
  }

  function finishEject(stderrText) {
    var ok = ejectProcess.exitCode === 0
    root.statusText = ok ? Commons.I18n.t("usb.ejected") : Commons.I18n.t("usb.ejectFailed")
    if (ok) root.bar.run("omarchy-notification-send '" + Commons.I18n.t("usb.title") + "' '" + Commons.I18n.t("usb.ejected") + "'")
    refresh()
  }

  // Image write: pkexec runs the helper as root; the shell's polkit agent
  // asks for authorization.
  Process {
    id: writeProcess
    running: false
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.finishWrite(text)
    }
    stderr: StdioCollector { waitForEnd: true }
  }

  function armWrite(drive) {
    root.writeTarget = drive.device
    root.writeTargetSize = drive.size
    root.writeTargetModel = drive.model
  }

  function startWrite(imagePath, device) {
    if (root.writingTo !== "") return
    // Re-check the identity the target was armed with: the drive must still
    // be the same one before anything is written to it.
    var picked = null
    for (var i = 0; i < root.drives.length; i++) {
      if (root.drives[i].device === device) { picked = root.drives[i]; break }
    }
    if (!picked || picked.size !== root.writeTargetSize || picked.model !== root.writeTargetModel) {
      root.statusText = Commons.I18n.t("usb.targetGone")
      root.writeTarget = ""
      return
    }
    root.writeTarget = device
    root.writingTo = device
    root.statusText = Commons.I18n.t("usb.writing")
    root.bar.run("omarchy-notification-send '" + Commons.I18n.t("usb.title") + "' '" + Commons.I18n.t("usb.writing") + "'")
    writeProcess.command = ["pkexec", root.helperPath, imagePath, device]
    writeProcess.running = true
  }

  function finishWrite(stdoutText) {
    var ok = String(stdoutText || "").indexOf("OK") === 0
    root.writingTo = ""
    if (ok) {
      root.statusText = Commons.I18n.t("usb.writeDone")
      root.bar.run("omarchy-notification-send '" + Commons.I18n.t("usb.title") + "' '" + Commons.I18n.t("usb.writeDone") + "'")
    } else {
      root.statusText = Commons.I18n.t("usb.writeFailed")
      root.bar.run("omarchy-notification-send '" + Commons.I18n.t("usb.title") + "' '" + Commons.I18n.t("usb.writeFailed") + "'")
    }
    refresh()
  }

  function close() {
    popupOpen = false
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

  PopupCard {
    id: popup
    anchorItem: root
    bar: root.bar
    owner: root
    open: root.popupOpen
    contentWidth: popup.fittedContentWidth(Style.space(340))
    contentHeight: popup.fittedContentHeight(column.implicitHeight)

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

      Text {
        width: parent.width
        visible: root.drives.length === 0
        textFormat: Text.PlainText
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
            text: drive.model + " — " + drive.size + " (" + drive.device + ")"
            color: Commons.Color.popups.text
            font.family: Style.font.family
            font.pixelSize: Style.font.body
          }

          Row {
            spacing: Style.space(6)

            Button {
              text: Commons.I18n.t("usb.eject")
              enabled: root.writingTo === ""
              onClicked: root.ejectDrive(drive)
            }

            Button {
              text: Commons.I18n.t("usb.writeImage")
              enabled: root.writingTo === ""
              onClicked: {
                root.armWrite(drive)
                writePanel.visible = true
              }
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
          text: Commons.I18n.t("usb.write") + " " + root.writeTarget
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
          color: Commons.Color.popups.text
          font.family: Style.font.family
          font.pixelSize: Style.font.body
        }

        Text {
          width: parent.width
          visible: root.writingTo !== ""
          textFormat: Text.PlainText
          text: root.statusText
          color: Commons.Color.popups.text
          font.family: Style.font.family
          font.pixelSize: Style.font.body
        }

        Text {
          width: parent.width
          visible: root.writingTo === "" && root.statusText !== ""
          textFormat: Text.PlainText
          text: root.statusText
          color: Commons.Color.popups.text
          font.family: Style.font.family
          font.pixelSize: Style.font.body
        }

        TextInput {
          id: pathInput
          width: parent.width
          visible: root.writingTo === ""
          color: Commons.Color.popups.text
          font.family: Style.font.family
          font.pixelSize: Style.font.body
          Keys.onReturnPressed: writeButton.clicked()
          Keys.onEnterPressed: writeButton.clicked()
        }

        Row {
          visible: root.writingTo === ""
          spacing: Style.space(6)

          Button {
            id: writeButton
            text: Commons.I18n.t("usb.yes")
            enabled: pathInput.text !== ""
            onClicked: root.startWrite(pathInput.text, root.writeTarget)
          }

          Button {
            text: Commons.I18n.t("usb.no")
            onClicked: {
              writePanel.visible = false
              root.writeTarget = ""
              root.statusText = ""
            }
          }
        }
      }
    }
  }
}
