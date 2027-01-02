pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io as Io
import qs.Commons as Commons
import "UsbWriteStateModel.js" as Model

// One shared USB service for the whole shell. The bar creates one widget per
// monitor, so the drive listing, the udev watch and any in-flight write or
// eject all live here: a single udevadm monitor and lsblk pipeline serve
// every screen, and unloading the widget that started an operation must not
// destroy its process or leave the busy flag stuck.
Singleton {
  id: root

  // ---- Drive listing, shared by every monitor's widget ----
  property var drives: []
  signal listingUpdated()

  function refresh() { coalesceTimer.restart() }

  // A burst of udev events coalesces into one scan. If a scan is already
  // running when the timer fires, remember to rescan when it ends so the
  // change that arrived mid-scan is not dropped.
  property bool rescanPending: false

  Timer {
    id: coalesceTimer
    interval: 300
    onTriggered: {
      if (listProcess.running) root.rescanPending = true
      else listProcess.running = true
    }
  }

  // Event source: udev announces block add/remove/change; no polling timer.
  Io.Process {
    id: udevMonitor
    command: ["udevadm", "monitor", "--udev", "--subsystem-match=block"]
    running: true
    stdout: Io.SplitParser { onRead: root.refresh() }
  }

  Io.Process {
    id: listProcess
    running: false
    command: ["lsblk", "--json", "-o", "NAME,PATH,TYPE,RM,SIZE,TRAN,VENDOR,MODEL,SERIAL,MOUNTPOINTS"]
    stdout: Io.StdioCollector {
      waitForEnd: true
      onStreamFinished: root.applyListing(text)
    }
  }

  function appendDriveTree(node, devices) {
    var path = String(node.path || (node.name ? "/dev/" + node.name : ""))
    if (path !== "") devices.push({ path: path, mounted: (node.mountpoints || []).some(function(point) { return Boolean(point) }) })
    var children = node.children || []
    for (var i = 0; i < children.length; i++) appendDriveTree(children[i], devices)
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
        if (String(d.size || "") === "0B") continue
        var devices = []
        appendDriveTree(d, devices)
        var mounts = devices.filter(function(entry) { return entry.mounted }).length
        found.push({
          device: d.path || ("/dev/" + d.name),
          devices: devices,
          size: d.size || "?",
          // No translated fallback here: the widget translates at display
          // time so a language switch re-renders it (docs/i18n.md).
          model: String(d.model || d.vendor || "").trim(),
          serial: String(d.serial || ""),
          mounts: mounts
        })
      }
    } catch (e) {
      console.warn("omarchy.usb", "parse failed:", e)
      if (root.rescanPending) { root.rescanPending = false; root.refresh() }
      return
    }
    if (JSON.stringify(found) !== JSON.stringify(root.drives)) {
      root.drives = found
      root.listingUpdated()
    }
    if (root.rescanPending) { root.rescanPending = false; root.refresh() }
  }

  // ---- One operation at a time, shell-wide ----
  property bool busy: false      // an image write is running
  property bool ejecting: false  // an eject is running
  property string device: ""     // drive being written
  readonly property bool occupied: busy || ejecting

  signal writeFinished(string target, bool ok, string output, int exitCode)
  signal ejectFinished(bool ok)

  // ---- Image write ----
  property string writeOutput: ""

  function start(helper, image, target, serial) {
    if (occupied) return false
    busy = true
    device = target
    writeOutput = ""
    var args = serial !== "" ? [helper, image, target, serial] : [helper, image, target]
    // Register a reason for exactly this command line, then run it, in one
    // bash -c so the expectation and the pkexec cannot drift apart
    // (AGENTS.md, "Privilege Escalation").
    writeProcess.command = ["bash", "-c",
      'reason=$1; shift; omarchy-shell -q omarchy.polkit expect "$*" "$reason"; exec pkexec "$@"',
      "_", Commons.I18n.t("usb.authorize")].concat(args)
    writeProcess.running = true
    return true
  }

  function finish(exitCode, output) {
    if (!busy) return
    var target = device
    var text = String(output || "")
    var ok = Model.writeSucceeded(text)
    busy = false
    device = ""
    writeFinished(target, ok, text, exitCode)
    // Notify from the service so the confirmation survives the widget that
    // started the write being destroyed with its screen. The panel shows the
    // specific cause; the notification stays a one-line summary.
    var message = ok ? Commons.I18n.t("usb.writeDone")
      : exitCode === 126 ? Commons.I18n.t("usb.writeCancelled")
      : Commons.I18n.t("usb.writeFailed")
    notificationProcess.command = ["omarchy-notification-send", Commons.I18n.t("usb.title"), message]
    notificationProcess.running = true
  }

  Io.Process {
    id: notificationProcess
    running: false
  }

  Io.Process {
    id: writeProcess
    running: false
    // The stdout stream finishes before the exit is reported, so by onExited
    // the collected text is complete and the exit code is known. A spawn
    // failure never opens the stream or exits, so onRunningChanged finishes
    // that case; finish()'s busy guard keeps the two from doubling.
    onExited: function(exitCode) { root.finish(exitCode, root.writeOutput) }
    onRunningChanged: if (!running && root.busy) root.finish(-1, root.writeOutput)
    stdout: Io.StdioCollector {
      waitForEnd: true
      onStreamFinished: root.writeOutput = text
    }
    stderr: Io.StdioCollector { waitForEnd: true }
  }

  // ---- Eject ----
  function eject(drive) {
    if (occupied) return false
    ejecting = true
    // Unmount every mounted descendant (a whole-disk filesystem included),
    // lock any encrypted backing partition, then power the drive off. Locking
    // targets the encrypted backing partition, not the cleartext /dev/mapper
    // node. Both crypto_LUKS and BitLocker partitions need locking: UDisks
    // refuses to power off a drive with an unlocked mapping of either type.
    // All arguments travel as argv elements; nothing is interpolated into a
    // shell string.
    var targets = (drive.devices || []).map(function(entry) { return entry.path })
    ejectProcess.command = ["bash", "-c",
      'disk=$1; shift\n' +
      'for p in "$@"; do udisksctl unmount -b "$p" 2>/dev/null || true; done\n' +
      'for p in "$@"; do\n' +
      '  fstype=$(lsblk -dn -o FSTYPE "$p" 2>/dev/null)\n' +
      '  if [[ $fstype == "crypto_LUKS" || $fstype == "BitLocker" ]]; then\n' +
      '    udisksctl lock -b "$p" 2>/dev/null || true\n' +
      '  fi\n' +
      'done\n' +
      'udisksctl power-off -b "$disk"',
      "_", drive.device].concat(targets)
    ejectProcess.running = true
    return true
  }

  // Complete an eject once, from the service. Every monitor's widget receives
  // ejectFinished, so notifying from each widget would send one notification
  // per screen for a single eject; the write confirmation lives here for the
  // same reason. The ejecting guard keeps onExited and onRunningChanged from
  // doubling, mirroring finish() for writes.
  function completeEject(exitCode) {
    if (!ejecting) return
    ejecting = false
    var ok = exitCode === 0
    ejectFinished(ok)
    var message = ok ? Commons.I18n.t("usb.ejected") : Commons.I18n.t("usb.ejectFailed")
    notificationProcess.command = ["omarchy-notification-send", Commons.I18n.t("usb.title"), message]
    notificationProcess.running = true
    refresh()
  }

  Io.Process {
    id: ejectProcess
    running: false
    stdout: Io.StdioCollector { waitForEnd: true }
    stderr: Io.StdioCollector { waitForEnd: true }
    onExited: function(exitCode) { root.completeEject(exitCode) }
    // A spawn failure never exits; release the flag so controls re-enable.
    onRunningChanged: if (!running && root.ejecting) root.completeEject(-1)
  }
}
